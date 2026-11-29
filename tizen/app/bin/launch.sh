#!/bin/sh
# WineTV launcher. Usage: launch.sh [app.exe args]
D=$(cd "$(dirname "$0")" && pwd)
# --- storage: prefer USB (internal flash is tiny) ---
USB=""; for p in /opt/media/USBDrive* /opt/usbdrive /media/usb* /mnt/usb*; do [ -d "$p" ] && USB="$p" && break; done
if [ -n "$USB" ]; then mount -o remount,exec "$USB" 2>/dev/null; ROOT="$USB/winetv"; else ROOT=/opt/usr/winetv; fi
mkdir -p "$ROOT/prefix"; export WINEPREFIX="$ROOT/prefix" WINEARCH=win32 WINEDEBUG=-all
WINE="$ROOT/wine"; [ -x "$WINE/bin/wine" ] || { echo "Put x86 Wine in $WINE (artifact wine-x86.tar.xz: tar xf --strip-components=1 -C $WINE)"; exit 1; }
# --- drives: d: = USB root, e: = home ---
mkdir -p "$WINEPREFIX/dosdevices"; [ -n "$USB" ] && ln -sfn "$USB" "$WINEPREFIX/dosdevices/d:"
# --- display: Wayland (Tizen's compositor) ---
for s in /run/user/*/wayland-0 /run/wayland-0 /tmp/wayland-0 /run/display/wayland-0; do [ -S "$s" ] && export XDG_RUNTIME_DIR=$(dirname "$s") WAYLAND_DISPLAY=$(basename "$s") && break; done
[ -f "$WINEPREFIX/.drv" ] || { sleep 0; BOX86_NOBANNER=1 "$D/run.sh" "$WINE/bin/wine" reg add 'HKCU\Software\Wine\Drivers' /v Graphics /d wayland /f 2>/dev/null; touch "$WINEPREFIX/.drv"; }
# --- audio ---
export SDL_AUDIODRIVER=alsa AUDIODEV=default
# --- performance ---
for c in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do echo performance > $c 2>/dev/null; done
for g in /sys/class/devfreq/*/governor; do echo performance > $g 2>/dev/null; done
sync; echo 3 > /proc/sys/vm/drop_caches 2>/dev/null
export BOX86_DYNAREC=1 BOX86_DYNAREC_BIGBLOCK=2 BOX86_DYNAREC_STRONGMEM=0 BOX86_DYNAREC_FASTNAN=1 BOX86_DYNAREC_FASTROUND=1 BOX86_DYNAREC_SAFEFLAGS=0 BOX86_LOG=0 BOX86_NOBANNER=1
export WINEESYNC=0 WINEDLLOVERRIDES="winemenubuilder.exe=d"
exec nice -n -10 "$D/run.sh" "$WINE/bin/wine" "$@"
