# FAIL — peer-bond-member-loss-and-primary-reboot

Cut one member of the two-member LACP peer link, then reboot the MLAG primary before restoring that member. Measure traffic through loss, reboot and return.

- Step Reboot the primary with one peer bond member down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Both peer bond members forwarding | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | host1:bond0 → mac-move-host:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | mac-move-host:bond0 → host1:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 down | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the primary with one peer bond member down | host1:bond0 → mac-move-host:bond0 | 5 s | 57 at one ping every 100 ms | 5.49501 to 5.704 s | fail |
| Reboot the primary with one peer bond member down | mac-move-host:bond0 → host1:bond0 | 5 s | 51 at one ping every 100 ms | 4.99299 to 6.26533 s | error |
| Reboot the primary with one peer bond member down | host1:bond0 → host2:bond0 | 5 s | 55 at one ping every 100 ms | 5.28932 to 5.49604 s | fail |
| Reboot the primary with one peer bond member down | host1:via-switch2 → host2:bond0 | 0 s | 53 at one ping every 100 ms | 5.28928 to 5.49604 s | fail |
| Reboot the primary with one peer bond member down | host2:bond0 → mac-move-host:bond0 | 5 s | 55 at one ping every 100 ms | 5.29036 to 5.4961 s | fail |
| Peer bond member eth5 restored | host1:bond0 → mac-move-host:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 restored | mac-move-host:bond0 → host1:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 restored | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 restored | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond member eth5 restored | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot the primary with one peer bond member down · pass

- Uptime before dispatch was 71 s. The switch reported 5 s at +7.31017 s.
- Full lab state was pass at +20.4686 s, against a 120 s limit.

## Path check · Both peer bond members forwarding

**pass**
- host1-to-mac-move-host requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-mac-move-host requests at switch1:eth5 · 39 of 39 delivered pings.
- host1-to-mac-move-host requests at mac-move-host:eth2 · 39 of 39 delivered pings.
- host1-to-mac-move-host replies at mac-move-host:eth2 · 39 of 39 delivered pings.
- host1-to-mac-move-host replies at host1:eth2 · 39 of 39 delivered pings.
- mac-move-host-to-host1 requests at mac-move-host:eth2 · 39 of 39 delivered pings.
- mac-move-host-to-host1 requests at host1:eth2 · 39 of 39 delivered pings.
- mac-move-host-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- mac-move-host-to-host1 replies at switch1:eth5 · 39 of 39 delivered pings.
- mac-move-host-to-host1 replies at mac-move-host:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.
- host2-to-mac-move-host requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-mac-move-host requests at switch1:eth1 · 39 of 39 delivered pings.
- host2-to-mac-move-host requests at mac-move-host:eth2 · 39 of 39 delivered pings.
- host2-to-mac-move-host replies at mac-move-host:eth2 · 39 of 39 delivered pings.
- host2-to-mac-move-host replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 222 frames (112 from 52:54:00:a0:50:01, 110 from 52:54:00:c8:f6:01), most in 10 s: 67, from 38.7223 s (Reboot the primary with one peer bond member down), most in 1 s: 31 · pass.
- switch2:eth1 · 222 frames (112 from 52:54:00:a0:50:01, 110 from 52:54:00:c8:f6:01), most in 10 s: 67, from 38.7223 s (Reboot the primary with one peer bond member down), most in 1 s: 31 · pass.
- switch1:eth5 · 78 frames (39 from 52:54:00:a0:50:01, 39 from 52:54:00:c8:f6:01), most in 10 s: 42, from 64.4314 s (Peer bond member eth5 restored), most in 1 s: 8 · pass.
- switch2:eth5 · 79 frames (39 from 52:54:00:a0:50:01, 40 from 52:54:00:c8:f6:01), most in 10 s: 42, from 64.4313 s (Peer bond member eth5 restored), most in 1 s: 8 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Peer bond member eth5 down | switch1 8.11716 to 24.296 s, switch2 8.11716 to 24.296 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 down | switch1 8.11716 to 24.296 s, switch2 8.11716 to 24.296 s | must\_not heartbeat timeout | pass | not logged |
| Peer bond member eth5 restored | switch1 60.9981 to 69.0628 s, switch2 60.9981 to 69.0628 s | must\_not peer link down | pass | not logged |
| Peer bond member eth5 restored | switch1 60.9981 to 69.0628 s, switch2 60.9981 to 69.0628 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.232 | test | peer-bond-member-loss-and-primary-reboot started in lab small-bonded-peer-link |
| -0.613 | state | lab state before the test, try 1: pass |
| -0.576 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -0.534 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot start |
| -0.527 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot start' written on switch1, switch2 |
| -0.276 | state | check before the steps: pass |
| -0.276 | state | Both peers run RouterOS 7.26rc4. pass |
| -0.276 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.276 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.276 | state | Both peers use the LACP bond as their peer port. pass |
| -0.276 | state | The surviving peer bond member forwards on both peers. pass |
| -0.069 | capture | started at host1:bond0 |
| -0.069 | capture | started at host1:eth1 |
| -0.069 | capture | started at host1:eth2 |
| -0.068 | capture | started at host1:via-switch2 |
| -0.068 | capture | started at host2:bond0 |
| -0.068 | capture | started at host2:eth1 |
| -0.068 | capture | started at host2:eth2 |
| -0.068 | capture | started at mac-move-host:bond0 |
| -0.068 | capture | started at mac-move-host:eth2 |
| -0.068 | capture | started at switch1:eth1 |
| -0.068 | capture | started at switch1:eth5 |
| -0.068 | capture | started at switch2:eth1 |
| -0.068 | capture | started at switch2:eth5 |
| -0.014 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.011 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.071 | quiet window | clean |
| 4.071 | step | Both peer bond members forwarding |
| 8.117 | state | Both peer bond members forwarding pass |
| 8.117 | step | Peer bond member eth5 down |
| 8.146 | cable | switch1:eth5 set down |
| 8.146 | cable | switch1:eth5 down at both ends |
| 8.286 | switch2 log | interface,info ether6 link down |
| 9.051 | switch1 log | interface,info ether6 link down |
| 24.296 | state | Peer bond member eth5 down pass |
| 24.296 | step | Reboot the primary with one peer bond member down |
| 24.394 | reboot | dispatching the reboot to switch1 |
| 24.427 | switch2 log | bridge,warning "bridge" peer rebooted |
| 24.428 | switch2 log | bridge,warning "bridge" peer link down |
| 24.429 | switch1 log | bridge,warning "bridge" peer disconnected |
| 24.430 | switch1 log | bridge,warning "bridge" peer link down |
| 24.437 | reboot | switch1 command returned: accepted |
| 24.546 | mac-move-host-to-host1 | 49 pings lost at one ping every 100 ms, traffic stopped for 4.993 to 6.265 s, request absent at destination; lost requests seen at host1:eth1 0 of 49, host1:eth2 0 of 49, host2:eth1 0 of 49, host2:eth2 0 of 49, mac-move-host:eth2 49 of 49, switch1:eth1 31 of 49, switch1:eth5 0 of 49 |
| 24.642 | host2-to-mac-move-host | 53 pings lost at one ping every 100 ms, traffic stopped for 5.29 to 5.496 s, request absent at destination; lost requests seen at host1:eth1 0 of 53, host1:eth2 0 of 53, host2:eth1 21 of 53, host2:eth2 1 of 53, mac-move-host:eth2 0 of 53, switch1:eth1 0 of 53, switch1:eth5 0 of 53 |
| 24.643 | host1-to-mac-move-host | 55 pings lost at one ping every 100 ms, traffic stopped for 5.495 to 5.704 s, late reply, request absent at destination; lost requests seen at host1:eth1 21 of 55, host1:eth2 3 of 55, host2:eth1 0 of 55, host2:eth2 0 of 55, mac-move-host:eth2 2 of 55, switch1:eth1 0 of 55, switch1:eth5 0 of 55; lost replies seen at host1:eth1 0 of 55, host1:eth2 2 of 55, host2:eth1 0 of 55, host2:eth2 0 of 55, mac-move-host:eth2 2 of 55, switch1:eth1 0 of 55, switch1:eth5 0 of 55 |
| 24.643 | host1-to-host2 | 53 pings lost at one ping every 100 ms, traffic stopped for 5.289 to 5.496 s, request absent at destination; lost requests seen at host1:eth1 21 of 53, host1:eth2 1 of 53, host2:eth1 0 of 53, host2:eth2 0 of 53, mac-move-host:eth2 0 of 53, switch1:eth1 0 of 53, switch1:eth5 0 of 53 |
| 24.643 | host1-via-switch2-to-host2 | 53 pings lost at one ping every 100 ms, traffic stopped for 5.289 to 5.496 s, request absent at destination; lost requests seen at host1:eth1 21 of 53, host1:eth2 1 of 53, host2:eth1 0 of 53, host2:eth2 0 of 53, mac-move-host:eth2 0 of 53, switch1:eth1 0 of 53, switch1:eth5 0 of 53 |
| 27.676 | switch2 log | interface,info peer-bond link down |
| 32.626 | switch2 log | interface,info peer-bond link up |
| 32.763 | recovery | full lab state after reboot of switch1: fail |
| 38.719 | switch1 log | interface,info peer-bond link up |
| 38.823 | recovery | full lab state after reboot of switch1: fail |
| 39.439 | switch1 log | interface,info host1 link down |
| 39.441 | switch1 log | interface,info host1 link up |
| 39.445 | switch1 log | interface,info host2 link down |
| 39.447 | switch1 log | interface,info host2 link up |
| 39.834 | host1-to-mac-move-host | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 2 of 2, host1:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, mac-move-host:eth2 0 of 2, switch1:eth1 0 of 2, switch1:eth5 0 of 2 |
| 39.834 | host2-to-mac-move-host | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, mac-move-host:eth2 0 of 2, switch1:eth1 0 of 2, switch1:eth5 0 of 2 |
| 39.835 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 2 of 2, host1:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, mac-move-host:eth2 0 of 2, switch1:eth1 0 of 2, switch1:eth5 0 of 2 |
| 39.835 | mac-move-host-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, mac-move-host:eth2 2 of 2, switch1:eth1 0 of 2, switch1:eth5 0 of 2; lost replies seen at host1:eth1 2 of 2, host1:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, mac-move-host:eth2 0 of 2, switch1:eth1 0 of 2, switch1:eth5 0 of 2 |
| 44.862 | recovery | full lab state after reboot of switch1: pass |
| 60.998 | state | Reboot the primary with one peer bond member down pass |
| 60.998 | step | Peer bond member eth5 restored |
| 61.016 | cable | switch1:eth5 set up |
| 61.017 | cable | switch1:eth5 up at both ends |
| 61.317 | switch2 log | interface,info ether6 link up (speed 10G, full duplex) |
| 61.931 | switch1 log | interface,info ether6 link up (speed 10G, full duplex) |
| 69.063 | state | Peer bond member eth5 restored pass |
| 69.063 | step | Peer bond recovery |
| 72.063 | steps | last step ended |
| 72.929 | state | check after the steps: pass |
| 72.929 | state | Both peers run RouterOS 7.26rc4. pass |
| 72.929 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 72.929 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 72.929 | state | Both peers use the LACP bond as their peer port. pass |
| 72.929 | state | The surviving peer bond member forwards on both peers. pass |
| 72.929 | streams | measurement ended; captures wait for final replies |
| 73.443 | stopped | captures and streams stopped |
| 73.469 | switch1 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 73.517 | switch2 log | script,info networka peer-bond-member-loss-and-primary-reboot end |
| 73.519 | switch log | marker 'networka peer-bond-member-loss-and-primary-reboot end' written on switch1, switch2 |
