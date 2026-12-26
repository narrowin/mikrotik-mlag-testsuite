# FAIL — primary-reboot

Reboot switch1 in its checked primary role and measure both directions on the host bonds.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 5 s | 144 at one ping every 100 ms | 14.68 to 14.888 s | fail |
| Reboot switch1 | host2:bond0 → host1:bond0 | 5 s | 114 at one ping every 100 ms | 11.56 to 14.9662 s | fail |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | 138 at one ping every 100 ms | 13.944 to 14.152 s | fail |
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

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 41 s. The switch reported 5 s at +7.30283 s.
- Full lab state was pass at +19.6762 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 188 frames (97 from 52:54:00:eb:01:01, 91 from 52:54:00:f0:f5:01), most in 10 s: 67, from 23.1192 s (Reboot switch1), most in 1 s: 30 · pass.
- switch2:eth1 · 188 frames (97 from 52:54:00:eb:01:01, 91 from 52:54:00:f0:f5:01), most in 10 s: 67, from 23.1192 s (Reboot switch1), most in 1 s: 30 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.393367 to 48.1644 s, switch2 -0.363834 to 48.1942 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.944 | test | primary-reboot started in lab small-mlag-mac-move |
| -0.430 | state | lab state before the test, try 1: pass |
| -0.393 | switch1 log | script,info networka primary-reboot start |
| -0.364 | switch2 log | script,info networka primary-reboot start |
| -0.360 | switch log | marker 'networka primary-reboot start' written on switch1, switch2 |
| -0.120 | state | check before the steps: pass |
| -0.120 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.120 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host1:via-switch2 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.986 | quiet window | clean |
| 3.986 | step | Baseline |
| 7.986 | step | Reboot switch1 |
| 8.079 | reboot | dispatching the reboot to switch1 |
| 8.112 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.113 | reboot | switch1 command returned: accepted |
| 8.113 | switch2 log | bridge,warning "bridge" peer link down |
| 8.114 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.114 | switch1 log | bridge,warning "bridge" peer link down |
| 8.314 | host1-to-host2 | 144 pings lost at one ping every 100 ms, traffic stopped for 14.68 to 14.888 s, reply absent at destination, request absent at destination; lost requests seen at host1:eth1 94 of 144, host1:eth2 0 of 144, host2:eth1 7 of 144, host2:eth2 0 of 144; lost replies seen at host1:eth1 0 of 144, host1:eth2 0 of 144, host2:eth1 0 of 144, host2:eth2 0 of 144 |
| 8.314 | host2-to-host1 | 114 pings lost at one ping every 100 ms, traffic stopped for 11.56 to 14.966 s, request absent at destination; lost requests seen at host1:eth1 0 of 114, host1:eth2 0 of 114, host2:eth1 65 of 114, host2:eth2 0 of 114 |
| 8.322 | host1-via-switch2-to-host2 | 137 pings lost at one ping every 100 ms, traffic stopped for 13.944 to 14.152 s, request absent at destination; lost requests seen at host1:eth1 87 of 137, host1:eth2 0 of 137, host2:eth1 0 of 137, host2:eth2 0 of 137 |
| 14.625 | switch1 log | interface,info lo link up |
| 14.625 | switch1 log | interface,info mgmt link up |
| 14.625 | switch1 log | interface,info host1 link up |
| 14.625 | switch1 log | interface,info host2 link up |
| 16.163 | recovery | full lab state after reboot of switch1: fail |
| 19.327 | switch1 log | bridge,warning "bridge" peer link down |
| 21.953 | recovery | full lab state after reboot of switch1: fail |
| 23.125 | switch1 log | interface,info host1 link down |
| 23.126 | switch1 log | interface,info host1 link up |
| 23.132 | switch1 log | interface,info host2 link down |
| 23.134 | switch1 log | interface,info host2 link up |
| 23.514 | host1-via-switch2-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1 |
| 27.755 | recovery | full lab state after reboot of switch1: pass |
| 43.755 | step | Reboot recovery |
| 46.756 | steps | last step ended |
| 47.618 | state | check after the steps: pass |
| 47.618 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 47.618 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 47.618 | streams | measurement ended; captures wait for final replies |
| 48.127 | stopped | captures and streams stopped |
| 48.164 | switch1 log | script,info networka primary-reboot end |
| 48.194 | switch2 log | script,info networka primary-reboot end |
| 48.196 | switch log | marker 'networka primary-reboot end' written on switch1, switch2 |
