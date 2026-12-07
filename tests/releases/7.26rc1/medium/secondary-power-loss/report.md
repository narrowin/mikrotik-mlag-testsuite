# PASS — secondary-power-loss

Withdraw all data links of switch2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between host1 and host2.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power lost | host1:eth1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power lost | host2:bond0 → host1:eth1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power restored | host1:eth1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power restored | host2:bond0 → host1:eth1 | 5 s | 1 at one ping every 100 ms | 0 to 0.208015 s | pass |
| Power recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch2** · pass

- Data cables lost carrier and the guest was paused for 20.044 s.
- The new boot was detected at +9.824 s, with all lab checks passing at +10.540 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.248 | test | secondary-power-loss started in lab medium-mlag |
| -0.751 | state | lab state before the test, try 1: pass |
| -0.722 | access-switch log | script,info networka secondary-power-loss start |
| -0.681 | switch1 log | script,info networka secondary-power-loss start |
| -0.641 | switch2 log | script,info networka secondary-power-loss start |
| -0.633 | switch log | marker 'networka secondary-power-loss start' written on access-switch, switch1, switch2 |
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
| 3.828 | quiet window | clean |
| 3.828 | step | Baseline |
| 7.828 | step | switch2 power lost |
| 8.053 | power | cutting power to switch2 |
| 8.239 | switch1 log | interface,info ether2 link down |
| 8.242 | switch1 log | bridge,warning "bridge" peer link down |
| 8.363 | access-switch log | interface,info ether3 link down |
| 8.433 | power | switch2 off and all data cables down |
| 28.433 | step | switch2 power restored |
| 28.477 | power | restoring power to switch2 |
| 29.242 | power | switch2 running and all data cables up |
| 29.248 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.370 | access-switch log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.245 | switch1 log | bridge,warning "bridge" peer link down |
| 37.337 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 38.671 | switch2 log | system,error,critical router was rebooted without proper shutdown |
| 38.671 | switch2 log | interface,info lo link up |
| 38.671 | switch2 log | interface,info mgmt link up |
| 38.671 | switch2 log | interface,info access-switch link up |
| 38.671 | switch2 log | interface,info host2 link up |
| 38.671 | switch2 log | interface,info access-switch link down |
| 38.671 | switch2 log | interface,info access-switch link up |
| 38.671 | switch2 log | interface,info host2 link down |
| 38.671 | switch2 log | interface,info host2 link up |
| 38.671 | switch2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe19:b100 via rest-api |
| 39.017 | recovery | full lab state after the power loss of switch2: pass |
| 55.017 | step | Power recovery |
| 58.017 | steps | last step ended |
| 59.142 | state | check after the steps: pass |
| 59.142 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 59.142 | state | All three switches run with spanning tree off. pass |
| 59.142 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 59.142 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 59.143 | streams | measurement ended; captures wait for final replies |
| 59.654 | stopped | captures and streams stopped |
| 59.687 | access-switch log | script,info networka secondary-power-loss end |
| 59.729 | switch1 log | script,info networka secondary-power-loss end |
| 59.764 | switch2 log | script,info networka secondary-power-loss end |
| 59.772 | switch log | marker 'networka secondary-power-loss end' written on access-switch, switch1, switch2 |
