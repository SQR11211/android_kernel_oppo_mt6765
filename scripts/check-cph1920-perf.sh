#!/bin/sh
# SPDX-License-Identifier: GPL-2.0
# Run after make ARCH=arm64 O=out cph1920_defconfig
# Usage: sh scripts/check-cph1920-perf.sh out/.config
set -eu
config=${1:-.config}
if [ ! -r "$config" ]; then
    echo "Cannot read $config. Pass the generated ARM64 .config." >&2
    exit 2
fi
failed=0
# The vendor init sequence needs these built in before swapon_all.
for feature in ARM64 SWAP ZRAM ZSMALLOC LZO_COMPRESS LZO_DECOMPRESS \
               CGROUP_SCHEDTUNE SCHED_TUNE
do
    if ! grep -qx "CONFIG_$feature=y" "$config"; then
        echo "Missing CONFIG_$feature=y in $config" >&2
        failed=1
    fi
done
exit "$failed"
