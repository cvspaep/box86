#!/bin/sh
D=$(dirname "$0"); export BOX86_PATH=$D BOX86_LD_LIBRARY_PATH=$D/lib
export BOX86_DYNAREC=1 BOX86_DYNAREC_BIGBLOCK=2 BOX86_LOG=0 WINEPREFIX=/opt/usr/winetv/prefix WINEDEBUG=-all
mkdir -p /opt/usr/winetv
for p in /opt/usbdrive /media/usb*; do [ -d "$p" ] && ln -sfn "$p" /opt/usr/winetv/usb 2>/dev/null; done
for c in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do echo performance > $c 2>/dev/null; done
[ -x /opt/usr/winetv/wine/bin/wine ] || sh $D/getwine.sh
exec $D/box86 /opt/usr/winetv/wine/bin/wine "$@"
