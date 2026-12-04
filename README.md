# Reverb & Mix Restoration for BioShock Remastered — source code

Source of `dsound.dll` (version 1.0), a DirectSound proxy DLL for BioShock Remastered
(Steam and GOG, `Build\Final\BioshockHD.exe`).

## What it does

All changes are made in memory at runtime; no game file is modified.

- Forwards every DirectSound export to the real `dsound.dll` in the Windows system folder.
- Hooks FMOD Ex 4.44 (`fmodex.dll`, loaded by the game) exports to:
  - add a freeverb DSP (same algorithm and the game's own presets as the original
    2007 BioShock, which used FMOD 4.07) to the zone reverb channel groups the
    Remaster still creates but leaves empty;
  - reproduce the original FMOD 4.07 speaker levels and the original speaker mode.
- Patches a few small code spots in `BioshockHD.exe` in memory (found by byte signature) so
  the room-to-room sound path table is read in the right order (`zone_luts.h`) and, like
  the original game, a sound with no path to the listener is not heard through walls.
- Reads the Windows default audio device format (WASAPI, read-only) to pick the speaker
  mode in software mode.

It does not touch the network, the registry, or files other than its own
`BioshockRemasteredAudioFix.ini` next to the DLL (one setting: `HardwareMode=1|0`).

## Files

| File | Purpose |
|---|---|
| `audio_fix.c` | all the code |
| `zone_luts.h` | per-level sound path table order (generated data) |
| `dsound.def` | DirectSound export list |
| `version.rc` | file version information |
| `build.bat` | build script |

## Building

Requirements: MinGW 32-bit (tested with MinGW.org GCC 6.3.0-1, `gcc` and `windres` in PATH).

```
build.bat
```

or the same two commands by hand:

```
windres -O coff -o version.o version.rc
gcc -O2 -Wall -shared -o dsound.dll audio_fix.c version.o dsound.def -Wl,--kill-at,--enable-stdcall-fixup,--no-insert-timestamp,--image-base=0x6a400000 -static-libgcc -s
```

The build is reproducible: with MinGW.org GCC 6.3.0-1 the result is byte-identical to the
released `dsound.dll`, MD5 `99ad6b6b6919e13ef8dbff09ff92bd2d`.
