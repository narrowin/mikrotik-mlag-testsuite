# FAIL — power-loss-b-secondary

Withdraw all data cables of switch-b2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b2 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host1:bond0 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.103991 to 0.30611 s | pass |
| switch-b2 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.206374 s | pass |
| switch-b2 power restored | host1:bond0 → host2:bond0 | 5 s | 271 at one ping every 100 ms | 28.1095 to 28.3174 s | fail |
| switch-b2 power restored | host2:bond0 → host1:bond0 | 5 s | 269 at one ping every 100 ms | 28.0002 to 28.2061 s | fail |

**Power loss of switch-b2** · pass

- Data cables lost carrier and the guest was paused for 20.111 s.
- The new boot was detected at +28.442 s, with all lab checks passing at +31.158 s after power-on dispatch, against a 180 s recovery deadline.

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
| -5.213 | test | power-loss-b-secondary started in lab lts-off-m0-s2 |
| -4.451 | switch-a1 log | script,info networka power-loss-b-secondary start |
| -3.696 | switch-a2 log | script,info networka power-loss-b-secondary start |
| -2.954 | switch-b1 log | script,info networka power-loss-b-secondary start |
| -2.177 | switch-b2 log | script,info networka power-loss-b-secondary start |
| -2.172 | switch log | marker 'networka power-loss-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | All four switches run RouterOS 7.24.7. pass |
| -0.111 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.111 | state | All four switches run with spanning tree off. pass |
| -0.111 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.111 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.111 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.757 | quiet window | clean |
| 3.757 | step | Baseline |
| 7.757 | step | switch-b2 power lost |
| 8.123 | power | cutting power to switch-b2 |
| 8.158 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.306 s, request absent at destination |
| 8.197 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, request absent at destination |
| 8.224 | switch-a2 log | interface,info inter-pair link down |
| 8.546 | switch-b1 log | interface,info ether2 link down |
| 8.614 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.980 | switch-a2 log | interface,info ether3 link down |
| 9.596 | power | switch-b2 off and all data cables down |
| 29.599 | step | switch-b2 power restored |
| 29.707 | power | restoring power to switch-b2 |
| 30.445 | switch-a2 log | interface,info inter-pair link up |
| 30.529 | host1-to-host2 | 271 pings lost at one ping every 100 ms, traffic stopped for 28.109 to 28.317 s, reply absent at source, request absent at destination |
| 30.583 | switch-b1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 30.585 | host2-to-host1 | 269 pings lost at one ping every 100 ms, traffic stopped for 28 to 28.206 s, request absent at destination |
| 31.036 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 32.101 | power | switch-b2 running and all data cables up |
| 56.025 | switch-b2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe84:300 via rest-api |
| 60.865 | recovery | full lab state after the power loss of switch-b2: pass |
| 79.866 | steps | last step ended |
| 81.990 | state | check after the steps: pass |
| 81.990 | state | All four switches run RouterOS 7.24.7. pass |
| 81.990 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 81.990 | state | All four switches run with spanning tree off. pass |
| 81.990 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 81.990 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 81.990 | state | Both cables of every host are eligible in its LACP bond. pass |
| 81.991 | streams | measurement ended; captures wait for final replies |
| 82.497 | stopped | captures and streams stopped |
| 82.532 | switch-a1 log | script,info networka power-loss-b-secondary end |
| 82.570 | switch-a2 log | script,info networka power-loss-b-secondary end |
| 82.608 | switch-b1 log | script,info networka power-loss-b-secondary end |
| 82.645 | switch-b2 log | script,info networka power-loss-b-secondary end |
| 82.651 | switch log | marker 'networka power-loss-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
