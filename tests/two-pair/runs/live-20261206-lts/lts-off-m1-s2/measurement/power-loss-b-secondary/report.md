# FAIL — power-loss-b-secondary

Withdraw all data cables of switch-b2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b2 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207042 s | pass |
| switch-b2 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.202821 s | pass |
| switch-b2 power restored | host1:bond0 → host2:bond0 | 5 s | 279 at one ping every 100 ms | 29.0938 to 29.2999 s | fail |
| switch-b2 power restored | host2:bond0 → host1:bond0 | 5 s | 279 at one ping every 100 ms | 29.1077 to 29.3102 s | fail |

**Power loss of switch-b2** · pass

- Data cables lost carrier and the guest was paused for 20.131 s.
- The new boot was detected at +28.577 s, with all lab checks passing at +31.506 s after power-on dispatch, against a 180 s recovery deadline.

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
| -4.948 | test | power-loss-b-secondary started in lab lts-off-m1-s2 |
| -4.221 | switch-a1 log | script,info networka power-loss-b-secondary start |
| -3.493 | switch-a2 log | script,info networka power-loss-b-secondary start |
| -2.767 | switch-b1 log | script,info networka power-loss-b-secondary start |
| -2.028 | switch-b2 log | script,info networka power-loss-b-secondary start |
| -2.021 | switch log | marker 'networka power-loss-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | All four switches run RouterOS 7.24.7. pass |
| -0.116 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.116 | state | All four switches run with spanning tree off. pass |
| -0.116 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.116 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host2:bond0 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.748 | quiet window | clean |
| 3.748 | step | Baseline |
| 7.749 | step | switch-b2 power lost |
| 8.102 | power | cutting power to switch-b2 |
| 8.125 | switch-a2 log | interface,info inter-pair link down |
| 8.151 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.203 s, request absent at destination |
| 8.204 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 8.689 | switch-b1 log | interface,info ether2 link down |
| 8.733 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.924 | switch-a2 log | interface,info ether3 link down |
| 9.220 | power | switch-b2 off and all data cables down |
| 29.221 | step | switch-b2 power restored |
| 29.351 | power | restoring power to switch-b2 |
| 29.957 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 30.004 | switch-a2 log | interface,info inter-pair link up |
| 30.058 | host2-to-host1 | 279 pings lost at one ping every 100 ms, traffic stopped for 29.108 to 29.31 s, request absent at destination |
| 30.111 | host1-to-host2 | 279 pings lost at one ping every 100 ms, traffic stopped for 29.094 to 29.3 s, reply absent at source, request absent at destination |
| 30.727 | switch-b1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 31.894 | power | switch-b2 running and all data cables up |
| 56.352 | switch-b2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe86:300 via rest-api |
| 60.856 | recovery | full lab state after the power loss of switch-b2: pass |
| 79.860 | steps | last step ended |
| 82.308 | state | check after the steps: pass |
| 82.308 | state | All four switches run RouterOS 7.24.7. pass |
| 82.308 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 82.308 | state | All four switches run with spanning tree off. pass |
| 82.308 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 82.308 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 82.308 | state | Both cables of every host are eligible in its LACP bond. pass |
| 82.309 | streams | measurement ended; captures wait for final replies |
| 82.812 | stopped | captures and streams stopped |
| 82.843 | switch-a1 log | script,info networka power-loss-b-secondary end |
| 82.883 | switch-a2 log | script,info networka power-loss-b-secondary end |
| 82.914 | switch-b1 log | script,info networka power-loss-b-secondary end |
| 82.965 | switch-b2 log | script,info networka power-loss-b-secondary end |
| 82.974 | switch log | marker 'networka power-loss-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
