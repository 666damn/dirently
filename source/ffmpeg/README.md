# FFmpeg in Dirently for Windows: source code

Dirently for Windows uses four FFmpeg libraries as separate DLLs. They are under
the GNU Lesser General Public License (LGPL), version 2.1 or later. This folder
has what the LGPL asks us to give you: the exact version of the source code, our
changes to it, and how we built the DLLs. The rest of Dirently is closed-source
and is not here.

This page describes the DLLs in **Dirently 0.2.66**. For older versions see
[the end of this page](#older-versions-of-dirently).

| File in `resources\native` | Size (bytes) | SHA-256 |
|---|---|---|
| `avcodec-62.dll` | 6491136 | `cb7fccf30b0149d523421646df471a3eec32b8a3853f42176993be8404b544bc` |
| `avutil-60.dll` | 2485760 | `1ac7a857abcd5e38800c8779ec138a63f94644401b381c32f62590322544b6f9` |
| `swresample-6.dll` | 180224 | `49693b86152563dac4244a00ca47381789f93497542d74c29ef793b5aaa7a6f2` |
| `swscale-9.dll` | 2024448 | `7081e39785b3fa8891e0c2a6281a9705e729783787ff0260d4e37f045ac78710` |

## Files in this folder

- `0001-*.patch`, `0002-*.patch`, `0005-*.patch`: our changes to FFmpeg
- `BUILD-CONFIG.txt`: the record of the build: sources, changes, compiler,
  configure options, and the finished files
- `build-ffmpeg-windows.ps1`, `build-ffmpeg-windows.sh` and
  `ffmpeg-windows-sources.json`: scripts that download the sources and build the
  DLLs the way we do
- `COPYING.LGPLv2.1`: the license
- `earlier-versions`: the build records of older versions of Dirently

## Source code

The DLLs are built from the unchanged FFmpeg 8.1.3 release archive and the three
patches below. Libraries built into the DLLs come from these archives:

| Source | Used for | License | SHA-256 of the archive |
|---|---|---|---|
| [FFmpeg 8.1.3](https://ffmpeg.org/releases/ffmpeg-8.1.3.tar.xz) | the four DLLs | LGPL-2.1-or-later | `7138d28c96d9d3e3af4ee3d8cad72741f8ffb40da90c1112235dea3ecd3178a3` |
| [Opus 1.6.1](https://downloads.xiph.org/releases/opus/opus-1.6.1.tar.gz) | the Opus encoder in `avcodec-62.dll` | BSD-3-Clause | `6ffcb593207be92584df15b32466ed64bbec99109f007c82205f0194572411a1` |
| [libvpl 2.17.0](https://github.com/intel/libvpl/archive/refs/tags/v2.17.0.tar.gz) | Intel Quick Sync Video in `avcodec-62.dll` and `avutil-60.dll` | MIT | `4de3e2faf1e8307fb282e4a43f443191810f6a6b0a484fffa7995ba1c814c6ec` |
| [AMF headers 1.5.2](https://github.com/GPUOpen-LibrariesAndSDKs/AMF/releases/download/v1.5.2/AMF-headers-v1.5.2.tar.gz) | AMD encoders (header files) | MIT | `d3c12eb324edf05e214608b6a395a51dd95770ed9d45520185d6c3a206811c99` |
| [nv-codec-headers 13.0.19.1](https://github.com/FFmpeg/nv-codec-headers/releases/download/n13.0.19.1/nv-codec-headers-13.0.19.1.tar.gz) | NVIDIA encoders (header files) | MIT | `eab9d02d461035a4baded23d4f2e2834e5b17934820b79cea45baaf0c85383eb` |

NASM and w64devkit (the compiler) are only needed for the build.
`ffmpeg-windows-sources.json` has their addresses and checksums too.

## Our changes to FFmpeg

The patches are applied to the FFmpeg 8.1.3 release with `patch -p1`, in this
order. Each file says at the top what it changes and why. We made no other
changes: the numbers 0003 and 0004 are not used.

| Patch | Date of the change | Changed files | What it does |
|---|---|---|---|
| `0001-mfenc-AVLowLatencyMode-VT_BOOL.patch` | 2026-09-29 | `libavcodec/mfenc.c` | Sets the low-latency option of Windows' own H.264 encoder in the form that Windows expects, so that it sends each picture at once |
| `0002-hevc444-d3d11-ayuv.patch` | 2026-10-25 | `libavcodec/hevc/hevcdec.c`, `libavcodec/dxva2.c` | Lets the graphics card decode HEVC video with full colour (4:4:4, 8-bit) through Direct3D 11 |
| `0005-hevc-rext-picture-parameters.patch` | 2026-12-23 | `libavcodec/dxva2_hevc.c` | Gives the graphics driver the complete picture parameters for that video, which newer NVIDIA drivers require |

The patches are under the same license as FFmpeg: LGPL, version 2.1 or later.
`scripts/build-ffmpeg-windows.sh` in the text of the first patch is
`build-ffmpeg-windows.sh` here. `shared/media/hevc4448-evidence.h` in the second
one is a file of Dirently itself; it is not part of the DLLs.

SHA-256 of the patches:

- `0001-mfenc-AVLowLatencyMode-VT_BOOL.patch`:
  `99139548adbb024c7d5e2de100c041a725671c771c53fa2990ff535afb2f4c06`
- `0002-hevc444-d3d11-ayuv.patch`:
  `e3a5be8a66b3ce8f4f4fab0bef995c43425cf93011c69a9bafa755078214fafe`
- `0005-hevc-rext-picture-parameters.patch`:
  `61ae10afd8f1bfd6c85e687cdd2b690e6370762636f00b6cf6bb4cc392a9d684`

## Build the DLLs

You need Windows 10 or 11 (64-bit) and an internet connection. Nothing has to be
installed first. Download this folder and run in PowerShell:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\build-ffmpeg-windows.ps1
```

The script downloads the sources and the compiler, checks their SHA-256, applies
the patches, builds, and puts the finished files in the folder `out`. The compiler
unpacks itself: a small window shows the progress for a few seconds. The options
are explained at the top of the script. At the end it says for each DLL whether
it is the same file as in Dirently 0.2.66. A difference does not mean that your
DLL is wrong.

These scripts are a shorter form of the ones we build with. The sources, patches,
options and commands are the same; our own additional checks are left out. The
short script also writes the date of our change as a comment at the end of the
files that the patches 0002 and 0005 change. That does not change the compiled
code.

## Use your own DLLs

You may change these libraries and use your own build with Dirently:

1. Exit Dirently from its icon in the notification area, and stop its service in
   the Services app of Windows.
2. In the Dirently program folder, open `resources\native` and replace
   `avcodec-62.dll`, `avutil-60.dll`, `swresample-6.dll` and `swscale-9.dll`
   with your files. Keep the names, and keep a copy of the original files.
3. Start the service and Dirently again.

Use the same FFmpeg major versions (avcodec 62, avutil 60, swresample 6,
swscale 9). An update or a new installation of Dirently puts our files back.
Nothing in Dirently's terms limits your rights under the LGPL for these
libraries, including reverse engineering Dirently to debug your changes.

## Written offer

For at least three years after we last distribute a version of Dirently, we will
give anyone who asks a copy of the complete corresponding source code of the
FFmpeg libraries in it, together with our changes and the build scripts, for no
more than our cost of providing it. Write to support [at] dirently.com.

## Older versions of Dirently

The older versions use FFmpeg 8.1.3 too, from the same archives and with the same
compiler. The build records with the checksums of their DLLs are in
`earlier-versions`.

| Dirently for Windows | Patches | Difference in the configure options |
|---|---|---|
| 0.2.65 | 0001, 0002 | none |
| 0.2.64 | 0001, 0002 | no AV1: without `av1_amf,av1_nvenc,av1_qsv`, `av1` and `av1_d3d11va,av1_d3d11va2` |
| 0.2.63 | 0001 | no AV1, and without `--enable-bsf=h264_metadata` |

To build one of them, take the patches and options that it does not have out of
`build-ffmpeg-windows.sh`.

Other software in Dirently is listed in
[THIRD-PARTY-NOTICES.md](../../THIRD-PARTY-NOTICES.md).
