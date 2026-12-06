# FAIL — power-loss-a-secondary

Withdraw all data cables of switch-a2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a2 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host1:bond0 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.103621 to 0.313082 s | pass |
| switch-a2 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.211034 s | pass |
| switch-a2 power restored | host1:bond0 → host2:bond0 | 5 s | 291 at one ping every 100 ms | 22.5218 to 22.7372 s | fail |
| switch-a2 power restored | host2:bond0 → host1:bond0 | 5 s | 292 at one ping every 100 ms | 22.5463 to 22.7499 s | fail |

**Power loss of switch-a2** · pass

- Data cables lost carrier and the guest was paused for 20.093 s.
- The new boot was detected at +28.744 s, with all lab checks passing at +39.689 s after power-on dispatch, against a 180 s recovery deadline.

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
| -5.629 | test | power-loss-a-secondary started in lab lts-off-m0-s2 |
| -4.682 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -3.810 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -2.930 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -2.048 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -2.042 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | All four switches run RouterOS 7.24.7. pass |
| -0.116 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.116 | state | All four switches run with spanning tree off. pass |
| -0.116 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.116 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.751 | quiet window | clean |
| 3.751 | step | Baseline |
| 7.751 | step | switch-a2 power lost |
| 8.125 | power | cutting power to switch-a2 |
| 8.148 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, request absent at destination |
| 8.221 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, request absent at destination |
| 8.234 | switch-b2 log | interface,info inter-pair link down |
| 8.673 | switch-a1 log | interface,info ether2 link down |
| 8.742 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.961 | switch-b2 log | interface,info ether3 link down |
| 9.006 | power | switch-a2 off and all data cables down |
| 29.007 | step | switch-a2 power restored |
| 29.098 | power | restoring power to switch-a2 |
| 29.715 | switch-b2 log | interface,info inter-pair link up |
| 29.732 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.801 | host2-to-host1 | 216 pings lost at one ping every 100 ms, traffic stopped for 22.546 to 22.75 s, reply absent at source |
| 29.817 | host1-to-host2 | 215 pings lost at one ping every 100 ms, traffic stopped for 22.522 to 22.737 s, request absent at destination |
| 30.000 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 31.797 | power | switch-a2 running and all data cables up |
| 52.549 | host2-to-host1 | 76 pings lost at one ping every 100 ms, traffic stopped for 7.87 to 8.072 s, reply absent at source, request absent at destination |
| 52.556 | host1-to-host2 | 76 pings lost at one ping every 100 ms, traffic stopped for 7.855 to 8.061 s, request absent at destination |
| 56.328 | switch-a2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe84:700 via rest-api |
| 62.250 | recovery | full lab state after the power loss of switch-a2: fail |
| 68.788 | recovery | full lab state after the power loss of switch-a2: pass |
| 87.790 | steps | last step ended |
| 89.984 | state | check after the steps: pass |
| 89.984 | state | All four switches run RouterOS 7.24.7. pass |
| 89.984 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 89.984 | state | All four switches run with spanning tree off. pass |
| 89.984 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 89.984 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 89.984 | state | Both cables of every host are eligible in its LACP bond. pass |
| 89.984 | streams | measurement ended; captures wait for final replies |
| 90.489 | stopped | captures and streams stopped |
| 90.516 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 90.557 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 90.599 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 90.649 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 90.653 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
