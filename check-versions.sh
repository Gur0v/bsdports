#!/bin/sh
set -eu
cd "$(dirname "$0")"

status=0
versions=$("${NVC:-nvc}" -c .nvc.ini "$@") || status=$?
if [ -n "$versions" ]; then
	while IFS="$(printf '\t')" read -r origin upstream; do
		if ! current=$(make -C "$origin" -V DISTVERSION) || [ -z "$current" ]; then
			printf '%s: cannot read DISTVERSION\n' "$origin" >&2
			status=1
		elif [ "$current" != "$upstream" ]; then
			printf '%s\t%s\t%s\n' "$origin" "$current" "$upstream"
		fi
	done <<EOF
$versions
EOF
fi
exit "$status"
