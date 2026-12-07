# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 146 at one ping every 100 ms | 14.767 to 14.9795 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 147 at one ping every 100 ms | 14.752 to 14.9633 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a1

Reboot switch-a1 · pass

- Uptime before dispatch was 301 s. The switch reported 10 s at +13.3974 s.
- Full lab state was pass at +21.1948 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.305 | test | reboot-a-primary started in lab two-pair-strict |
| -1.696 | state | lab state before the test, try 1: pass |
| -1.665 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.621 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.596 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.573 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.572 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.111 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.111 | state | All four switches run with spanning tree off. pass |
| -0.111 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.111 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.111 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.111 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.861 | quiet window | clean |
| 3.862 | step | Baseline |
| 7.862 | step | Reboot switch-a1 |
| 7.954 | reboot | dispatching the reboot to switch-a1 |
| 7.993 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 7.993 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.995 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 7.995 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.997 | reboot | switch-a1 command returned: accepted |
| 8.111 | host2-to-host1 | 144 pings lost at one ping every 100 ms, traffic stopped for 14.752 to 14.963 s, reply absent at source, request absent at destination |
| 8.112 | host1-to-host2 | 143 pings lost at one ping every 100 ms, traffic stopped for 14.767 to 14.979 s, request absent at destination |
| 19.941 | switch-a1 log | bridge,warning "bridge" peer link down |
| 22.751 | recovery | full lab state after reboot of switch-a1: fail |
| 22.995 | switch-a1 log | interface,info inter-pair link down |
| 22.997 | switch-a1 log | interface,info inter-pair link up |
| 23.003 | switch-a1 log | interface,info host2 link down |
| 23.005 | switch-a1 log | interface,info host2 link up |
| 23.072 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source, request absent at destination |
| 23.087 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 29.149 | recovery | full lab state after reboot of switch-a1: pass |
| 45.149 | step | Reboot recovery |
| 48.149 | steps | last step ended |
| 50.123 | state | check after the steps: pass |
| 50.123 | state | All four switches run RouterOS 7.26rc1. pass |
| 50.123 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.123 | state | All four switches run with spanning tree off. pass |
| 50.123 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 50.123 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 50.123 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.123 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.123 | streams | measurement ended; captures wait for final replies |
| 50.641 | stopped | captures and streams stopped |
| 50.663 | switch-a1 log | script,info networka reboot-a-primary end |
| 50.690 | switch-a2 log | script,info networka reboot-a-primary end |
| 50.729 | switch-b1 log | script,info networka reboot-a-primary end |
| 50.763 | switch-b2 log | script,info networka reboot-a-primary end |
| 50.772 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
