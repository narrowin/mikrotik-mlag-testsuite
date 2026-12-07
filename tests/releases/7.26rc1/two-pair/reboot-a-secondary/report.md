# PASS — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a2

Reboot switch-a2 · pass

- Uptime before dispatch was 246 s. The switch reported 11 s at +14.369 s.
- Full lab state was pass at +21.6214 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.932 | test | reboot-a-secondary started in lab two-pair |
| -1.385 | state | lab state before the test, try 1: pass |
| -1.353 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.329 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.304 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.280 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.278 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.110 | state | check before the steps: pass |
| -0.110 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.110 | state | All four switches run with spanning tree off. pass |
| -0.110 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.110 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.110 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.824 | quiet window | clean |
| 3.824 | step | Baseline |
| 7.825 | step | Reboot switch-a2 |
| 7.903 | reboot | dispatching the reboot to switch-a2 |
| 7.931 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 7.932 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.933 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 7.934 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.936 | reboot | switch-a2 command returned: accepted |
| 21.771 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.943 | switch-a2 log | interface,info inter-pair link down |
| 22.943 | switch-a2 log | interface,info inter-pair link up |
| 22.947 | switch-a2 log | interface,info host2 link down |
| 22.947 | switch-a2 log | interface,info host2 link up |
| 23.401 | recovery | full lab state after reboot of switch-a2: fail |
| 29.524 | recovery | full lab state after reboot of switch-a2: pass |
| 45.525 | step | Reboot recovery |
| 48.525 | steps | last step ended |
| 50.280 | state | check after the steps: pass |
| 50.280 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.280 | state | All four switches run with spanning tree off. pass |
| 50.280 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 50.280 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.280 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.280 | streams | measurement ended; captures wait for final replies |
| 50.798 | stopped | captures and streams stopped |
| 50.831 | switch-a1 log | script,info networka reboot-a-secondary end |
| 50.872 | switch-a2 log | script,info networka reboot-a-secondary end |
| 50.894 | switch-b1 log | script,info networka reboot-a-secondary end |
| 50.922 | switch-b2 log | script,info networka reboot-a-secondary end |
| 50.923 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
