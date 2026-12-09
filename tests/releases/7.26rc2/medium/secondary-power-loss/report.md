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
| switch2 power lost | host1:via-switch2 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208001 s | pass |
| switch2 power restored | host1:eth1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power restored | host2:bond0 → host1:eth1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power restored | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power restored | host1:via-switch2 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch2** · pass

- Data cables lost carrier and the guest was paused for 20.051 s.
- The new boot was detected at +9.936 s, with all lab checks passing at +10.683 s after power-on dispatch, against a 180 s recovery deadline.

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
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.255 | test | secondary-power-loss started in lab medium-mlag |
| -0.746 | state | lab state before the test, try 1: pass |
| -0.710 | access-switch log | script,info networka secondary-power-loss start |
| -0.676 | switch1 log | script,info networka secondary-power-loss start |
| -0.652 | switch2 log | script,info networka secondary-power-loss start |
| -0.648 | switch log | marker 'networka secondary-power-loss start' written on access-switch, switch1, switch2 |
| -0.124 | state | check before the steps: pass |
| -0.124 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.124 | state | All three switches run with spanning tree off. pass |
| -0.124 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.124 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.066 | capture | started at access-switch:eth1 |
| -0.066 | capture | started at access-switch:eth2 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:via-switch1 |
| -0.066 | capture | started at host1:via-switch2 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.012 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.114 | quiet window | clean |
| 4.114 | step | Baseline |
| 8.114 | step | switch2 power lost |
| 8.368 | power | cutting power to switch2 |
| 8.425 | host1-via-switch2-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1 |
| 8.899 | access-switch log | interface,info ether3 link down |
| 8.948 | switch1 log | interface,info ether2 link down |
| 8.951 | switch1 log | bridge,warning "bridge" peer link down |
| 9.017 | power | switch2 off and all data cables down |
| 29.017 | step | switch2 power restored |
| 29.067 | power | restoring power to switch2 |
| 29.898 | access-switch log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.945 | power | switch2 running and all data cables up |
| 29.964 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.961 | switch1 log | bridge,warning "bridge" peer link down |
| 39.640 | switch2 log | system,error,critical router was rebooted without proper shutdown |
| 39.640 | switch2 log | interface,info lo link up |
| 39.640 | switch2 log | interface,info mgmt link up |
| 39.640 | switch2 log | interface,info access-switch link up |
| 39.640 | switch2 log | interface,info host2 link up |
| 39.640 | switch2 log | interface,info access-switch link down |
| 39.640 | switch2 log | interface,info access-switch link up |
| 39.640 | switch2 log | interface,info host2 link down |
| 39.640 | switch2 log | interface,info host2 link up |
| 39.640 | switch2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe92:c700 via rest-api |
| 39.751 | recovery | full lab state after the power loss of switch2: pass |
| 55.751 | step | Power recovery |
| 58.751 | steps | last step ended |
| 59.856 | state | check after the steps: pass |
| 59.856 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 59.856 | state | All three switches run with spanning tree off. pass |
| 59.856 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 59.856 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 59.856 | streams | measurement ended; captures wait for final replies |
| 60.369 | stopped | captures and streams stopped |
| 60.409 | access-switch log | script,info networka secondary-power-loss end |
| 60.448 | switch1 log | script,info networka secondary-power-loss end |
| 60.489 | switch2 log | script,info networka secondary-power-loss end |
| 60.499 | switch log | marker 'networka secondary-power-loss end' written on access-switch, switch1, switch2 |
