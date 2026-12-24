#!/bin/sh
# Builds the FFmpeg libraries that Dirently for Windows ships: only the
# encoders, decoders and hardware paths the app uses, under the LGPL.
#
# build-ffmpeg-windows.ps1 runs this with w64devkit's sh after it has
# downloaded the pinned sources (ffmpeg-windows-sources.json), checked their
# SHA-256 and unpacked them under $WORK/src. Do not run it on its own.
#
#   WORK     a build folder whose path has no spaces (FFmpeg's configure and
#            pkg-config flags break on them)
#   JOBS     parallel compile jobs
#   PATCHES  the folder with our changes to FFmpeg's release (this folder)
#
# Nothing of the build machine may end up in the DLLs: FFmpeg is configured
# with relative paths only (its configure line is compiled into avutil), the
# file prefix map rewrites $WORK in every __FILE__, and every timestamp is
# SOURCE_DATE_EPOCH (the PowerShell script sets it).
set -eu
: "${WORK:?}" "${JOBS:?}" "${PATCHES:?}"

SRC="$WORK/src"
DEPS="$WORK/deps"
STAGE="$WORK/stage"
FFMPEG_DIR="$SRC/ffmpeg-8.1.3"
PREFIX_MAP="-ffile-prefix-map=$WORK=/build"
export PKG_CONFIG_PATH="$DEPS/lib/pkgconfig"
export PKG_CONFIG_LIBDIR="$DEPS/lib/pkgconfig"

rm -rf "$DEPS" "$STAGE" "$WORK/build-opus" "$WORK/build-vpl"
mkdir -p "$DEPS/include" "$DEPS/lib/pkgconfig" "$STAGE"

echo "== nv-codec-headers 13.0.19.1 (MIT, headers only)"
NV="$SRC/nv-codec-headers-13.0.19.1"
mkdir -p "$DEPS/include/ffnvcodec"
cp "$NV"/include/ffnvcodec/*.h "$DEPS/include/ffnvcodec/"
sed "s#@@PREFIX@@#$DEPS#" "$NV/ffnvcodec.pc.in" > "$DEPS/lib/pkgconfig/ffnvcodec.pc"

echo "== AMF headers 1.5.2 (MIT, headers only)"
cp -R "$SRC/amf-headers-v1.5.2/AMF" "$DEPS/include/"

echo "== Opus 1.6.1 (BSD-3-Clause, static)"
# No _FORTIFY_SOURCE or stack protector: on MinGW both need libssp, which
# FFmpeg's link does not add. Without PROCESSOR_ARCHITECTURE CMake names no
# processor and Opus builds its portable C code only, on every machine.
unset PROCESSOR_ARCHITECTURE PROCESSOR_ARCHITEW6432
cmake -S "$SRC/opus-1.6.1" -B "$WORK/build-opus" -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX="$DEPS" \
  -DCMAKE_C_FLAGS="$PREFIX_MAP" \
  -DBUILD_SHARED_LIBS=OFF \
  -DOPUS_BUILD_PROGRAMS=OFF \
  -DOPUS_BUILD_TESTING=OFF \
  -DOPUS_FORTIFY_SOURCE=OFF \
  -DOPUS_STACK_PROTECTOR=OFF \
  -DOPUS_INSTALL_PKG_CONFIG_MODULE=ON \
  -DOPUS_INSTALL_CMAKE_CONFIG_MODULE=OFF
cmake --build "$WORK/build-opus" -j "$JOBS"
cmake --install "$WORK/build-opus"

echo "== libvpl 2.17.0 (MIT, static dispatcher)"
cmake -S "$SRC/libvpl-2.17.0" -B "$WORK/build-vpl" -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX="$DEPS" \
  -DCMAKE_C_FLAGS="$PREFIX_MAP" \
  -DCMAKE_CXX_FLAGS="$PREFIX_MAP" \
  -DBUILD_SHARED_LIBS=OFF \
  -DBUILD_TESTS=OFF \
  -DBUILD_EXAMPLES=OFF \
  -DBUILD_TOOLS=OFF \
  -DINSTALL_EXAMPLES=OFF \
  -DBUILD_EXPERIMENTAL=OFF
cmake --build "$WORK/build-vpl" -j "$JOBS"
cmake --install "$WORK/build-vpl"
# The dispatcher is C++; FFmpeg links with gcc, so its C++ runtime is named
# here (w64devkit has only the static libstdc++: nothing new to ship).
sed -i 's/^Libs.private:.*/& -lstdc++/' "$DEPS/lib/pkgconfig/vpl.pc"

echo "== FFmpeg 8.1.3 (LGPL-2.1-or-later)"
cd "$FFMPEG_DIR"
# Our changes to the release, each explained at the top of its file.
for patch in "$PATCHES/0001-mfenc-AVLowLatencyMode-VT_BOOL.patch" \
  "$PATCHES/0002-hevc444-d3d11-ayuv.patch" \
  "$PATCHES/0005-hevc-rext-picture-parameters.patch"; do
  echo "== patch $(basename "$patch")"
  patch -p1 -i "$patch"
done
# LGPL 2.1, section 2(b): every changed file says that we changed it and when.
# Patch 0001 writes that itself. In the other files it is a comment on the last
# line, which does not change the compiled code.
changed() { printf '\n/* Changed for Dirently, %s: see %s */\n' "$2" "$3" >> "$1"; }
changed libavcodec/hevc/hevcdec.c 2026-10-25 0002-hevc444-d3d11-ayuv.patch
changed libavcodec/dxva2.c 2026-10-25 0002-hevc444-d3d11-ayuv.patch
changed libavcodec/dxva2_hevc.c 2026-12-23 0005-hevc-rext-picture-parameters.patch

# The configure line below is the whole configuration; BUILD-CONFIG.txt
# repeats it. Everything is off (--disable-everything, --disable-autodetect)
# and only what the app uses is on:
#   video encoders  H.264 and HEVC on AMF, NVENC, QSV (libvpl) and Media
#                   Foundation; AV1 on AMF, NVENC and QSV
#   video decoders  FFmpeg's H.264, HEVC and AV1 with the Direct3D 11 hwaccels
#                   (AV1 only with a hardware decoder: there is no software one)
#   audio           the libopus encoder and FFmpeg's own Opus decoder
#   libraries       avcodec, avutil, swresample, swscale
#   bitstream filter  h264_metadata, which writes the colour format into the
#                   header of the video from Windows' own H.264 encoder
# Windows gives no symbolic links to a normal user: the unversioned DLL names
# the build makes are copies (--ln_s); only the versioned DLLs ship.
set -- \
  --prefix=/ffmpeg \
  --target-os=mingw32 \
  --arch=x86_64 \
  --enable-shared \
  --disable-static \
  --disable-programs \
  --disable-doc \
  --disable-debug \
  --disable-network \
  --disable-avdevice \
  --disable-avformat \
  --disable-avfilter \
  --disable-everything \
  --disable-autodetect \
  --enable-w32threads \
  --enable-d3d11va \
  --enable-dxva2 \
  --enable-amf \
  --enable-ffnvcodec \
  --enable-nvenc \
  --enable-libvpl \
  --enable-mediafoundation \
  --enable-libopus \
  --enable-bsf=h264_metadata \
  --enable-encoder=h264_amf,hevc_amf,h264_nvenc,hevc_nvenc,h264_qsv,hevc_qsv,h264_mf,hevc_mf,libopus,av1_amf,av1_nvenc,av1_qsv \
  --enable-decoder=h264,hevc,opus,av1 \
  --enable-hwaccel=h264_d3d11va,h264_d3d11va2,hevc_d3d11va,hevc_d3d11va2,av1_d3d11va,av1_d3d11va2 \
  --pkg-config=pkg-config \
  --ln_s="cp -f" \
  --pkg-config-flags=--static
# Flags that must stay out of the configure line (it is compiled into avutil
# and they name this machine's folders): include paths come from pkg-config,
# the AMF headers from CPATH.
export CPATH="$DEPS/include"
export CFLAGS="$PREFIX_MAP"
export LDFLAGS="-Wl,--no-insert-timestamp"
./configure "$@"
make -j "$JOBS" V=1
make install DESTDIR="$STAGE" V=1
echo "== done"
