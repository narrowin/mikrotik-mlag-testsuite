# FAIL — secondary-reboot

Reboot switch2 in its checked secondary role and measure both directions on the host bonds.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.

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

- Uptime before dispatch was 46 s. The switch reported 6 s at +9.36929 s.
- Full lab state was pass at +15.9377 s, against a 60 s limit.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 182 frames (93 from 52:54:00:94:99:01, 89 from 52:54:00:a3:ea:01), most in 10 s: 72, from 22.6269 s (Reboot switch2), most in 1 s: 36 · pass.
- switch2:eth1 · 182 frames (93 from 52:54:00:94:99:01, 89 from 52:54:00:a3:ea:01), most in 10 s: 72, from 22.6269 s (Reboot switch2), most in 1 s: 36 · pass.

## Flood check

**fail**
- host1:bond0 → 10.110.0.255 · 427 frames at one every 100 ms, 23 returned to the sender, 43 reached the witness host2:bond0 once.
- host1:bond0 → 10.110.0.99 · 427 frames at one every 100 ms, 23 returned to the sender, 43 reached the witness host2:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.406865 to 44.936 s, switch2 -0.365807 to 44.9742 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.976 | test | secondary-reboot started in lab small-mlag-mac-move |
| -0.436 | state | lab state before the test, try 1: pass |
| -0.407 | switch1 log | script,info networka secondary-reboot start |
| -0.366 | switch2 log | script,info networka secondary-reboot start |
| -0.360 | switch log | marker 'networka secondary-reboot start' written on switch1, switch2 |
| -0.130 | state | check before the steps: pass |
| -0.130 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.130 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host1:eth1 |
| -0.060 | capture | started at host1:eth2 |
| -0.060 | capture | started at host2:bond0 |
| -0.060 | capture | started at switch1:eth1 |
| -0.060 | capture | started at switch2:eth1 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | flood check | started from host1:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host1:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.453 | quiet window | clean |
| 4.453 | step | Baseline |
| 8.453 | step | Reboot switch2 |
| 8.560 | reboot | dispatching the reboot to switch2 |
| 8.597 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.597 | switch1 log | bridge,warning "bridge" peer link down |
| 8.600 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.601 | switch2 log | bridge,warning "bridge" peer link down |
| 8.603 | reboot | switch2 command returned: accepted |
| 18.722 | recovery | full lab state after reboot of switch2: fail |
| 21.622 | switch2 log | bridge,warning "bridge" peer link down |
| 23.604 | switch2 log | interface,info host1 link down |
| 23.606 | switch2 log | interface,info host1 link up |
| 23.614 | switch2 log | interface,info host2 link down |
| 23.615 | switch2 log | interface,info host2 link up |
| 24.498 | recovery | full lab state after reboot of switch2: pass |
| 40.498 | step | Reboot recovery |
| 43.499 | steps | last step ended |
| 44.383 | state | check after the steps: pass |
| 44.383 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 44.383 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 44.383 | streams | measurement ended; captures wait for final replies |
| 44.895 | stopped | captures and streams stopped |
| 44.936 | switch1 log | script,info networka secondary-reboot end |
| 44.974 | switch2 log | script,info networka secondary-reboot end |
| 44.982 | switch log | marker 'networka secondary-reboot end' written on switch1, switch2 |
