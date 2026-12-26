# PASS — primary-reboot

Reboot switch1 in its checked primary role and measure both directions on the host bonds.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 5 s | 25 at one ping every 100 ms | 2.49698 to 2.70402 s | pass |
| Reboot switch1 | host2:bond0 → host1:bond0 | 5 s | 25 at one ping every 100 ms | 2.49606 to 2.70402 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 39 s. The switch reported 5 s at +7.36202 s.
- Full lab state was pass at +13.9332 s, against a 60 s limit.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 202 frames (96 from 52:54:00:7b:74:01, 106 from 52:54:00:97:7e:01), most in 10 s: 67, from 13.2964 s (Reboot switch1), most in 1 s: 31 · pass.
- switch2:eth1 · 202 frames (96 from 52:54:00:7b:74:01, 106 from 52:54:00:97:7e:01), most in 10 s: 67, from 13.2964 s (Reboot switch1), most in 1 s: 31 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.408888 to 42.2932 s, switch2 -0.373298 to 42.3342 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.978 | test | primary-reboot started in lab small-mlag-mac-move |
| -0.442 | state | lab state before the test, try 1: pass |
| -0.409 | switch1 log | script,info networka primary-reboot start |
| -0.373 | switch2 log | script,info networka primary-reboot start |
| -0.366 | switch log | marker 'networka primary-reboot start' written on switch1, switch2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.115 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.060 | capture | started at switch1:eth1 |
| -0.060 | capture | started at switch2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.840 | quiet window | clean |
| 3.840 | step | Baseline |
| 7.841 | step | Reboot switch1 |
| 7.938 | reboot | dispatching the reboot to switch1 |
| 7.981 | reboot | switch1 command returned: accepted |
| 8.110 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.704 s, request absent at destination |
| 8.110 | host2-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination |
| 14.252 | switch2 log | bridge,warning "bridge" peer disconnected |
| 14.254 | switch2 log | bridge,warning "bridge" peer link down |
| 16.079 | recovery | full lab state after reboot of switch1: fail |
| 21.871 | recovery | full lab state after reboot of switch1: pass |
| 37.872 | step | Reboot recovery |
| 40.872 | steps | last step ended |
| 41.745 | state | check after the steps: pass |
| 41.745 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 41.745 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 41.746 | streams | measurement ended; captures wait for final replies |
| 42.258 | stopped | captures and streams stopped |
| 42.293 | switch1 log | script,info networka primary-reboot end |
| 42.334 | switch2 log | script,info networka primary-reboot end |
| 42.344 | switch log | marker 'networka primary-reboot end' written on switch1, switch2 |
