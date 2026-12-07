# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 134 at one ping every 100 ms | 8.40801 to 8.61619 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 133 at one ping every 100 ms | 8.42401 to 8.632 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b1

Reboot switch-b1 · pass

- Uptime before dispatch was 229 s. The switch reported 11 s at +14.3742 s.
- Full lab state was pass at +21.6351 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.929 | test | reboot-b-primary started in lab two-pair |
| -1.381 | state | lab state before the test, try 1: pass |
| -1.357 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.332 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.299 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.276 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.275 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.109 | state | All four switches run with spanning tree off. pass |
| -0.109 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.109 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.109 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.820 | quiet window | clean |
| 3.821 | step | Baseline |
| 7.821 | step | Reboot switch-b1 |
| 7.885 | reboot | dispatching the reboot to switch-b1 |
| 7.925 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 7.925 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.926 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 7.927 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.928 | reboot | switch-b1 command returned: accepted |
| 8.111 | host1-to-host2 | 83 pings lost at one ping every 100 ms, traffic stopped for 8.408 to 8.616 s, reply absent at source, request absent at destination |
| 8.111 | host2-to-host1 | 82 pings lost at one ping every 100 ms, traffic stopped for 8.424 to 8.632 s, request absent at destination |
| 16.901 | switch-b1 log | interface,info lo link up |
| 16.901 | switch-b1 log | interface,info mgmt link up |
| 16.901 | switch-b1 log | interface,info inter-pair link up |
| 16.901 | switch-b1 log | interface,info host1 link up |
| 18.183 | host1-to-host2 | 51 pings lost at one ping every 100 ms, traffic stopped for 5.2 to 5.407 s, reply absent at source, request absent at destination |
| 18.199 | host2-to-host1 | 51 pings lost at one ping every 100 ms, traffic stopped for 5.201 to 5.408 s, request absent at destination |
| 21.577 | switch-b1 log | bridge,warning "bridge" peer link down |
| 22.924 | switch-b1 log | interface,info inter-pair link down |
| 22.924 | switch-b1 log | interface,info inter-pair link up |
| 22.930 | switch-b1 log | interface,info host1 link down |
| 22.931 | switch-b1 log | interface,info host1 link up |
| 23.397 | recovery | full lab state after reboot of switch-b1: fail |
| 29.520 | recovery | full lab state after reboot of switch-b1: pass |
| 45.520 | step | Reboot recovery |
| 48.521 | steps | last step ended |
| 50.246 | state | check after the steps: pass |
| 50.246 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.246 | state | All four switches run with spanning tree off. pass |
| 50.246 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 50.246 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.246 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.246 | streams | measurement ended; captures wait for final replies |
| 50.763 | stopped | captures and streams stopped |
| 50.799 | switch-a1 log | script,info networka reboot-b-primary end |
| 50.844 | switch-a2 log | script,info networka reboot-b-primary end |
| 50.878 | switch-b1 log | script,info networka reboot-b-primary end |
| 50.915 | switch-b2 log | script,info networka reboot-b-primary end |
| 50.925 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
