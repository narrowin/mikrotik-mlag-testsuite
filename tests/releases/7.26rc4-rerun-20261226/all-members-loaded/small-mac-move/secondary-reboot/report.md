# FAIL — secondary-reboot

Reboot switch2 in its checked secondary role and measure both directions on the host bonds.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 25 at one ping every 100 ms | 2.496 to 2.70501 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch2

Reboot switch2 · pass

- Uptime before dispatch was 47 s. The switch reported 13 s at +16.3284 s.
- Full lab state was pass at +22.9002 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 189 frames (95 from 52:54:00:eb:01:01, 94 from 52:54:00:f0:f5:01), most in 10 s: 64, from 23.589 s (Reboot switch2), most in 1 s: 28 · pass.
- switch2:eth1 · 189 frames (95 from 52:54:00:eb:01:01, 94 from 52:54:00:f0:f5:01), most in 10 s: 64, from 23.589 s (Reboot switch2), most in 1 s: 28 · pass.

## Flood check

**fail**
- host1:bond0 → 10.110.0.255 · 493 frames at one every 100 ms, 1 returned to the sender, 42 reached the witness host2:bond0 once.
- host1:bond0 → 10.110.0.99 · 494 frames at one every 100 ms, 1 returned to the sender, 43 reached the witness host2:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.403935 to 51.8725 s, switch2 -0.375492 to 51.8966 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.941 | test | secondary-reboot started in lab small-mlag-mac-move |
| -0.425 | state | lab state before the test, try 1: pass |
| -0.404 | switch1 log | script,info networka secondary-reboot start |
| -0.375 | switch2 log | script,info networka secondary-reboot start |
| -0.374 | switch log | marker 'networka secondary-reboot start' written on switch1, switch2 |
| -0.134 | state | check before the steps: pass |
| -0.134 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.134 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:eth2 |
| -0.063 | capture | started at host1:via-switch2 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch2:eth1 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host1:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host1:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.456 | quiet window | clean |
| 4.456 | step | Baseline |
| 8.456 | step | Reboot switch2 |
| 8.547 | reboot | dispatching the reboot to switch2 |
| 8.582 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.583 | switch1 log | bridge,warning "bridge" peer link down |
| 8.584 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.584 | switch2 log | bridge,warning "bridge" peer link down |
| 8.590 | reboot | switch2 command returned: accepted |
| 8.735 | host1-via-switch2-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.705 s, request absent at destination; lost requests seen at host1:eth1 0 of 25, host1:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 24.889 | switch2 log | interface,info lo link up |
| 24.889 | switch2 log | interface,info mgmt link up |
| 24.889 | switch2 log | interface,info host1 link up |
| 24.889 | switch2 log | interface,info host2 link up |
| 24.955 | switch2 log | script,error collector logging could not find the active management route |
| 25.667 | recovery | full lab state after reboot of switch2: fail |
| 31.447 | recovery | full lab state after reboot of switch2: pass |
| 47.447 | step | Reboot recovery |
| 50.448 | steps | last step ended |
| 51.330 | state | check after the steps: pass |
| 51.330 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 51.330 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 51.330 | streams | measurement ended; captures wait for final replies |
| 51.841 | stopped | captures and streams stopped |
| 51.872 | switch1 log | script,info networka secondary-reboot end |
| 51.897 | switch2 log | script,info networka secondary-reboot end |
| 51.901 | switch log | marker 'networka secondary-reboot end' written on switch1, switch2 |
