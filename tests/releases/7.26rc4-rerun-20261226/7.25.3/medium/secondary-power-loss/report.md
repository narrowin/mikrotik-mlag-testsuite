# PASS — secondary-power-loss

Withdraw all data links of switch2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power lost | host1:eth1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power lost | host2:bond0 → host1:eth1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power lost | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power lost | host1:via-switch2 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207011 s | pass |
| switch2 power restored | host1:eth1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power restored | host2:bond0 → host1:eth1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power restored | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power restored | host1:via-switch2 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch2** · pass

- Data cables lost carrier and the guest was paused for 20.056 s.
- The new boot was detected at +10.881 s, with all lab checks passing at +11.635 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 174 frames (84 from 52:54:00:b5:99:01, 90 from 52:54:00:bc:0a:01), most in 10 s: 67, from 37.4262 s (switch2 power restored), most in 1 s: 28 · pass.
- switch2:eth1 · the test stops its switch, so it is not captured.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.442109 to 60.9766 s, switch1 -0.414341 to 61.0208 s, switch2 -0.381049 to 61.0581 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.024 | test | secondary-power-loss started in lab medium-mlag |
| -0.483 | state | lab state before the test, try 1: pass |
| -0.442 | access-switch log | script,info networka secondary-power-loss start |
| -0.414 | switch1 log | script,info networka secondary-power-loss start |
| -0.381 | switch2 log | script,info networka secondary-power-loss start |
| -0.379 | switch log | marker 'networka secondary-power-loss start' written on access-switch, switch1, switch2 |
| -0.128 | state | check before the steps: pass |
| -0.128 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.128 | state | All three switches run with spanning tree off. pass |
| -0.128 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.128 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.116 | capture | started at access-switch:eth2 |
| -0.116 | capture | started at host1:eth1 |
| -0.065 | capture | started at access-switch:eth1 |
| -0.065 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.148 | quiet window | clean |
| 4.148 | step | Baseline |
| 8.148 | step | switch2 power lost |
| 8.450 | power | cutting power to switch2 |
| 8.528 | host1-via-switch2-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1 |
| 8.618 | switch1 log | interface,info ether2 link down |
| 8.620 | switch1 log | bridge,warning "bridge" peer link down |
| 8.866 | power | switch2 off and all data cables down |
| 9.061 | access-switch log | interface,info ether3 link down |
| 28.866 | step | switch2 power restored |
| 28.922 | power | restoring power to switch2 |
| 29.644 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.706 | power | switch2 running and all data cables up |
| 30.055 | access-switch log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.653 | switch1 log | bridge,warning "bridge" peer link down |
| 40.388 | switch2 log | system,error,critical login failure for user admin from fe80::5054:1ff:feb5:9900 via rest-api |
| 40.557 | recovery | full lab state after the power loss of switch2: pass |
| 56.558 | step | Power recovery |
| 59.558 | steps | last step ended |
| 60.423 | state | check after the steps: pass |
| 60.423 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 60.423 | state | All three switches run with spanning tree off. pass |
| 60.423 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 60.423 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 60.423 | streams | measurement ended; captures wait for final replies |
| 60.937 | stopped | captures and streams stopped |
| 60.977 | access-switch log | script,info networka secondary-power-loss end |
| 61.021 | switch1 log | script,info networka secondary-power-loss end |
| 61.058 | switch2 log | script,info networka secondary-power-loss end |
| 61.066 | switch log | marker 'networka secondary-power-loss end' written on access-switch, switch1, switch2 |
