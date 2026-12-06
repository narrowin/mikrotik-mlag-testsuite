# FAIL — power-loss-a-secondary

Withdraw all data cables of switch-a2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a2 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host1:bond0 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.105301 to 0.306535 s | pass |
| switch-a2 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.200546 s | pass |
| switch-a2 power restored | host1:bond0 → host2:bond0 | 5 s | 269 at one ping every 100 ms | 27.9622 to 28.1679 s | fail |
| switch-a2 power restored | host2:bond0 → host1:bond0 | 5 s | 270 at one ping every 100 ms | 28.0071 to 28.2142 s | fail |

**Power loss of switch-a2** · pass

- Data cables lost carrier and the guest was paused for 20.077 s.
- The new boot was detected at +28.405 s, with all lab checks passing at +31.154 s after power-on dispatch, against a 180 s recovery deadline.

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
| -5.897 | test | power-loss-a-secondary started in lab lts-off-m1-s2 |
| -4.985 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -4.067 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -3.176 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -2.212 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -2.205 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | All four switches run RouterOS 7.24.7. pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.748 | quiet window | clean |
| 3.748 | step | Baseline |
| 7.749 | step | switch-a2 power lost |
| 8.111 | power | cutting power to switch-a2 |
| 8.134 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.307 s, reply absent at source, request absent at destination |
| 8.163 | switch-b2 log | interface,info inter-pair link down |
| 8.183 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.201 s, request absent at destination |
| 8.278 | switch-b2 log | interface,info ether3 link down |
| 8.597 | switch-a1 log | interface,info ether2 link down |
| 8.664 | switch-a1 log | bridge,warning "bridge" peer link down |
| 9.158 | power | switch-a2 off and all data cables down |
| 29.161 | step | switch-a2 power restored |
| 29.235 | power | restoring power to switch-a2 |
| 29.830 | switch-b2 log | interface,info inter-pair link up |
| 29.853 | host2-to-host1 | 270 pings lost at one ping every 100 ms, traffic stopped for 28.007 to 28.214 s, reply absent at source, request absent at destination |
| 29.923 | host1-to-host2 | 269 pings lost at one ping every 100 ms, traffic stopped for 27.962 to 28.168 s, request absent at destination |
| 30.298 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 30.671 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 31.622 | power | switch-a2 running and all data cables up |
| 55.361 | switch-a2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe86:700 via rest-api |
| 60.390 | recovery | full lab state after the power loss of switch-a2: pass |
| 79.390 | steps | last step ended |
| 82.426 | state | check after the steps: pass |
| 82.426 | state | All four switches run RouterOS 7.24.7. pass |
| 82.426 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 82.426 | state | All four switches run with spanning tree off. pass |
| 82.426 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 82.426 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 82.426 | state | Both cables of every host are eligible in its LACP bond. pass |
| 82.426 | streams | measurement ended; captures wait for final replies |
| 82.930 | stopped | captures and streams stopped |
| 82.956 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 82.987 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 83.015 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 83.048 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 83.053 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
