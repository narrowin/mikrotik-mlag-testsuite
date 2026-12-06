# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 5 at one ping every 100 ms | 0.209119 to 0.416069 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 3 at one ping every 100 ms | 0.102197 to 0.308343 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 217 at one ping every 100 ms | 22.4903 to 22.6952 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 215 at one ping every 100 ms | 20.2961 to 20.5048 s | fail |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.120 s.
- The new boot was detected at +28.502 s, with all lab checks passing at +31.255 s after power-on dispatch, against a 180 s recovery deadline.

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
| -5.768 | test | power-loss-a-primary started in lab stable-off-m0 |
| -4.904 | switch-a1 log | script,info networka power-loss-a-primary start |
| -4.090 | switch-a2 log | script,info networka power-loss-a-primary start |
| -3.151 | switch-b1 log | script,info networka power-loss-a-primary start |
| -2.275 | switch-b2 log | script,info networka power-loss-a-primary start |
| -2.264 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | All four switches run RouterOS 7.25.2. pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.755 | quiet window | clean |
| 3.755 | step | Baseline |
| 7.757 | step | switch-a1 power lost |
| 8.104 | power | cutting power to switch-a1 |
| 8.133 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.108 to 0.312 s, request absent at destination |
| 8.188 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.196 | switch-b1 log | interface,info inter-pair link down |
| 8.287 | switch-a2 log | interface,info ether2 link down |
| 8.332 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.446 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, request absent at destination |
| 8.496 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.102 to 0.308 s, request absent at destination |
| 9.100 | switch-b1 log | interface,info ether3 link down |
| 9.175 | power | switch-a1 off and all data cables down |
| 29.177 | step | switch-a1 power restored |
| 29.294 | power | restoring power to switch-a1 |
| 30.003 | switch-b1 log | interface,info inter-pair link up |
| 30.055 | host1-to-host2 | 217 pings lost at one ping every 100 ms, traffic stopped for 22.49 to 22.695 s, request absent at destination |
| 30.111 | host2-to-host1 | 196 pings lost at one ping every 100 ms, traffic stopped for 20.296 to 20.505 s, reply absent at source |
| 30.149 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 30.380 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 31.758 | power | switch-a1 running and all data cables up |
| 35.431 | switch-a2 log | bridge,warning "bridge" peer link down |
| 40.456 | switch-a2 log | bridge,warning "bridge" peer link down |
| 45.471 | switch-a2 log | bridge,warning "bridge" peer link down |
| 50.715 | host2-to-host1 | 19 pings lost at one ping every 100 ms, traffic stopped for 1.875 to 2.08 s, reply absent at source |
| 55.737 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:feab:200 via rest-api |
| 60.549 | recovery | full lab state after the power loss of switch-a1: pass |
| 79.554 | steps | last step ended |
| 81.690 | state | check after the steps: pass |
| 81.690 | state | All four switches run RouterOS 7.25.2. pass |
| 81.690 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 81.690 | state | All four switches run with spanning tree off. pass |
| 81.690 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 81.690 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 81.690 | state | Both cables of every host are eligible in its LACP bond. pass |
| 81.690 | streams | measurement ended; captures wait for final replies |
| 82.196 | stopped | captures and streams stopped |
| 82.230 | switch-a1 log | script,info networka power-loss-a-primary end |
| 82.265 | switch-a2 log | script,info networka power-loss-a-primary end |
| 82.316 | switch-b1 log | script,info networka power-loss-a-primary end |
| 82.351 | switch-b2 log | script,info networka power-loss-a-primary end |
| 82.357 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
