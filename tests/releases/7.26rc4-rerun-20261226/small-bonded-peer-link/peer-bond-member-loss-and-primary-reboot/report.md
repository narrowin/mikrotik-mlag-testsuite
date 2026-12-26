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
| Reboot the primary with one peer bond member down | host1:bond0 → mac-move-host:bond0 | 5 s | 54 at one ping every 100 ms | 5.39435 to 5.59952 s | fail |
| Reboot the primary with one peer bond member down | mac-move-host:bond0 → host1:bond0 | 5 s | 53 at one ping every 100 ms | 5.40799 to 5.616 s | fail |
| Reboot the primary with one peer bond member down | host1:bond0 → host2:bond0 | 5 s | 55 at one ping every 100 ms | 5.49452 to 5.70404 s | fail |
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

- Uptime before dispatch was 71 s. The switch reported 6 s at +9.38906 s.
- Full lab state was pass at +22.51 s, against a 120 s limit.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 213 frames (105 from 52:54:00:15:97:01, 108 from 52:54:00:1e:73:01), most in 10 s: 70, from 40.7789 s (Reboot the primary with one peer bond member down), most in 1 s: 31 · pass.
- switch2:eth1 · 213 frames (105 from 52:54:00:15:97:01, 108 from 52:54:00:1e:73:01), most in 10 s: 70, from 40.7789 s (Reboot the primary with one peer bond member down), most in 1 s: 31 · pass.
- switch1:eth5 · 82 frames (41 from 52:54:00:15:97:01, 41 from 52:54:00:1e:73:01), most in 10 s: 46, from 65.7779 s (Peer bond member eth5 restored), most in 1 s: 8 · pass.
- switch2:eth5 · 82 frames (41 from 52:54:00:15:97:01, 41 from 52:54:00:1e:73:01), most in 10 s: 46, from 65.7779 s (Peer bond member eth5 restored), most in 1 s: 8 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Peer bond member eth5 down | switch1 7.96098 to 24.1206 s, switch2 7.96098 to 24.1206 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 down | switch1 7.96098 to 24.1206 s, switch2 7.96098 to 24.1206 s | must\_not heartbeat timeout | pass | not logged |
| Peer bond member eth5 restored | switch1 62.8457 to 70.908 s, switch2 62.8457 to 70.908 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 restored | switch1 62.8457 to 70.908 s, switch2 62.8457 to 70.908 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.157 | test | peer-bond-member-loss-and-primary-reboot started in lab small-bonded-peer-link |
| -0.551 | state | lab state before the test, try 1: pass |
| -0.515 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -0.476 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -0.475 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot start' written on switch1, switch2 |
| -0.214 | state | check before the steps: pass |
| -0.214 | state | Both peers run RouterOS 7.26rc4. pass |
| -0.214 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.214 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.214 | state | Both peers use the LACP bond as their peer port. pass |
| -0.214 | state | The surviving peer bond member forwards on both peers. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at mac-move-host:bond0 |
| -0.059 | capture | started at switch1:eth1 |
| -0.059 | capture | started at switch1:eth5 |
| -0.059 | capture | started at switch2:eth1 |
| -0.059 | capture | started at switch2:eth5 |
| -0.006 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.004 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.914 | quiet window | clean |
| 3.914 | step | Both peer bond members forwarding |
| 7.961 | state | Both peer bond members forwarding pass |
| 7.961 | step | Peer bond member eth5 down |
| 7.985 | cable | switch1:eth5 set down |
| 7.985 | cable | switch1:eth5 down at both ends |
| 8.121 | switch2 log | interface,info ether6 link down |
| 8.880 | switch1 log | interface,info ether6 link down |
| 24.121 | state | Peer bond member eth5 down pass |
| 24.121 | step | Reboot the primary with one peer bond member down |
| 24.200 | reboot | dispatching the reboot to switch1 |
| 24.234 | switch2 log | bridge,warning "bridge" peer rebooted |
| 24.234 | switch2 log | bridge,warning "bridge" peer link down |
| 24.235 | switch1 log | bridge,warning "bridge" peer disconnected |
| 24.236 | switch1 log | bridge,warning "bridge" peer link down |
| 24.243 | reboot | switch1 command returned: accepted |
| 24.441 | mac-move-host-to-host1 | 53 pings lost at one ping every 100 ms, traffic stopped for 5.408 to 5.616 s, request absent at destination |
| 24.442 | host1-to-host2 | 55 pings lost at one ping every 100 ms, traffic stopped for 5.495 to 5.704 s, request absent at destination |
| 24.442 | host1-to-mac-move-host | 54 pings lost at one ping every 100 ms, traffic stopped for 5.394 to 5.6 s, request absent at destination |
| 27.461 | switch2 log | interface,info peer-bond link down |
| 34.637 | recovery | full lab state after reboot of switch1: fail |
| 34.721 | switch2 log | interface,info peer-bond link up |
| 40.690 | recovery | full lab state after reboot of switch1: fail |
| 40.776 | switch1 log | interface,info peer-bond link up |
| 40.784 | switch1 log | interface,info host1 link down |
| 40.786 | switch1 log | interface,info host1 link up |
| 40.794 | switch1 log | interface,info host2 link down |
| 40.795 | switch1 log | interface,info host2 link up |
| 46.710 | recovery | full lab state after reboot of switch1: pass |
| 62.846 | state | Reboot the primary with one peer bond member down pass |
| 62.846 | step | Peer bond member eth5 restored |
| 62.861 | cable | switch1:eth5 set up |
| 62.861 | cable | switch1:eth5 up at both ends |
| 62.976 | switch1 log | interface,info ether6 link up (speed 10G, full duplex) |
| 63.151 | switch2 log | interface,info ether6 link up (speed 10G, full duplex) |
| 70.908 | state | Peer bond member eth5 restored pass |
| 70.908 | step | Peer bond recovery |
| 73.908 | steps | last step ended |
| 74.793 | state | check after the steps: pass |
| 74.793 | state | Both peers run RouterOS 7.26rc4. pass |
| 74.793 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 74.793 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 74.793 | state | Both peers use the LACP bond as their peer port. pass |
| 74.793 | state | The surviving peer bond member forwards on both peers. pass |
| 74.793 | streams | measurement ended; captures wait for final replies |
| 75.306 | stopped | captures and streams stopped |
| 75.347 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 75.389 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 75.392 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot end' written on switch1, switch2 |
