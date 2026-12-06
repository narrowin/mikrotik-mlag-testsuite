# PASS — peer-bond-member-loss-and-primary-reboot

Cut one member of the two-member LACP peer link, then reboot the MLAG primary before restoring that member. Measure traffic through loss, reboot and return.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Both peer bond members forwarding | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | host1:bond0 → mac-move-host:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | mac-move-host:bond0 → host1:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the primary with one peer bond member down | host1:bond0 → mac-move-host:bond0 | 5 s | 53 at one ping every 100 ms | 2.75185 to 2.96016 s | pass |
| Reboot the primary with one peer bond member down | mac-move-host:bond0 → host1:bond0 | 5 s | 51 at one ping every 100 ms | 2.7169 to 2.92173 s | pass |
| Reboot the primary with one peer bond member down | host1:bond0 → host2:bond0 | 5 s | 55 at one ping every 100 ms | 2.85451 to 3.06769 s | pass |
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

- Uptime before dispatch was 86 s. The switch reported 16 s at +22.836 s.
- Full lab state was pass at +30.0397 s, against a 120 s limit.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Peer bond member eth5 down | switch1 7.89016 to 24.2707 s, switch2 7.89016 to 24.2707 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 down | switch1 7.89016 to 24.2707 s, switch2 7.89016 to 24.2707 s | must\_not heartbeat timeout | pass | not logged |
| Peer bond member eth5 restored | switch1 70.7552 to 78.8545 s, switch2 70.7552 to 78.8545 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 restored | switch1 70.7552 to 78.8545 s, switch2 70.7552 to 78.8545 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.272 | test | peer-bond-member-loss-and-primary-reboot started in lab small-bonded-peer-link |
| -1.955 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -1.651 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -1.638 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot start' written on switch1, switch2 |
| -0.123 | state | check before the steps: pass |
| -0.123 | state | Both peers run RouterOS 7.26beta7. pass |
| -0.123 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.123 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.123 | state | Both peers use the LACP bond as their peer port. pass |
| -0.123 | state | The surviving peer bond member forwards on both peers. pass |
| -0.117 | capture | started at host1:bond0 |
| -0.063 | capture | started at host2:bond0 |
| -0.062 | capture | started at mac-move-host:bond0 |
| -0.062 | capture | started at switch1:eth5 |
| -0.062 | capture | started at switch2:eth5 |
| -0.007 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.004 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.803 | quiet window | clean |
| 3.803 | step | Both peer bond members forwarding |
| 7.890 | state | Both peer bond members forwarding pass |
| 7.890 | step | Peer bond member eth5 down |
| 7.909 | cable | switch1:eth5 set down |
| 7.909 | cable | switch1:eth5 down at both ends |
| 8.104 | switch1 log | interface,info ether6 link down |
| 8.422 | switch2 log | interface,info ether6 link down |
| 24.271 | state | Peer bond member eth5 down pass |
| 24.271 | step | Reboot the primary with one peer bond member down |
| 24.397 | reboot | dispatching the reboot to switch1 |
| 24.442 | reboot | switch1 command returned: accepted |
| 24.744 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination |
| 24.787 | mac-move-host-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.407 to 2.624 s, reply absent at source |
| 24.795 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.505 to 2.722 s, reply absent at source, request absent at destination |
| 27.463 | switch2 log | interface,info peer-bond link down |
| 27.493 | switch2 log | bridge,warning "bridge" peer link down |
| 27.615 | mac-move-host-to-host1 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.717 to 2.922 s, request absent at destination |
| 27.619 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.855 to 3.068 s, request absent at destination |
| 27.656 | host1-to-mac-move-host | 28 pings lost at one ping every 100 ms, traffic stopped for 2.752 to 2.96 s, request absent at destination |
| 42.423 | switch2 log | interface,info peer-bond link up |
| 47.481 | switch2 log | bridge,warning "bridge" peer link down |
| 48.361 | recovery | full lab state after reboot of switch1: fail |
| 48.512 | switch1 log | interface,info peer-bond link up |
| 48.644 | switch1 log | interface,info host1 link down |
| 48.653 | switch1 log | interface,info host1 link up |
| 48.722 | switch1 log | interface,info host2 link down |
| 48.738 | switch1 log | interface,info host2 link up |
| 48.981 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 54.437 | recovery | full lab state after reboot of switch1: pass |
| 70.755 | state | Reboot the primary with one peer bond member down pass |
| 70.755 | step | Peer bond member eth5 restored |
| 70.774 | cable | switch1:eth5 set up |
| 70.774 | cable | switch1:eth5 up at both ends |
| 70.785 | switch1 log | interface,info ether6 link up (speed 10G, full duplex) |
| 71.592 | switch2 log | interface,info ether6 link up (speed 10G, full duplex) |
| 78.854 | state | Peer bond member eth5 restored pass |
| 78.855 | step | Peer bond recovery |
| 81.856 | steps | last step ended |
| 83.548 | state | check after the steps: pass |
| 83.548 | state | Both peers run RouterOS 7.26beta7. pass |
| 83.548 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 83.548 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 83.548 | state | Both peers use the LACP bond as their peer port. pass |
| 83.548 | state | The surviving peer bond member forwards on both peers. pass |
| 83.548 | streams | measurement ended; captures wait for final replies |
| 84.059 | stopped | captures and streams stopped |
| 84.091 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 84.127 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 84.131 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot end' written on switch1, switch2 |
