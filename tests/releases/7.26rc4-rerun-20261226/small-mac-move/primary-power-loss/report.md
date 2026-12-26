# PASS — primary-power-loss

Withdraw all data links of switch1 in its checked primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions on the host bonds.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208035 s | pass |
| switch1 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch1** · pass

- Data cables lost carrier and the guest was paused for 20.057 s.
- The new boot was detected at +15.837 s, with all lab checks passing at +17.009 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · the test stops its switch, so it is not captured.
- switch2:eth1 · 199 frames (103 from 52:54:00:94:99:01, 96 from 52:54:00:a3:ea:01), most in 10 s: 66, from 37.2414 s (switch1 power restored), most in 1 s: 30 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.407531 to 65.9641 s, switch2 -0.365439 to 66.0036 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.976 | test | primary-power-loss started in lab small-mlag-mac-move |
| -0.430 | state | lab state before the test, try 1: pass |
| -0.408 | switch1 log | script,info networka primary-power-loss start |
| -0.365 | switch2 log | script,info networka primary-power-loss start |
| -0.363 | switch log | marker 'networka primary-power-loss start' written on switch1, switch2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.112 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.876 | quiet window | clean |
| 3.876 | step | Baseline |
| 7.876 | step | switch1 power lost |
| 8.094 | power | cutting power to switch1 |
| 8.229 | switch2 log | interface,info ether2 link down |
| 8.235 | switch2 log | bridge,warning "bridge" peer link down |
| 8.464 | power | switch1 off and all data cables down |
| 28.464 | step | switch1 power restored |
| 28.520 | power | restoring power to switch1 |
| 29.121 | power | switch1 running and all data cables up |
| 29.234 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.243 | switch2 log | bridge,warning "bridge" peer link down |
| 39.209 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 44.045 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fea3:ea00 via rest-api |
| 45.529 | recovery | full lab state after the power loss of switch1: pass |
| 61.529 | step | Power recovery |
| 64.530 | steps | last step ended |
| 65.415 | state | check after the steps: pass |
| 65.415 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 65.415 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 65.415 | streams | measurement ended; captures wait for final replies |
| 65.924 | stopped | captures and streams stopped |
| 65.964 | switch1 log | script,info networka primary-power-loss end |
| 66.004 | switch2 log | script,info networka primary-power-loss end |
| 66.010 | switch log | marker 'networka primary-power-loss end' written on switch1, switch2 |
