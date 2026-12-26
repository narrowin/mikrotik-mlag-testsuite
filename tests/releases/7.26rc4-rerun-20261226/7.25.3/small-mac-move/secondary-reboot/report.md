# PASS — secondary-reboot

Reboot switch2 in its checked secondary role and measure both directions on the host bonds.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch2

Reboot switch2 · pass

- Uptime before dispatch was 40 s. The switch reported 4 s at +7.39304 s.
- Full lab state was pass at +13.9853 s, against a 60 s limit.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 205 frames (108 from 52:54:00:7b:74:01, 97 from 52:54:00:97:7e:01), most in 10 s: 69, from 14.4028 s (Reboot switch2), most in 1 s: 33 · pass.
- switch2:eth1 · 205 frames (108 from 52:54:00:7b:74:01, 97 from 52:54:00:97:7e:01), most in 10 s: 69, from 14.4028 s (Reboot switch2), most in 1 s: 33 · pass.

## Flood check

**pass**
- host1:bond0 → 10.110.0.255 · 409 frames at one every 100 ms, 0 returned to the sender, 44 reached the witness host2:bond0 once.
- host1:bond0 → 10.110.0.99 · 409 frames at one every 100 ms, 0 returned to the sender, 44 reached the witness host2:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.425599 to 43.0045 s, switch2 -0.385696 to 43.0332 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.986 | test | secondary-reboot started in lab small-mlag-mac-move |
| -0.462 | state | lab state before the test, try 1: pass |
| -0.426 | switch1 log | script,info networka secondary-reboot start |
| -0.386 | switch2 log | script,info networka secondary-reboot start |
| -0.375 | switch log | marker 'networka secondary-reboot start' written on switch1, switch2 |
| -0.134 | state | check before the steps: pass |
| -0.134 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.134 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.060 | capture | started at host2:bond0 |
| -0.060 | capture | started at switch1:eth1 |
| -0.060 | capture | started at switch2:eth1 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | flood check | started from host1:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host1:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.513 | quiet window | clean |
| 4.513 | step | Baseline |
| 8.513 | step | Reboot switch2 |
| 8.602 | reboot | dispatching the reboot to switch2 |
| 8.645 | reboot | switch2 command returned: accepted |
| 14.926 | switch1 log | bridge,warning "bridge" peer disconnected |
| 14.928 | switch1 log | bridge,warning "bridge" peer link down |
| 16.792 | recovery | full lab state after reboot of switch2: fail |
| 22.587 | recovery | full lab state after reboot of switch2: pass |
| 38.587 | step | Reboot recovery |
| 41.588 | steps | last step ended |
| 42.470 | state | check after the steps: pass |
| 42.470 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 42.470 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 42.471 | streams | measurement ended; captures wait for final replies |
| 42.982 | stopped | captures and streams stopped |
| 43.004 | switch1 log | script,info networka secondary-reboot end |
| 43.033 | switch2 log | script,info networka secondary-reboot end |
| 43.038 | switch log | marker 'networka secondary-reboot end' written on switch1, switch2 |
