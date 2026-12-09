# PASS — power-loss-a-secondary

Withdraw all data cables of switch-a2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a2** · pass

- Data cables lost carrier and the guest was paused for 20.066 s.
- The new boot was detected at +24.158 s, with all lab checks passing at +25.914 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.983 | test | power-loss-a-secondary started in lab two-pair |
| -1.364 | state | lab state before the test, try 1: pass |
| -1.341 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -1.304 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -1.270 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -1.247 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -1.245 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.111 | state | All four switches run with spanning tree off. pass |
| -0.111 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.111 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.111 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.873 | quiet window | clean |
| 3.873 | step | Baseline |
| 7.873 | step | switch-a2 power lost |
| 8.123 | power | cutting power to switch-a2 |
| 8.238 | switch-b2 log | interface,info inter-pair link down |
| 8.313 | switch-b2 log | interface,info ether3 link down |
| 8.328 | switch-a1 log | interface,info ether2 link down |
| 8.331 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.558 | power | switch-a2 off and all data cables down |
| 28.558 | step | switch-a2 power restored |
| 28.624 | power | restoring power to switch-a2 |
| 28.918 | switch-b2 log | interface,info inter-pair link up |
| 29.328 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.331 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.477 | power | switch-a2 running and all data cables up |
| 34.326 | switch-a1 log | bridge,warning "bridge" peer link down |
| 40.325 | switch-a1 log | bridge,warning "bridge" peer link down |
| 52.231 | switch-a2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe0a:7f00 via rest-api |
| 54.538 | recovery | full lab state after the power loss of switch-a2: pass |
| 70.538 | step | Power recovery |
| 73.539 | steps | last step ended |
| 75.255 | state | check after the steps: pass |
| 75.255 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 75.255 | state | All four switches run with spanning tree off. pass |
| 75.255 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 75.255 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 75.255 | state | Both cables of every host are eligible in its LACP bond. pass |
| 75.255 | streams | measurement ended; captures wait for final replies |
| 75.769 | stopped | captures and streams stopped |
| 75.800 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 75.831 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 75.872 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 75.901 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 75.905 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
