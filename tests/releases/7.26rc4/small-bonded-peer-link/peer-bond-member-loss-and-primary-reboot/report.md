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
| Reboot the primary with one peer bond member down | host1:bond0 → mac-move-host:bond0 | 5 s | 148 at one ping every 100 ms | 15.072 to 15.281 s | fail |
| Reboot the primary with one peer bond member down | mac-move-host:bond0 → host1:bond0 | 5 s | 116 at one ping every 100 ms | 11.96 to 15.2547 s | fail |
| Reboot the primary with one peer bond member down | host1:bond0 → host2:bond0 | 5 s | 142 at one ping every 100 ms | 14.448 to 14.656 s | fail |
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

- Uptime before dispatch was 72 s. The switch reported 5 s at +7.34902 s.
- Full lab state was pass at +20.4758 s, against a 120 s limit.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Peer bond member eth5 down | switch1 8.01036 to 24.1754 s, switch2 8.01036 to 24.1754 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 down | switch1 8.01036 to 24.1754 s, switch2 8.01036 to 24.1754 s | must\_not heartbeat timeout | pass | not logged |
| Peer bond member eth5 restored | switch1 60.8678 to 68.9335 s, switch2 60.8678 to 68.9335 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 restored | switch1 60.8678 to 68.9335 s, switch2 60.8678 to 68.9335 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.135 | test | peer-bond-member-loss-and-primary-reboot started in lab small-bonded-peer-link |
| -0.481 | state | lab state before the test, try 1: pass |
| -0.458 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -0.430 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -0.428 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot start' written on switch1, switch2 |
| -0.166 | state | check before the steps: pass |
| -0.166 | state | Both peers run RouterOS 7.26rc4. pass |
| -0.166 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.166 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.166 | state | Both peers use the LACP bond as their peer port. pass |
| -0.166 | state | The surviving peer bond member forwards on both peers. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at mac-move-host:bond0 |
| -0.062 | capture | started at switch1:eth5 |
| -0.062 | capture | started at switch2:eth5 |
| -0.008 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.004 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.963 | quiet window | clean |
| 3.963 | step | Both peer bond members forwarding |
| 8.010 | state | Both peer bond members forwarding pass |
| 8.010 | step | Peer bond member eth5 down |
| 8.038 | cable | switch1:eth5 set down |
| 8.038 | cable | switch1:eth5 down at both ends |
| 8.258 | switch2 log | interface,info ether6 link down |
| 8.362 | switch1 log | interface,info ether6 link down |
| 24.175 | state | Peer bond member eth5 down pass |
| 24.175 | step | Reboot the primary with one peer bond member down |
| 24.255 | reboot | dispatching the reboot to switch1 |
| 24.294 | switch2 log | bridge,warning "bridge" peer rebooted |
| 24.295 | switch2 log | bridge,warning "bridge" peer link down |
| 24.297 | switch1 log | bridge,warning "bridge" peer disconnected |
| 24.298 | switch1 log | bridge,warning "bridge" peer link down |
| 24.299 | reboot | switch1 command returned: accepted |
| 24.429 | host1-to-mac-move-host | 148 pings lost at one ping every 100 ms, traffic stopped for 15.072 to 15.281 s, reply absent at destination, request absent at destination |
| 24.437 | mac-move-host-to-host1 | 116 pings lost at one ping every 100 ms, traffic stopped for 11.96 to 15.255 s, request absent at destination |
| 24.437 | host1-to-host2 | 142 pings lost at one ping every 100 ms, traffic stopped for 14.448 to 14.656 s, request absent at destination |
| 27.078 | switch2 log | interface,info peer-bond link down |
| 32.649 | recovery | full lab state after reboot of switch1: fail |
| 32.908 | switch2 log | interface,info peer-bond link up |
| 38.696 | recovery | full lab state after reboot of switch1: fail |
| 38.962 | switch1 log | interface,info peer-bond link up |
| 39.308 | switch1 log | interface,info host1 link down |
| 39.310 | switch1 log | interface,info host1 link up |
| 39.315 | switch1 log | interface,info host2 link down |
| 39.318 | switch1 log | interface,info host2 link up |
| 44.731 | recovery | full lab state after reboot of switch1: pass |
| 60.868 | state | Reboot the primary with one peer bond member down pass |
| 60.868 | step | Peer bond member eth5 restored |
| 60.886 | cable | switch1:eth5 set up |
| 60.886 | cable | switch1:eth5 up at both ends |
| 61.192 | switch1 log | interface,info ether6 link up (speed 10G, full duplex) |
| 61.269 | switch2 log | interface,info ether6 link up (speed 10G, full duplex) |
| 68.933 | state | Peer bond member eth5 restored pass |
| 68.934 | step | Peer bond recovery |
| 71.934 | steps | last step ended |
| 72.820 | state | check after the steps: pass |
| 72.820 | state | Both peers run RouterOS 7.26rc4. pass |
| 72.820 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 72.820 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 72.820 | state | Both peers use the LACP bond as their peer port. pass |
| 72.820 | state | The surviving peer bond member forwards on both peers. pass |
| 72.820 | streams | measurement ended; captures wait for final replies |
| 73.328 | stopped | captures and streams stopped |
| 73.355 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 73.389 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 73.399 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot end' written on switch1, switch2 |
