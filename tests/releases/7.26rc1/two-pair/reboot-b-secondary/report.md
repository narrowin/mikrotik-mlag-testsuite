# PASS — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b2

Reboot switch-b2 · pass

- Uptime before dispatch was 199 s. The switch reported 9 s at +12.2905 s.
- Full lab state was pass at +19.5337 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.996 | test | reboot-b-secondary started in lab two-pair |
| -1.432 | state | lab state before the test, try 1: pass |
| -1.397 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.354 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.312 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.266 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.261 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.110 | state | check before the steps: pass |
| -0.110 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.110 | state | All four switches run with spanning tree off. pass |
| -0.110 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.110 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.110 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.833 | quiet window | clean |
| 3.834 | step | Baseline |
| 7.834 | step | Reboot switch-b2 |
| 7.922 | reboot | dispatching the reboot to switch-b2 |
| 7.952 | reboot | switch-b2 command returned: accepted |
| 7.953 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 7.953 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.954 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 7.955 | switch-b2 log | bridge,warning "bridge" peer link down |
| 14.321 | switch-b2 log | interface,info lo link up |
| 14.321 | switch-b2 log | interface,info mgmt link up |
| 14.321 | switch-b2 log | interface,info inter-pair link up |
| 14.321 | switch-b2 log | interface,info host1 link up |
| 19.036 | switch-b2 log | bridge,warning "bridge" peer link down |
| 21.336 | recovery | full lab state after reboot of switch-b2: fail |
| 22.956 | switch-b2 log | interface,info inter-pair link down |
| 22.958 | switch-b2 log | interface,info inter-pair link up |
| 22.962 | switch-b2 log | interface,info host1 link down |
| 22.964 | switch-b2 log | interface,info host1 link up |
| 27.456 | recovery | full lab state after reboot of switch-b2: pass |
| 43.456 | step | Reboot recovery |
| 46.456 | steps | last step ended |
| 48.183 | state | check after the steps: pass |
| 48.183 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.183 | state | All four switches run with spanning tree off. pass |
| 48.183 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 48.183 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.183 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.183 | streams | measurement ended; captures wait for final replies |
| 48.693 | stopped | captures and streams stopped |
| 48.725 | switch-a1 log | script,info networka reboot-b-secondary end |
| 48.755 | switch-a2 log | script,info networka reboot-b-secondary end |
| 48.793 | switch-b1 log | script,info networka reboot-b-secondary end |
| 48.839 | switch-b2 log | script,info networka reboot-b-secondary end |
| 48.844 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
