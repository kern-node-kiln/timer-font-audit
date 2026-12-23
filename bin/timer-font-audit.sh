#!/usr/bin/env sh
set -eu
quiet=0
[ "${1:-}" = "-q" ] && quiet=1
[ "$quiet" -eq 0 ] && printf 'unit,subset,next_run\n'
awk -F'\t' 'NF>=3 {print $1","$2","$3}' | sort -t, -k1,1 -k3,3
exit 0