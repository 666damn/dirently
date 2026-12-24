# Builds the four FFmpeg DLLs of Dirently for Windows from the pinned sources.
#
#   powershell -NoProfile -ExecutionPolicy Bypass -File build-ffmpeg-windows.ps1 [-Output <folder>] [-WorkDir <folder>] [-Downloads <folder>] [-Jobs <number>] [-KeepWorkDir]
#
# Needs Windows 10 or 11 (64-bit) and an internet connection. Nothing has to be
# installed: the sources and the compiler (w64devkit) listed in
# ffmpeg-windows-sources.json are downloaded and checked against their SHA-256
# before anything is unpacked.
#
#   -Output       where the finished files go: bin (the DLLs), lib, include.
#                 Must not exist yet. Default: the folder "out" beside this file
#   -WorkDir      a work folder whose path has no spaces (FFmpeg's configure
#                 refuses them). Must not exist yet. It is deleted at the end
#                 unless -KeepWorkDir is given. Default: under %TEMP%
#   -Downloads    keeps the downloaded archives. Default: the folder
#                 "downloads" beside this file
#   -Jobs         parallel compile jobs. Default: one for each processor
param(
  [string]$Output = '',
  [string]$WorkDir = '',
  [string]$Downloads = '',
  [int]$Jobs = 0,
  [switch]$KeepWorkDir
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

$pinned = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'ffmpeg-windows-sources.json') -Raw | ConvertFrom-Json
if (-not $Output) { $Output = Join-Path $PSScriptRoot 'out' }
if (-not $Downloads) { $Downloads = Join-Path $PSScriptRoot 'downloads' }
if (-not $WorkDir) { $WorkDir = Join-Path ([IO.Path]::GetTempPath()) 'dirently-ffmpeg-8.1.3' }
if ($Jobs -lt 1) { $Jobs = [Environment]::ProcessorCount }
$Output = [IO.Path]::GetFullPath($Output)
$Downloads = [IO.Path]::GetFullPath($Downloads)
$WorkDir = [IO.Path]::GetFullPath($WorkDir)
if ($WorkDir -match '\s') { throw "The work folder must not contain spaces, choose another one with -WorkDir: $WorkDir" }
foreach ($folder in $Output, $WorkDir) {
  if (Test-Path -LiteralPath $folder) { throw "This folder already exists, choose another one or remove it first: $folder" }
}

function Get-Sha256([string]$Path) {
  return (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToLowerInvariant()
}

foreach ($patch in $pinned.patches) {
  if ((Get-Sha256 (Join-Path $PSScriptRoot $patch.file)) -cne $patch.sha256) {
    throw "$($patch.file) is not the file we build with (did a tool change its line ends?)."
  }
}

# 1. The sources and the compiler.
New-Item -ItemType Directory -Force -Path $Downloads | Out-Null
$tools = $pinned.toolchain
foreach ($source in @($pinned.sources) + @($tools)) {
  $archive = Join-Path $Downloads $source.archive
  if (-not (Test-Path -LiteralPath $archive)) {
    Write-Output "Downloading $($source.name) $($source.version)"
    Invoke-WebRequest -Uri $source.url -OutFile $archive -UseBasicParsing
  }
  $actual = Get-Sha256 $archive
  if ($actual -cne $source.sha256) {
    throw "SHA-256 mismatch for $($archive): expected $($source.sha256), got $actual"
  }
  Write-Output "Verified $($source.archive) $actual"
}

$src = Join-Path $WorkDir 'src'
New-Item -ItemType Directory -Force -Path $src | Out-Null
# w64devkit is a self-extracting 7-Zip archive: it unpacks itself (-y: no
# questions) and shows its progress in a small window. The tar of some versions
# of Windows 10 cannot read it.
$unpack = Start-Process -FilePath (Join-Path $Downloads $tools.archive) -ArgumentList '-y', "-o$WorkDir" -Wait -PassThru
$toolBin = Join-Path $WorkDir "$($tools.root)\bin"
if ($unpack.ExitCode -ne 0 -or -not (Test-Path -LiteralPath (Join-Path $toolBin 'sh.exe') -PathType Leaf)) {
  throw "Unpacking $($tools.archive) failed."
}
foreach ($source in $pinned.sources) {
  $archive = Join-Path $Downloads $source.archive
  if ($source.archive -like '*.zip') { & (Join-Path $toolBin 'unzip.exe') -q $archive -d $src }
  elseif ($source.archive -like '*.tar.xz') { & (Join-Path $toolBin 'tar.exe') -xJf $archive -C $src }
  else { & (Join-Path $toolBin 'tar.exe') -xzf $archive -C $src }
  if ($LASTEXITCODE -ne 0) { throw "Unpacking $($source.archive) failed." }
  if (-not (Test-Path -LiteralPath (Join-Path $src $source.root) -PathType Container)) {
    throw "$($source.archive) did not unpack into $($source.root)."
  }
}

# 2. The build.
$nasm = Join-Path $src ($pinned.sources | Where-Object name -eq 'NASM').root
$previousPath = $env:PATH
try {
  $env:PATH = "$nasm;$toolBin;$env:PATH"
  $env:WORK = $WorkDir -replace '\\', '/'
  $env:JOBS = [string]$Jobs
  $env:PATCHES = $PSScriptRoot -replace '\\', '/'
  # One date for every timestamp the tools write (the PE headers, the import
  # libraries): the same sources give the same files, byte for byte.
  $env:SOURCE_DATE_EPOCH = [string]$pinned.sourceDateEpoch
  & (Join-Path $toolBin 'sh.exe') (Join-Path $PSScriptRoot 'build-ffmpeg-windows.sh')
  if ($LASTEXITCODE -ne 0) { throw 'The FFmpeg build failed.' }

  # 3. The finished files: the DLLs without their symbol tables, the import
  # libraries and the public headers of the four libraries.
  $stage = Join-Path $WorkDir 'stage\ffmpeg'
  foreach ($folder in 'bin', 'lib', 'include') { New-Item -ItemType Directory -Force -Path (Join-Path $Output $folder) | Out-Null }
  foreach ($library in $pinned.shipped.files) {
    $dll = Join-Path $Output "bin\$($library.file)"
    Copy-Item -LiteralPath (Join-Path $stage "bin\$($library.file)") -Destination $dll
    & (Join-Path $toolBin 'strip.exe') '--strip-all' $dll
    if ($LASTEXITCODE -ne 0) { throw "Stripping $($library.file) failed." }
    $name = $library.file -replace '-\d+\.dll$', ''
    Copy-Item -LiteralPath (Join-Path $stage "lib\lib$name.dll.a") -Destination (Join-Path $Output 'lib')
    Copy-Item -LiteralPath (Join-Path $stage "include\lib$name") -Destination (Join-Path $Output 'include') -Recurse
  }
} finally {
  $env:PATH = $previousPath
  Remove-Item Env:WORK, Env:JOBS, Env:PATCHES, Env:SOURCE_DATE_EPOCH -ErrorAction SilentlyContinue
}
Copy-Item -LiteralPath (Join-Path $src 'ffmpeg-8.1.3\COPYING.LGPLv2.1') -Destination $Output
if (-not $KeepWorkDir) { Remove-Item -LiteralPath $WorkDir -Recurse -Force }

foreach ($library in $pinned.shipped.files) {
  $actual = Get-Sha256 (Join-Path $Output "bin\$($library.file)")
  $result = if ($actual -ceq $library.sha256) { "the same file as in Dirently $($pinned.shipped.version)" } else { "not the same as in Dirently $($pinned.shipped.version)" }
  Write-Output "$actual  $($library.file)  $result"
}
Write-Output "Finished: $Output"
