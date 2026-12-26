# PASS — primary-power-loss

Withdraw all data links of switch1 in its checked primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions on the host bonds.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:bond0 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.208055 to 0.416014 s | pass |
| switch1 power restored | host2:bond0 → host1:bond0 | 5 s | 4 at one ping every 100 ms | 0.208039 to 0.416057 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch1** · pass

- Data cables lost carrier and the guest was paused for 20.052 s.
- The new boot was detected at +9.893 s, with all lab checks passing at +11.023 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · the test stops its switch, so it is not captured.
- switch2:eth1 · 176 frames (85 from 52:54:00:7b:74:01, 91 from 52:54:00:97:7e:01), most in 10 s: 71, from 35.8002 s (switch1 power restored), most in 1 s: 30 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.411975 to 60.0886 s, switch2 -0.369806 to 60.1194 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.975 | test | primary-power-loss started in lab small-mlag-mac-move |
| -0.455 | state | lab state before the test, try 1: pass |
| -0.412 | switch1 log | script,info networka primary-power-loss start |
| -0.370 | switch2 log | script,info networka primary-power-loss start |
| -0.364 | switch log | marker 'networka primary-power-loss start' written on switch1, switch2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.112 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.883 | quiet window | clean |
| 3.883 | step | Baseline |
| 7.884 | step | switch1 power lost |
| 8.099 | power | cutting power to switch1 |
| 8.596 | power | switch1 off and all data cables down |
| 9.044 | switch2 log | interface,info ether2 link down |
| 9.047 | switch2 log | bridge,warning "bridge" peer link down |
| 28.596 | step | switch1 power restored |
| 28.648 | power | restoring power to switch1 |
| 29.055 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.265 | power | switch1 running and all data cables up |
| 34.051 | switch2 log | bridge,warning "bridge" peer link down |
| 35.974 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 35.982 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 37.534 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 37.542 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 38.916 | switch1 log | system,error,critical router was rebooted without proper shutdown |
| 38.916 | switch1 log | interface,info lo link up |
| 38.916 | switch1 log | interface,info mgmt link up |
| 38.916 | switch1 log | interface,info host1 link up |
| 38.916 | switch1 log | interface,info host2 link up |
| 38.916 | switch1 log | interface,info host1 link down |
| 38.916 | switch1 log | interface,info host1 link up |
| 38.916 | switch1 log | interface,info host2 link down |
| 38.916 | switch1 log | interface,info host2 link up |
| 38.916 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe7b:7400 via rest-api |
| 39.671 | recovery | full lab state after the power loss of switch1: pass |
| 55.671 | step | Power recovery |
| 58.672 | steps | last step ended |
| 59.554 | state | check after the steps: pass |
| 59.554 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 59.554 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 59.554 | streams | measurement ended; captures wait for final replies |
| 60.066 | stopped | captures and streams stopped |
| 60.089 | switch1 log | script,info networka primary-power-loss end |
| 60.119 | switch2 log | script,info networka primary-power-loss end |
| 60.124 | switch log | marker 'networka primary-power-loss end' written on switch1, switch2 |
