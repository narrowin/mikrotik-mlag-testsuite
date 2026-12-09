# PASS — peer-bond-member-loss-and-primary-reboot

Cut one member of the two-member LACP peer link, then reboot the MLAG primary before restoring that member. Measure traffic through loss, reboot and return.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Both peer bond members forwarding | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | host1:bond0 → mac-move-host:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | mac-move-host:bond0 → host1:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.207997 s | pass |
| Peer bond member eth5 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the primary with one peer bond member down | host1:bond0 → mac-move-host:bond0 | 5 s | 37 at one ping every 100 ms | 1.76899 to 1.97601 s | pass |
| Reboot the primary with one peer bond member down | mac-move-host:bond0 → host1:bond0 | 5 s | 37 at one ping every 100 ms | 1.76901 to 1.97702 s | pass |
| Reboot the primary with one peer bond member down | host1:bond0 → host2:bond0 | 5 s | 56 at one ping every 100 ms | 2.73699 to 2.94401 s | pass |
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

- Uptime before dispatch was 72 s. The switch reported 19 s at +21.323 s.
- Full lab state was pass at +28.1839 s, against a 120 s limit.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Peer bond member eth5 down | switch1 7.97612 to 24.231 s, switch2 7.97612 to 24.231 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 down | switch1 7.97612 to 24.231 s, switch2 7.97612 to 24.231 s | must\_not heartbeat timeout | pass | not logged |
| Peer bond member eth5 restored | switch1 68.7094 to 76.7739 s, switch2 68.7094 to 76.7739 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 restored | switch1 68.7094 to 76.7739 s, switch2 68.7094 to 76.7739 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.038 | test | peer-bond-member-loss-and-primary-reboot started in lab small-bonded-peer-link |
| -6.431 | state | lab state before the test, try 1: fail |
| -1.198 | state | lab state before the test, try 2: pass |
| -1.167 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -1.144 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -1.143 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot start' written on switch1, switch2 |
| -0.218 | state | check before the steps: pass |
| -0.218 | state | Both peers run RouterOS 7.26beta7. pass |
| -0.218 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.218 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.218 | state | Both peers use the LACP bond as their peer port. pass |
| -0.218 | state | The surviving peer bond member forwards on both peers. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at mac-move-host:bond0 |
| -0.064 | capture | started at switch1:eth5 |
| -0.064 | capture | started at switch2:eth5 |
| -0.010 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.007 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.930 | quiet window | clean |
| 3.930 | step | Both peer bond members forwarding |
| 7.976 | state | Both peer bond members forwarding pass |
| 7.976 | step | Peer bond member eth5 down |
| 8.002 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.003 | cable | switch1:eth5 set down |
| 8.003 | cable | switch1:eth5 down at both ends |
| 8.461 | switch2 log | interface,info ether6 link down |
| 8.564 | switch1 log | interface,info ether6 link down |
| 24.231 | state | Peer bond member eth5 down pass |
| 24.231 | step | Reboot the primary with one peer bond member down |
| 24.303 | reboot | dispatching the reboot to switch1 |
| 24.346 | reboot | switch1 command returned: accepted |
| 24.538 | mac-move-host-to-host1 | 18 pings lost at one ping every 100 ms, traffic stopped for 1.768 to 1.977 s, reply absent at source |
| 24.538 | host1-to-host2 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.913 s, reply absent at source, request absent at destination |
| 24.546 | host1-to-mac-move-host | 18 pings lost at one ping every 100 ms, traffic stopped for 1.769 to 1.976 s, request absent at destination |
| 27.630 | switch2 log | interface,info peer-bond link down |
| 27.633 | switch2 log | bridge,warning "bridge" peer link down |
| 27.762 | mac-move-host-to-host1 | 18 pings lost at one ping every 100 ms, traffic stopped for 1.769 to 1.976 s, request absent at destination |
| 27.762 | host1-to-host2 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.737 to 2.944 s, request absent at destination |
| 27.771 | host1-to-mac-move-host | 18 pings lost at one ping every 100 ms, traffic stopped for 1.703 to 1.908 s, request absent at destination |
| 40.386 | switch1 log | interface,info lo link up |
| 40.386 | switch1 log | interface,info mgmt link up |
| 40.386 | switch1 log | interface,info host1 link up |
| 40.386 | switch1 log | interface,info host2 link up |
| 40.481 | switch1 log | script,error collector logging could not find the active management route |
| 41.820 | switch2 log | interface,info peer-bond link up |
| 46.567 | recovery | full lab state after reboot of switch1: fail |
| 46.827 | switch2 log | bridge,warning "bridge" peer link down |
| 47.972 | switch1 log | interface,info peer-bond link up |
| 47.980 | switch1 log | interface,info host1 link down |
| 47.980 | switch1 log | interface,info host1 link up |
| 47.984 | switch1 log | interface,info host2 link down |
| 47.985 | switch1 log | interface,info host2 link up |
| 48.354 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 48.386 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 48.402 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 52.487 | recovery | full lab state after reboot of switch1: pass |
| 68.709 | state | Reboot the primary with one peer bond member down pass |
| 68.709 | step | Peer bond member eth5 restored |
| 68.728 | cable | switch1:eth5 set up |
| 68.728 | cable | switch1:eth5 up at both ends |
| 69.283 | switch1 log | interface,info ether6 link up (speed 10G, full duplex) |
| 69.511 | switch2 log | interface,info ether6 link up (speed 10G, full duplex) |
| 76.774 | state | Peer bond member eth5 restored pass |
| 76.774 | step | Peer bond recovery |
| 79.774 | steps | last step ended |
| 81.282 | state | check after the steps: pass |
| 81.282 | state | Both peers run RouterOS 7.26beta7. pass |
| 81.282 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 81.282 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 81.282 | state | Both peers use the LACP bond as their peer port. pass |
| 81.282 | state | The surviving peer bond member forwards on both peers. pass |
| 81.282 | streams | measurement ended; captures wait for final replies |
| 81.796 | stopped | captures and streams stopped |
| 81.830 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 81.880 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 81.882 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot end' written on switch1, switch2 |
