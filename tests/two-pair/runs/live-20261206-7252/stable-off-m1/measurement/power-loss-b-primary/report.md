# FAIL — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207076 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207306 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 199 at one ping every 100 ms | 20.6291 to 20.8352 s | fail |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 198 at one ping every 100 ms | 18.4156 to 18.621 s | fail |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.106 s.
- The new boot was detected at +28.199 s, with all lab checks passing at +32.166 s after power-on dispatch, against a 180 s recovery deadline.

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
| -5.470 | test | power-loss-b-primary started in lab stable-off-m1 |
| -4.622 | switch-a1 log | script,info networka power-loss-b-primary start |
| -3.794 | switch-a2 log | script,info networka power-loss-b-primary start |
| -2.960 | switch-b1 log | script,info networka power-loss-b-primary start |
| -2.126 | switch-b2 log | script,info networka power-loss-b-primary start |
| -2.112 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.122 | state | check before the steps: pass |
| -0.122 | state | All four switches run RouterOS 7.25.2. pass |
| -0.122 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.122 | state | All four switches run with spanning tree off. pass |
| -0.122 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.122 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.122 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.067 | capture | started at host1:bond0 |
| -0.067 | capture | started at host2:bond0 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.863 | quiet window | clean |
| 3.864 | step | Baseline |
| 7.866 | step | switch-b1 power lost |
| 8.276 | power | cutting power to switch-b1 |
| 8.305 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 8.308 | switch-a1 log | interface,info inter-pair link down |
| 8.376 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 8.818 | switch-a1 log | interface,info ether3 link down |
| 9.055 | power | switch-b1 off and all data cables down |
| 9.160 | switch-b2 log | interface,info ether2 link down |
| 9.192 | switch-b2 log | bridge,warning "bridge" peer link down |
| 29.058 | step | switch-b1 power restored |
| 29.162 | power | restoring power to switch-b1 |
| 29.764 | switch-a1 log | interface,info inter-pair link up |
| 29.838 | host1-to-host2 | 199 pings lost at one ping every 100 ms, traffic stopped for 20.629 to 20.835 s, reply absent at source, request absent at destination |
| 29.860 | host2-to-host1 | 178 pings lost at one ping every 100 ms, traffic stopped for 18.416 to 18.621 s, request absent at destination |
| 29.923 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 30.206 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 31.371 | power | switch-b1 running and all data cables up |
| 35.226 | switch-b2 log | bridge,warning "bridge" peer link down |
| 40.230 | switch-b2 log | bridge,warning "bridge" peer link down |
| 45.250 | switch-b2 log | bridge,warning "bridge" peer link down |
| 48.482 | host2-to-host1 | 20 pings lost at one ping every 100 ms, traffic stopped for 1.977 to 2.185 s, request absent at destination |
| 55.328 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:feac:600 via rest-api |
| 61.327 | recovery | full lab state after the power loss of switch-b1: pass |
| 80.332 | steps | last step ended |
| 82.440 | state | check after the steps: pass |
| 82.440 | state | All four switches run RouterOS 7.25.2. pass |
| 82.440 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 82.440 | state | All four switches run with spanning tree off. pass |
| 82.440 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 82.440 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 82.440 | state | Both cables of every host are eligible in its LACP bond. pass |
| 82.441 | streams | measurement ended; captures wait for final replies |
| 82.945 | stopped | captures and streams stopped |
| 82.974 | switch-a1 log | script,info networka power-loss-b-primary end |
| 83.015 | switch-a2 log | script,info networka power-loss-b-primary end |
| 83.071 | switch-b1 log | script,info networka power-loss-b-primary end |
| 83.121 | switch-b2 log | script,info networka power-loss-b-primary end |
| 83.126 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
