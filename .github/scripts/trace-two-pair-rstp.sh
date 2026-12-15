#!/usr/bin/env bash
# Sourced by the experiment's lab job. Raw captures stay in runner temp.
rstp_trace_start() {
    local lab=$1 switch interface namespace point deadline
    rstp_trace_points=()
    rstp_trace_jobs=()
    rstp_trace_dir=$(mktemp -d "${RUNNER_TEMP:?}/two-pair-rstp.XXXXXX")
    trap rstp_trace_cleanup EXIT
    rstp_trace_started=$(date -u '+%Y-%m-%dT%H:%M:%S.%6N+00:00')

    for switch in switch-a1 switch-a2 switch-b1 switch-b2; do
        namespace=$(sudo docker inspect -f '{{.State.Pid}}' "clab-$lab-$switch")
        for interface in eth1 tap1 eth2 tap2; do
            point=$switch-$interface
            sudo nsenter -t "$namespace" -n ip link show dev "$interface" >/dev/null
            rstp_trace_points+=("$point")
            # The root shell records the PID that exec gives to tcpdump.
            # shellcheck disable=SC2024
            sudo sh -c 'echo "$$" > "$1"; shift; exec "$@"' trace "$rstp_trace_dir/$point.pid" \
                env LC_ALL=C nsenter -t "$namespace" -n tcpdump -i "$interface" -p -nn -s 128 \
                --immediate-mode -U -Z root -w "$rstp_trace_dir/$point.pcap" \
                'ether dst 01:80:c2:00:00:00' > "$rstp_trace_dir/$point.log" 2>&1 &
            rstp_trace_jobs+=("$!")
        done
    done
    deadline=$((SECONDS + 10))
    for point in "${rstp_trace_points[@]}"; do
        until grep -q 'listening on' "$rstp_trace_dir/$point.log"; do
            if (( SECONDS >= deadline )); then
                cat "$rstp_trace_dir/$point.log" >&2
                return 1
            fi
            sleep 0.1
        done
        sudo kill -0 "$(cat "$rstp_trace_dir/$point.pid")"
    done
    echo 'RSTP capture ready on 16 interfaces'
}

rstp_trace_stop() {
    local point job status=0
    if (( ${#rstp_trace_jobs[@]} == 0 )); then return 0; fi
    for point in "${rstp_trace_points[@]}"; do
        if [[ -s "$rstp_trace_dir/$point.pid" ]]; then
            sudo kill -TERM "$(cat "$rstp_trace_dir/$point.pid")" 2>/dev/null || status=1
        fi
    done
    for job in "${rstp_trace_jobs[@]}"; do
        wait "$job" || status=1
    done
    rstp_trace_jobs=()
    return "$status"
}

rstp_trace_cleanup() {
    rstp_trace_stop || true
    sudo rm -rf -- "$rstp_trace_dir"
}

rstp_trace_finish() (
    set -o pipefail
    local run_dir=$1 collector=$2 output=$3 point field test stopped
    local -a fields=(
        frame.time_epoch eth.src eth.dst stp.version stp.type stp.flags
        stp.flags.proposal stp.flags.agreement stp.flags.port_role
        stp.flags.forwarding stp.flags.learning stp.flags.tc
        stp.root.hw stp.root.prio stp.root.ext stp.root.cost
        stp.bridge.hw stp.bridge.prio stp.bridge.ext stp.port
    )
    local -a columns=()
    for field in "${fields[@]}"; do columns+=(-e "$field"); done
    stopped=$(date -u '+%Y-%m-%dT%H:%M:%S.%6N+00:00')

    : > "$rstp_trace_dir/capture-stats.txt"
    {
        printf 'switch\tinterface'
        printf '\t%s' "${fields[@]}"
        printf '\n'
    } > "$rstp_trace_dir/bpdu.tsv"
    for point in "${rstp_trace_points[@]}"; do
        {
            printf '\n%s\n' "$point"
            grep -E '^[0-9]+ packets? (captured|received by filter|dropped by kernel)$' "$rstp_trace_dir/$point.log"
        } >> "$rstp_trace_dir/capture-stats.txt"
        grep -Eq '^0 packets? dropped by kernel$' "$rstp_trace_dir/$point.log"
        sudo cat "$rstp_trace_dir/$point.pcap" |
            tshark -n -r - -Y 'stp && eth.dst == 01:80:c2:00:00:00' -T fields \
                -E occurrence=f "${columns[@]}" |
            awk -v switch="${point%-*}" -v interface="${point##*-}" \
                '{ print switch "\t" interface "\t" $0 }' >> "$rstp_trace_dir/bpdu.tsv"
    done

    printf 'test\tepoch_ns\tevent\tstep\tpoint\tstate\n' > "$rstp_trace_dir/events.tsv"
    for test in baseline inter-pair-member-flap; do
        if ! sudo test -f "$run_dir/$test/events.jsonl"; then continue; fi
        # shellcheck disable=SC2024
        sudo jq -r --arg test "$test" '
            select(.name == "quiet_checked" or .name == "step_start" or
                .name == "cable_start" or .name == "cable_applied" or
                .name == "steps_end" or .name == "stream_cutoff") |
            [$test, .epoch_ns, .name, .step, .point, .state] | @tsv
        ' "$run_dir/$test/events.jsonl" >> "$rstp_trace_dir/events.tsv"
    done

    # Match only the collector's RSTP role, state and topology-change lines.
    # shellcheck disable=SC2024
    sudo cat "$collector" |
        awk -v start="$rstp_trace_started" -v stop="$stopped" '
            $1 >= start && $1 <= stop &&
            /^[-:.+0-9T]+ switch-[ab][12] bridge,stp(,debug)? (ether[23]|inter-pair|host[12]):[0-9]+ +((role|state) transition [A-Z_]+|becomes [A-Za-z]+|discarding|learning|forwarding|TCHANGE (start|over))$/
        ' > "$rstp_trace_dir/rstp-syslog.txt"

    mkdir -p "$output"
    cp "$rstp_trace_dir/"{bpdu.tsv,capture-stats.txt,events.tsv,rstp-syslog.txt} "$output/"
)
