#!/bin/sh
# Run on the TV (root shell). Paste output back.
echo "== arch =="; uname -a; getconf LONG_BIT; grep -m3 -E 'model name|Features|CPU architecture' /proc/cpuinfo
echo "== 64-bit userspace? =="; ls /lib64 /usr/lib64 /lib/ld-linux-aarch64* 2>&1 | head -5
echo "== loader/ABI (hardfp = ld-linux-armhf) =="; ls /lib/ld-linux* /usr/lib/ld-linux* 2>&1
echo "== glibc =="; (ldd --version 2>&1 || /lib/libc.so.6 2>&1) | head -2
echo "== gfx/audio/input =="; ls /usr/lib/libEGL* /usr/lib/libGLES* /usr/lib/libwayland* /usr/lib/libasound* 2>&1 | head -20
ls -d /run/user/* /run/wayland* /tmp/wayland* /run/.wayland* 2>&1 | head; ls /dev/snd /dev/dri /dev/input 2>&1 | head -20
echo "== mem/mounts =="; grep -E 'MemTotal|MemFree' /proc/meminfo; mount | grep -Ei 'usb|media' 
