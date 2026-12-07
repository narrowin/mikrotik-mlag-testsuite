#!/bin/sh
# Runs a network fetch up to three times, 15 s and then 45 s apart, so one
# flaky download does not fail a CI job: .github/scripts/retry.sh <command> [args]
set -u
for delay in 15 45; do
    "$@" && exit 0
    echo "::warning::$* failed (exit $?); retrying in $delay s"
    sleep "$delay"
done
exec "$@"
