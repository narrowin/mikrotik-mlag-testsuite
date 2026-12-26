# PASS — peer-link-loss

Withdraw the peer link at both switches, watch the LACP peers separate and rejoin, and measure every stream.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Peer cable down | host1:bond0 → mac-move-host:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable down | host2:bond0 → mac-move-host:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable down | mac-move-host:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable down | mac-move-host:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable down | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable down | host1:via-switch2 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208015 s | pass |
| Peer cable back | host1:bond0 → mac-move-host:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable back | host2:bond0 → mac-move-host:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable back | mac-move-host:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable back | mac-move-host:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable back | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable back | host1:via-switch2 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.104015 to 0.312013 s | pass |
| Peer cable recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable recovery | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable recovery | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Peer cable down state** · pass
- Both peer ports have lost carrier and MLAG is disconnected. · pass

**Peer cable back state** · pass
- Both peer ports have carrier again and the peers are connected. · pass

**quiet window** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 354 frames (177 from 52:54:00:eb:01:01, 177 from 52:54:00:f0:f5:01), most in 10 s: 66, from 19.4679 s (Peer cable back), most in 1 s: 28 · pass.
- switch2:eth1 · 354 frames (177 from 52:54:00:eb:01:01, 177 from 52:54:00:f0:f5:01), most in 10 s: 66, from 19.4679 s (Peer cable back), most in 1 s: 28 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.981 | test | peer-link-loss started in lab small-mlag-mac-move |
| -0.451 | state | lab state before the test, try 1: pass |
| -0.422 | switch1 log | script,info networka peer-link-loss start |
| -0.377 | switch2 log | script,info networka peer-link-loss start |
| -0.375 | switch log | marker 'networka peer-link-loss start' written on switch1, switch2 |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.125 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.069 | capture | started at host1:bond0 |
| -0.069 | capture | started at host1:via-switch2 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at mac-move-host:bond0 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch2:eth1 |
| -0.015 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.012 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.010 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.007 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.082 | quiet window | clean |
| 4.082 | step | Peer cable down |
| 4.101 | cable | switch1:eth1 set down |
| 4.101 | cable | switch1:eth1 down at both ends |
| 4.462 | switch1 log | interface,info ether2 link down |
| 4.464 | switch1 log | bridge,warning "bridge" peer link down |
| 4.602 | switch2 log | interface,info ether2 link down |
| 4.605 | switch2 log | bridge,warning "bridge" peer link down |
| 4.682 | host1-via-switch2-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 19.208 | state | Peer cable down pass |
| 19.208 | step | Peer cable back |
| 19.226 | cable | switch1:eth1 set up |
| 19.226 | cable | switch1:eth1 up at both ends |
| 19.466 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 19.616 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 19.866 | host1-via-switch2-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 84.318 | state | Peer cable back pass |
| 84.318 | step | Peer cable recovery |
| 87.318 | steps | last step ended |
| 88.200 | state | check after the steps: pass |
| 88.200 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 88.200 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 88.200 | streams | measurement ended; captures wait for final replies |
| 88.709 | stopped | captures and streams stopped |
| 88.738 | switch1 log | script,info networka peer-link-loss end |
| 88.770 | switch2 log | script,info networka peer-link-loss end |
| 88.775 | switch log | marker 'networka peer-link-loss end' written on switch1, switch2 |
