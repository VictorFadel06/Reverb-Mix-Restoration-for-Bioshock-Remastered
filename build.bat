@echo off
rem Builds dsound.dll with MinGW (32-bit gcc, tested with MinGW.org GCC 6.3.0-1).
rem The build is reproducible: same compiler + same source = same dsound.dll (MD5 in README.md).
windres -O coff -o version.o version.rc || exit /b 1
gcc -O2 -Wall -shared -o dsound.dll audio_fix.c version.o dsound.def -Wl,--kill-at,--enable-stdcall-fixup,--no-insert-timestamp,--image-base=0x6a400000 -static-libgcc -s || exit /b 1
echo Built dsound.dll
