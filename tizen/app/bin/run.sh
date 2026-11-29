#!/bin/sh
# runs box86 with bundled glibc/armhf runtime (independent of TV's old glibc / ABI)
D=$(cd "$(dirname "$0")" && pwd); export BOX86_LD_LIBRARY_PATH="$D/x86lib:$(dirname "$1")/../lib/wine/i386-unix:$(dirname "$1")/../lib"
export BOX86_PATH="$(dirname "$1")"
if [ -x "$D/rt/ld-linux-armhf.so.3" ]; then exec "$D/rt/ld-linux-armhf.so.3" --library-path "$D/rt" "$D/box86" "$@"; else exec "$D/box86" "$@"; fi
