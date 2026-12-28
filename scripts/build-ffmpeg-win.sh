#!/bin/bash
# Builds ffmpeg.exe and ffprobe.exe for Windows WITHOUT any GPL part, so they may go inside the app: LGPL FFmpeg + libvpx,
# opus, lame, kvazaar and whisper.cpp. H.264 comes from Windows' own encoder (Media Foundation).
# Runs on Linux on GitHub (win-ffmpeg.yml), only when FFmpeg itself has to change. The Mac has build-ffmpeg-mac.sh.
set -euo pipefail
FFMPEG=9.1 VPX=1.17.0 OPUS=1.6.1 LAME=3.100 WHISPER=1.9.6 KVAZAAR=2.3.2 ZLIB=1.3.2
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$PWD/ffwork
P=$ROOT/x; H=x86_64-w64-mingw32; JOBS=$(nproc)
mkdir -p "$ROOT/src" "$ROOT/out/licenses" "$P/lib/pkgconfig" && cd "$ROOT/src"

get() { curl -fsSL --retry 4 "$1" | tar x"$2"; }
get https://ffmpeg.org/releases/ffmpeg-$FFMPEG.tar.xz J
get https://github.com/webmproject/libvpx/archive/refs/tags/v$VPX.tar.gz z
get https://downloads.xiph.org/releases/opus/opus-$OPUS.tar.gz z
get https://downloads.sourceforge.net/project/lame/lame/$LAME/lame-$LAME.tar.gz z
get https://github.com/ggml-org/whisper.cpp/archive/refs/tags/v$WHISPER.tar.gz z
get https://github.com/ultravideo/kvazaar/releases/download/v$KVAZAAR/kvazaar-$KVAZAAR.tar.gz z
get https://github.com/madler/zlib/releases/download/v$ZLIB/zlib-$ZLIB.tar.gz z

quiet() { # shows the log only when a step fails
  echo "::group::$1"; shift
  if ! "$@" > "$ROOT/log.txt" 2>&1; then tail -80 "$ROOT/log.txt"; tail -40 ffbuild/config.log 2>/dev/null || true; exit 1; fi
  echo "::endgroup::"
}
export CC=$H-gcc-posix CXX=$H-g++-posix AR=$H-ar RANLIB=$H-ranlib

cd "$ROOT/src/zlib-$ZLIB"
quiet zlib make -f win32/Makefile.gcc PREFIX=$H- CC=$CC SHARED_MODE=0 BINARY_PATH="$P/bin" INCLUDE_PATH="$P/include" LIBRARY_PATH="$P/lib" install

mkdir "$ROOT/vpx" && cd "$ROOT/vpx"
quiet "vpx configure" env CROSS=$H- ../src/libvpx-$VPX/configure --target=x86_64-win64-gcc --prefix="$P" --disable-examples --disable-tools --disable-docs --disable-unit-tests --enable-vp9-highbitdepth
quiet vpx make -j"$JOBS" install

cd "$ROOT/src/opus-$OPUS"
quiet "opus configure" ./configure --host=$H --prefix="$P" --disable-shared --disable-doc --disable-extra-programs --disable-stack-protector CFLAGS='-O2 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0'
quiet opus make -j"$JOBS" install

cd "$ROOT/src/lame-$LAME"
quiet "lame configure" ./configure --host=$H --prefix="$P" --disable-shared --disable-frontend --disable-decoder
quiet lame make -j"$JOBS" install

cd "$ROOT/src/kvazaar-$KVAZAAR"
quiet "kvazaar configure" ./configure --host=$H --prefix="$P" --disable-shared --enable-static CFLAGS='-O2 -DKVZ_STATIC_LIB'
quiet kvazaar make -j"$JOBS" install

cd "$ROOT"
# Windows 7 as the oldest: the headers here miss a small thing (power throttling) that newer ones ask for.
# OpenMP: without it the threads wait for each other in a busy loop, and captions take eight times as long.
# Processors since 2013 (AVX2), like the AI in the app needs too.
quiet "whisper configure" cmake -S src/whisper.cpp-$WHISPER -B whisper -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$P" -DCMAKE_INSTALL_LIBDIR=lib \
  -DCMAKE_SYSTEM_NAME=Windows -DCMAKE_SYSTEM_PROCESSOR=x86_64 -DCMAKE_C_COMPILER=$CC -DCMAKE_CXX_COMPILER=$CXX -DBUILD_SHARED_LIBS=OFF \
  -DCMAKE_C_FLAGS=-D_WIN32_WINNT=0x0601 -DCMAKE_CXX_FLAGS=-D_WIN32_WINNT=0x0601 -DGGML_WIN_VER=0x601 \
  -DGGML_NATIVE=OFF -DGGML_SSE42=ON -DGGML_AVX=ON -DGGML_F16C=ON -DGGML_AVX2=ON -DGGML_BMI2=ON -DGGML_FMA=ON -DGGML_OPENMP=ON -DGGML_LLAMAFILE=ON \
  -DWHISPER_BUILD_EXAMPLES=OFF -DWHISPER_BUILD_TESTS=OFF -DWHISPER_BUILD_SERVER=OFF
quiet whisper cmake --build whisper --target install -j "$JOBS"
for F in "$P"/lib/ggml*.a "$P"/lib/whisper*.a; do [ -e "$F" ] && mv "$F" "$P/lib/lib$(basename "$F")"; done
# In this order: each one needs the ones behind it, and pkg-config throws away doubles.
LIBS='-lwhisper -lggml -lggml-cpu -lggml-base -lgomp'
# The file that comes with whisper leaves out the static parts.
printf 'Name: whisper\nDescription: whisper.cpp\nVersion: %s\nLibs: -L%s/lib %s -lstdc++ -ladvapi32\nCflags: -I%s/include\n' "$WHISPER" "$P" "$LIBS" "$P" > "$P/lib/pkgconfig/whisper.pc"

mkdir "$ROOT/ffmpeg" && cd "$ROOT/ffmpeg"
export PKG_CONFIG_LIBDIR="$P/lib/pkgconfig"
quiet "ffmpeg configure" ../src/ffmpeg-$FFMPEG/configure --arch=x86_64 --target-os=mingw32 --enable-cross-compile --cross-prefix=$H- --cc=$CC --cxx=$CXX \
  --pkg-config=pkg-config --pkg-config-flags=--static --extra-cflags="-I$P/include -DKVZ_STATIC_LIB -D_WIN32_WINNT=0x0A00" --extra-ldflags="-L$P/lib -static" \
  --disable-autodetect --disable-doc --disable-ffplay --disable-debug --disable-network --disable-indevs --disable-outdevs --enable-indev=lavfi \
  --enable-zlib --enable-mediafoundation --enable-d3d11va --enable-dxva2 --enable-libvpx --enable-libopus --enable-libmp3lame --enable-libkvazaar --enable-whisper
quiet ffmpeg make -j"$JOBS" ffmpeg.exe ffprobe.exe
$H-strip ffmpeg.exe ffprobe.exe
cp ffmpeg.exe ffprobe.exe "$ROOT/out/"

cd "$ROOT"
cp src/ffmpeg-$FFMPEG/COPYING.LGPLv2.1 out/licenses/FFmpeg-LGPL-2.1.txt
cp src/libvpx-$VPX/LICENSE out/licenses/libvpx.txt
cp src/opus-$OPUS/COPYING out/licenses/opus.txt
cp src/lame-$LAME/COPYING out/licenses/lame-LGPL.txt
cp src/kvazaar-$KVAZAAR/LICENSE out/licenses/kvazaar.txt
cp src/zlib-$ZLIB/LICENSE out/licenses/zlib.txt
cp src/whisper.cpp-$WHISPER/LICENSE out/licenses/whisper.cpp.txt
cp /usr/share/doc/gcc-mingw-w64-base/copyright out/licenses/gcc-runtime.txt
cp /usr/share/doc/mingw-w64-common/copyright out/licenses/mingw-w64-runtime.txt
cp "$HERE/build-ffmpeg-win.sh" out/licenses/how-it-was-built.sh
cat > out/licenses/README.txt <<T
This app runs the separate programs ffmpeg.exe and ffprobe.exe ($FFMPEG), used unchanged under the LGPL 2.1 or later.
No GPL or non-free parts are switched on. You may replace both files with your own build.
Source code: https://ffmpeg.org/releases/ffmpeg-$FFMPEG.tar.xz
             https://downloads.sourceforge.net/project/lame/lame/$LAME/lame-$LAME.tar.gz
             https://github.com/webmproject/libvpx (v$VPX)  https://opus-codec.org ($OPUS)  https://github.com/ggml-org/whisper.cpp (v$WHISPER)
             https://github.com/ultravideo/kvazaar (v$KVAZAAR)  https://zlib.net ($ZLIB)
How they were built: how-it-was-built.sh
T

# Checks: no libraries that other computers do not have. The rest is tried on a real Windows (win-ffmpeg.yml).
$H-objdump -p out/ffmpeg.exe | grep 'DLL Name' | sort -u
if $H-objdump -p out/ffmpeg.exe | grep -iE 'DLL Name: (lib|zlib)'; then echo 'needs a library that other computers do not have'; exit 1; fi
ls -la out
tar czf "$ROOT/../ffmpeg-win.tar.gz" -C out .
