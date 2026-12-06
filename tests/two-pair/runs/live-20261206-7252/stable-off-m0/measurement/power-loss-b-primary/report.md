# FAIL — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 5 at one ping every 100 ms | 0.314154 to 0.522424 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 4 at one ping every 100 ms | 0.212879 to 0.417848 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 206 at one ping every 100 ms | 19.1731 to 19.3806 s | fail |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 205 at one ping every 100 ms | 19.1045 to 19.3063 s | fail |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.116 s.
- The new boot was detected at +28.945 s, with all lab checks passing at +31.626 s after power-on dispatch, against a 180 s recovery deadline.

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
| -5.440 | test | power-loss-b-primary started in lab stable-off-m0 |
| -4.590 | switch-a1 log | script,info networka power-loss-b-primary start |
| -3.786 | switch-a2 log | script,info networka power-loss-b-primary start |
| -2.953 | switch-b1 log | script,info networka power-loss-b-primary start |
| -2.229 | switch-b2 log | script,info networka power-loss-b-primary start |
| -2.219 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | All four switches run RouterOS 7.25.2. pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.743 | quiet window | clean |
| 3.744 | step | Baseline |
| 7.744 | step | switch-b1 power lost |
| 8.049 | power | cutting power to switch-b1 |
| 8.108 | switch-a1 log | interface,info ether3 link down |
| 8.109 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.204 s, request absent at destination |
| 8.147 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, request absent at destination |
| 8.158 | switch-a1 log | interface,info inter-pair link down |
| 8.207 | switch-b2 log | interface,info ether2 link down |
| 8.247 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.312 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.314 to 0.522 s, request absent at destination |
| 8.352 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.213 to 0.418 s, request absent at destination |
| 9.249 | power | switch-b1 off and all data cables down |
| 29.249 | step | switch-b1 power restored |
| 29.365 | power | restoring power to switch-b1 |
| 30.377 | switch-a1 log | interface,info inter-pair link up |
| 30.397 | host1-to-host2 | 185 pings lost at one ping every 100 ms, traffic stopped for 19.173 to 19.381 s, reply absent at source |
| 30.453 | host2-to-host1 | 184 pings lost at one ping every 100 ms, traffic stopped for 19.105 to 19.306 s, request absent at destination |
| 31.147 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 31.292 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 32.294 | power | switch-b1 running and all data cables up |
| 36.318 | switch-b2 log | bridge,warning "bridge" peer link down |
| 41.331 | switch-b2 log | bridge,warning "bridge" peer link down |
| 46.343 | switch-b2 log | bridge,warning "bridge" peer link down |
| 49.778 | host1-to-host2 | 21 pings lost at one ping every 100 ms, traffic stopped for 2.099 to 2.303 s, reply absent at source |
| 49.860 | host2-to-host1 | 21 pings lost at one ping every 100 ms, traffic stopped for 2.08 to 2.284 s, request absent at destination |
| 56.180 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:feab:500 via rest-api |
| 60.991 | recovery | full lab state after the power loss of switch-b1: pass |
| 79.991 | steps | last step ended |
| 82.081 | state | check after the steps: pass |
| 82.081 | state | All four switches run RouterOS 7.25.2. pass |
| 82.081 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 82.081 | state | All four switches run with spanning tree off. pass |
| 82.081 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 82.081 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 82.081 | state | Both cables of every host are eligible in its LACP bond. pass |
| 82.081 | streams | measurement ended; captures wait for final replies |
| 82.586 | stopped | captures and streams stopped |
| 82.619 | switch-a1 log | script,info networka power-loss-b-primary end |
| 82.663 | switch-a2 log | script,info networka power-loss-b-primary end |
| 82.699 | switch-b1 log | script,info networka power-loss-b-primary end |
| 82.751 | switch-b2 log | script,info networka power-loss-b-primary end |
| 82.755 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
