#!/usr/bin/env bash
# Sourced by the experiment's lab job. Packet files stay on the runner.
trace_start() {
    local lab=$1 switch namespace deadline
    trace_output=$2
    trace_scratch=$(mktemp -d)
    trace_switches=(switch-a1 switch-a2 switch-b1 switch-b2)
    trace_jobs=()
    trap trace_stop EXIT
    mkdir -p "$trace_output"
    printf 'switch\tifindex\tinterface\n' > "$trace_output/interfaces.tsv"

    for switch in "${trace_switches[@]}"; do
        namespace=$(sudo docker inspect -f '{{.State.Pid}}' "clab-$lab-$switch")
        sudo nsenter -t "$namespace" -n ip -j link show |
            jq -r --arg switch "$switch" '.[] | [$switch, .ifindex, .ifname] | @tsv'             >> "$trace_output/interfaces.tsv"
        # Capture log should be owned by the runner user.
        # shellcheck disable=SC2024
        sudo sh -c 'echo "$$" > "$1"; shift; exec "$@"' trace "$trace_scratch/$switch.pid" \
            nsenter -t "$namespace" -n tcpdump -i any -y LINUX_SLL2 -nn -s 160 -U -Z root \
            -w "$trace_scratch/$switch.pcap" \
            'icmp or ether proto 0x8100 or ether proto 0x8809 or ether proto 0x88b5' \
            > "$trace_scratch/$switch.log" 2>&1 &
        trace_jobs+=("$!")
    done
    deadline=$((SECONDS + 10))
    for switch in "${trace_switches[@]}"; do
        until grep -q 'listening on any' "$trace_scratch/$switch.log"; do
            if (( SECONDS >= deadline )); then
                cat "$trace_scratch/$switch.log" >&2
                return 1
            fi
            sleep 0.1
        done
    done
}

trace_stop() {
    local switch job
    for switch in "${trace_switches[@]}"; do
        if [[ -s "$trace_scratch/$switch.pid" ]]; then
            sudo kill -INT "$(cat "$trace_scratch/$switch.pid")" 2>/dev/null || true
        fi
    done
    for job in "${trace_jobs[@]}"; do wait "$job" || true; done
    trace_jobs=()
}

trace_finish() {
    local switch
    set -o pipefail
    trace_stop
    trap - EXIT
    printf 'switch\tepoch_s\tifindex\tpacket_type\tvlan\tip_src\tip_dst\ticmp_type\ticmp_id\ticmp_seq\tlacp_actor_priority\tlacp_actor_id\tlacp_actor_state\tlacp_partner_id\tlacp_partner_state\tether_type\n' \
        > "$trace_output/wire.tsv"
    for switch in "${trace_switches[@]}"; do
        {
            printf '\n%s\n' "$switch"
            cat "$trace_scratch/$switch.log"
        } >> "$trace_output/capture-stats.txt"
        grep -qx '0 packets dropped by kernel' "$trace_scratch/$switch.log"
        sudo cat "$trace_scratch/$switch.pcap" |
            tshark -n -r - -Y 'icmp.type == 0 || icmp.type == 8 || lacp || sll.etype == 0x88b5' \
                -T fields -E occurrence=f -e frame.time_epoch -e sll.ifindex -e sll.pkttype \
                -e vlan.id -e ip.src -e ip.dst -e icmp.type -e icmp.ident -e icmp.seq \
                -e lacp.actor.sys_priority -e lacp.actor.sysid -e lacp.actor.state \
                -e lacp.partner.sysid -e lacp.partner.state -e sll.etype |
            awk -v switch="$switch" '{ print switch "\t" $0 }' >> "$trace_output/wire.tsv"
    done
    # The decoded event file belongs to the runner user.
    # shellcheck disable=SC2024
    sudo jq -c 'select(.name == "reboot_start") | {name, epoch_ns}' "$1/events.jsonl" \
        > "$trace_output/reboot.jsonl"
}
