#!/bin/sh
mkdir -p /opt/usr/winetv/wine && cd /opt/usr/winetv
wget -O w.tar.xz https://github.com/Kron4ek/Wine-Builds/releases/download/9.0/wine-9.0-x86.tar.xz && tar xf w.tar.xz --strip-components=1 -C wine
