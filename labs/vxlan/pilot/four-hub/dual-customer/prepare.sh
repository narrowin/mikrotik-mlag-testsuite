#!/bin/sh
set -eu
set +x
umask 077
cd "$(dirname "$0")"
mkdir -p .generated/keys

substitutions=$(mktemp .generated/keys.XXXXXX)
trap 'rm -f "$substitutions"' EXIT HUP INT TERM
for customer in ACME NORTHSTAR; do
    for endpoint in HUBA HUBB HUBC HUBD SITEA SITEB SITEC SITED; do
        name="$customer$endpoint"
        key=".generated/keys/$name"
        if [ ! -s "$key" ]; then
            wg genkey > "$key"
        fi
        private=$(cat "$key")
        public=$(wg pubkey < "$key")
        printf 's|@%s_PRIVATE@|%s|g\ns|@%s_PUBLIC@|%s|g\n' \
            "$name" "$private" "$name" "$public" >> "$substitutions"
    done
done

for router in ingress hub-a hub-b hub-c hub-d site-1 site-2; do
    sed -f "$substitutions" "$router.rsc" > ".generated/$router.rsc"
done
