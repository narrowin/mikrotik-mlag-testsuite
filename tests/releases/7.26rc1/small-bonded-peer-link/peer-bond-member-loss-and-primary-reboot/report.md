# FAIL — peer-bond-member-loss-and-primary-reboot

Cut one member of the two-member LACP peer link, then reboot the MLAG primary before restoring that member. Measure traffic through loss, reboot and return.

- Step Reboot the primary with one peer bond member down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Both peer bond members forwarding | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | host1:bond0 → mac-move-host:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | mac-move-host:bond0 → host1:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the primary with one peer bond member down | host1:bond0 → mac-move-host:bond0 | 5 s | 57 at one ping every 100 ms | 5.395 to 5.60585 s | fail |
| Reboot the primary with one peer bond member down | mac-move-host:bond0 → host1:bond0 | 5 s | 56 at one ping every 100 ms | 5.40898 to 5.61601 s | fail |
| Reboot the primary with one peer bond member down | host1:bond0 → host2:bond0 | 5 s | 148 at one ping every 100 ms | 15.168 to 15.376 s | fail |
| Peer bond member eth5 restored | host1:bond0 → mac-move-host:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 restored | mac-move-host:bond0 → host1:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 restored | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Both peer bond members forwarding state** · pass
- The peer bond member selected for withdrawal forwards on both peers. · pass

**Peer bond member eth5 down state** · pass
- Both peers keep ICCP and the surviving member while ether6 has no carrier. · pass

**Reboot the primary with one peer bond member down state** · pass
- Both peers keep ICCP and the surviving member while ether6 has no carrier. · pass

**Peer bond member eth5 restored state** · pass
- The peer bond member selected for withdrawal forwards on both peers. · pass

**quiet window** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot the primary with one peer bond member down · pass

- Uptime before dispatch was 73 s. The switch reported 9 s at +12.3228 s.
- Full lab state was pass at +19.1726 s, against a 120 s limit.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Peer bond member eth5 down | switch1 8.02004 to 24.2719 s, switch2 8.02004 to 24.2719 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 down | switch1 8.02004 to 24.2719 s, switch2 8.02004 to 24.2719 s | must\_not heartbeat timeout | pass | not logged |
| Peer bond member eth5 restored | switch1 59.757 to 67.8247 s, switch2 59.757 to 67.8247 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 restored | switch1 59.757 to 67.8247 s, switch2 59.757 to 67.8247 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.472 | test | peer-bond-member-loss-and-primary-reboot started in lab small-bonded-peer-link |
| -6.804 | state | lab state before the test, try 1: fail |
| -1.563 | state | lab state before the test, try 2: pass |
| -1.535 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -1.504 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -1.498 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot start' written on switch1, switch2 |
| -0.513 | state | check before the steps: pass |
| -0.513 | state | Both peers run RouterOS 7.26rc1. pass |
| -0.513 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.513 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.513 | state | Both peers use the LACP bond as their peer port. pass |
| -0.513 | state | The surviving peer bond member forwards on both peers. pass |
| -0.158 | capture | started at host1:bond0 |
| -0.158 | capture | started at host2:bond0 |
| -0.158 | capture | started at mac-move-host:bond0 |
| -0.158 | capture | started at switch1:eth5 |
| -0.158 | capture | started at switch2:eth5 |
| -0.104 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.101 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.099 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.974 | quiet window | clean |
| 3.974 | step | Both peer bond members forwarding |
| 8.020 | state | Both peer bond members forwarding pass |
| 8.020 | step | Peer bond member eth5 down |
| 8.048 | cable | switch1:eth5 set down |
| 8.048 | cable | switch1:eth5 down at both ends |
| 8.581 | switch2 log | interface,info ether6 link down |
| 8.625 | switch1 log | interface,info ether6 link down |
| 24.272 | state | Peer bond member eth5 down pass |
| 24.272 | step | Reboot the primary with one peer bond member down |
| 24.360 | reboot | dispatching the reboot to switch1 |
| 24.401 | switch2 log | bridge,warning "bridge" peer rebooted |
| 24.402 | switch2 log | bridge,warning "bridge" peer link down |
| 24.403 | reboot | switch1 command returned: accepted |
| 24.404 | switch1 log | bridge,warning "bridge" peer disconnected |
| 24.405 | switch1 log | bridge,warning "bridge" peer link down |
| 24.539 | host1-to-mac-move-host | 54 pings lost at one ping every 100 ms, traffic stopped for 5.395 to 5.606 s, request absent at destination |
| 24.539 | mac-move-host-to-host1 | 53 pings lost at one ping every 100 ms, traffic stopped for 5.409 to 5.616 s, request absent at destination |
| 24.547 | host1-to-host2 | 148 pings lost at one ping every 100 ms, traffic stopped for 15.168 to 15.376 s, request absent at destination |
| 27.701 | switch2 log | interface,info peer-bond link down |
| 32.650 | switch2 log | interface,info peer-bond link up |
| 37.613 | recovery | full lab state after reboot of switch1: fail |
| 38.763 | switch1 log | interface,info peer-bond link up |
| 39.403 | switch1 log | interface,info host1 link down |
| 39.405 | switch1 log | interface,info host1 link up |
| 39.410 | switch1 log | interface,info host2 link down |
| 39.413 | switch1 log | interface,info host2 link up |
| 39.491 | host1-to-mac-move-host | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 39.515 | mac-move-host-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 43.533 | recovery | full lab state after reboot of switch1: pass |
| 59.757 | state | Reboot the primary with one peer bond member down pass |
| 59.757 | step | Peer bond member eth5 restored |
| 59.777 | cable | switch1:eth5 set up |
| 59.777 | cable | switch1:eth5 up at both ends |
| 59.993 | switch1 log | interface,info ether6 link up (speed 10G, full duplex) |
| 60.651 | switch2 log | interface,info ether6 link up (speed 10G, full duplex) |
| 67.825 | state | Peer bond member eth5 restored pass |
| 67.825 | step | Peer bond recovery |
| 70.825 | steps | last step ended |
| 72.326 | state | check after the steps: pass |
| 72.326 | state | Both peers run RouterOS 7.26rc1. pass |
| 72.326 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 72.326 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 72.326 | state | Both peers use the LACP bond as their peer port. pass |
| 72.326 | state | The surviving peer bond member forwards on both peers. pass |
| 72.326 | streams | measurement ended; captures wait for final replies |
| 72.839 | stopped | captures and streams stopped |
| 72.866 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 72.904 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 72.905 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot end' written on switch1, switch2 |
