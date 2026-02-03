# StepMania (Raspberry Pi 3B / ARMv7l)

Fork aimed at **building and running StepMania 5.0.x on a Raspberry Pi 3B (ARMv7l)**, with tweaks for:

- Stable ARMv7 builds (no x86 flags like SSE2).
- Input via `LinuxEvent` (evdev) to recognize controllers under `/dev/input/event*`.
- Practical compatibility to use a **DDR pad** as a virtual gamepad (uinput/evdev).

> Goal: make the game launch and work in the menus without crashing like prebuilt binaries did on this hardware.
> 

---

## Notable changes in this fork

Modified files (per your `git diff --stat`):

- `CMake/SetupFfmpeg.cmake`
- `StepmaniaCore.cmake`
- `configure.ac`
- `src/CMakeData-arch.cmake`
- `src/CMakeLists.txt`
- `src/GameState.cpp`
- `src/StepMania.cpp`
- `src/arch/ArchHooks/ArchHooks.h`
- `src/archutils/Common/PthreadHelpers.cpp`

**Functional summary of what these changes achieved:**

- Build/config adjustments for ARMv7l and a modern toolchain.
- Avoided an early crash related to initialization/messaging (segfault in `MessageManager::Broadcast`) that showed up when running `./stepmania --version` during testing.
- Enabled and configured the `LinuxEvent` input driver so StepMania can read devices from `/dev/input/event*` (evdev).

---

## System requirements

Tested with:

- Raspberry Pi 3 Model B (ARMv7l)
- Raspberry Pi OS / Debian (glibc 2.36, gcc 12.x)

Typical packages needed to compile (may vary by OS):

- build-essential, cmake, pkg-config
- X11/OpenGL/ALSA/Pulse libraries and common StepMania dependencies
- (Optional) git, gdb, evtest for debugging

> If you already compile without errors on your system, don’t change your current dependency set.
> 

---

## Build (ARMv7l / Release)

From the repo root:

```bash
mkdir -p build
cd build

```

CMake (command used in this fork):

```bash
cmake .. -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_C_FLAGS="-O2 -pipe -march=armv7-a -mfpu=neon -mfloat-abi=hard" \
  -DCMAKE_CXX_FLAGS="-O2 -pipe -march=armv7-a -mfpu=neon -mfloat-abi=hard" \
  -DCMAKE_C_FLAGS_RELEASE="-O3 -DNDEBUG -pipe -march=armv7-a -mfpu=neon -mfloat-abi=hard" \
  -DCMAKE_CXX_FLAGS_RELEASE="-O3 -DNDEBUG -pipe -march=armv7-a -mfpu=neon -mfloat-abi=hard" \
  -DWITH_GLES2=OFF \
  -DWITH_CRASH_HANDLER=OFF

```

Build:

```bash
make -j1

```

> On a Raspberry Pi 3B, -j1 is recommended for stability/RAM. If you have swap/overclock and want to try: make -j2.
> 

Run:

```bash
cd ..
./stepmania

```

Quick test (debug):

```bash
./stepmania --version ||true

```

---

## Logs and folders (important)

By default StepMania uses folders in your home directory:

- `~/.stepmania-5.0/Logs/log.txt`
- `~/.stepmania-5.0/Save/Preferences.ini`

If they don’t exist, they’re created automatically when you run the binary.

---

## DDR input (LinuxEvent / evdev)

Repository: https://github.com/k1ltr0h/DDR-Controller

### 1) Confirm the device exists in Linux

```bash
cat /proc/bus/input/devices | grep -i -A4 -B2"DDR GPIO Dance Pad" ||true
ls -l /dev/input/event*

```

View events (example with `event2`):

```bash
evtest /dev/input/event2

```

### 2) Enable the LinuxEvent driver in StepMania

Edit `Preferences.ini`:

```bash
sed -i's/^InputDrivers=.*/InputDrivers=LinuxEvent,X11/' ~/.stepmania-5.0/Save/Preferences.ini

```

Verify in logs that StepMania scans `event*`:

```bash
grep -iE"InputDrivers|Input device:|LinuxEvent|/dev/input/event" ~/.stepmania-5.0/Logs/log.txt |tail -n 200

```

> If StepMania says “Not a joystick; ignored” and/or “Couldn't open … Resource temporarily unavailable”, check device permissions and whether another process is holding it (though evtest usually doesn’t keep it “taken” permanently).
> 

---

## DDR Controller (GPIO -> Gamepad) (uinput + evdev)

This setup converts a DDR pad wired to GPIO into a **virtual gamepad** named “DDR GPIO Dance Pad”.

### Requirements

```bash
sudo apt update
sudo apt install -y python3-gpiozero python3-evdev evtest
sudo modprobe uinput

```

### Permissions

Either run the script with `sudo`, or grant permissions to `/dev/uinput` and `/dev/input/event*` depending on your security model (udev rules / groups).

### Quick verification

With the script running, you should see something like:

```bash
grep -nH . /sys/class/input/event*/device/name | grep -i"DDR GPIO Dance Pad" ||true

```

And `evtest /dev/input/eventX` should show changes in `ABS_HAT0X / ABS_HAT0Y`.

> The controller README (GPIO->uinput) should live in the controller repo or in a docs/ folder if you include it here. This repo does not include the controller code to avoid mixing projects.
> 

---

## Audio: force output to the jack (Headphones) instead of HDMI

On Raspberry Pi, audio often defaults to HDMI. To force the jack output:

1. List devices:

```bash
cat /proc/asound/cards
aplay -l

```

You’ll usually see something like:

- `bcm2835 HDMI 1`
- `bcm2835 Headphones`
1. Force output to the jack:

```bash
sudo raspi-config

```

Typical path:

`System Options` → `Audio` → select **Headphones**.

1. Check volume (ALSA):

> Don’t use amixer cset numid=3 1 because it sets the volume almost to 0. Use a reasonable value.
> 

Example (set volume to ~80%):

```bash
amixer -c 1 sset'PCM' 80% 2>/dev/null ||true
amixer -c 1 sset'Master' 80% 2>/dev/null ||true

```

> On some systems the exact control differs. Use amixer -c 1 controls to see what mixers exist.
> 

---

## License

- Source code: MIT (see the original StepMania repo)
- FFmpeg/MAD: may imply GPL depending on how it’s built/linked
- Included songs: CC-NC (if applicable)

---

## Resources

- StepMania: http://www.stepmania.com/
- Lua/SM5 documentation: https://dguzek.github.io/Lua-For-SM5/
