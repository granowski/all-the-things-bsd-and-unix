#!/bin/bash
set -e

DATASTORE="/media/granowski/GODO"
OBJDIR="$DATASTORE/netbsd/obj"
TOOLDIR="$DATASTORE/netbsd/tools"
JOBS=$(nproc 2>/dev/null || sysctl -n hw.ncpu)

# Format: "MACHINE:MACHINE_ARCH"
TARGETS="
i386:i386
amd64:x86_64
evbarm:aarch64
evbarm:earmv7hf
evbarm:earmv6hf
"

results=()

for target in $TARGETS; do
    mach="${target%%:*}"
    arch="${target##*:}"

    loc="$OBJDIR-$mach-$arch"

    echo "===> Building tools for $mach ($arch)"
    ./build.sh -U -u -j"$JOBS" \
        -O "$loc" \
        -m "$mach" -a "$arch" \
        tools

    results+="$loc"

done

for result in "${results[@]}"; do
    echo "===> $result\n"
done
