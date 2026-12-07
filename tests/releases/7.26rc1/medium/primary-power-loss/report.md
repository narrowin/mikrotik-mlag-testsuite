# PASS — primary-power-loss

Withdraw all data links of switch1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between host1 and host2.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host1:eth1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208001 s | pass |
| switch1 power lost | host2:bond0 → host1:eth1 | 5 s | 1 at one ping every 100 ms | 0 to 0.209 s | pass |
| switch1 power restored | host1:eth1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host2:bond0 → host1:eth1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch1** · pass

- Data cables lost carrier and the guest was paused for 20.038 s.
- The new boot was detected at +15.908 s, with all lab checks passing at +16.628 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.245 | test | primary-power-loss started in lab medium-mlag |
| -0.744 | state | lab state before the test, try 1: pass |
| -0.714 | access-switch log | script,info networka primary-power-loss start |
| -0.684 | switch1 log | script,info networka primary-power-loss start |
| -0.650 | switch2 log | script,info networka primary-power-loss start |
| -0.645 | switch log | marker 'networka primary-power-loss start' written on access-switch, switch1, switch2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.109 | state | All three switches run with spanning tree off. pass |
| -0.109 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.109 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:eth1 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.840 | quiet window | clean |
| 3.840 | step | Baseline |
| 7.841 | step | switch1 power lost |
| 8.056 | power | cutting power to switch1 |
| 8.111 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 8.112 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.400 | power | switch1 off and all data cables down |
| 8.404 | switch2 log | interface,info ether2 link down |
| 8.406 | switch2 log | bridge,warning "bridge" peer link down |
| 8.466 | access-switch log | interface,info ether2 link down |
| 28.400 | step | switch1 power restored |
| 28.438 | power | restoring power to switch1 |
| 29.134 | power | switch1 running and all data cables up |
| 29.426 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.472 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.424 | switch2 log | bridge,warning "bridge" peer link down |
| 42.839 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:feb4:4b00 via rest-api |
| 45.066 | recovery | full lab state after the power loss of switch1: pass |
| 61.067 | step | Power recovery |
| 64.067 | steps | last step ended |
| 65.173 | state | check after the steps: pass |
| 65.173 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 65.173 | state | All three switches run with spanning tree off. pass |
| 65.173 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 65.173 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 65.173 | streams | measurement ended; captures wait for final replies |
| 65.689 | stopped | captures and streams stopped |
| 65.723 | access-switch log | script,info networka primary-power-loss end |
| 65.762 | switch1 log | script,info networka primary-power-loss end |
| 65.793 | switch2 log | script,info networka primary-power-loss end |
| 65.798 | switch log | marker 'networka primary-power-loss end' written on access-switch, switch1, switch2 |
