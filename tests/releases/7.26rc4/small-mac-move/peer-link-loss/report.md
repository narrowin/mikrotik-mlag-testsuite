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
| Peer cable back | host1:bond0 → mac-move-host:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable back | host2:bond0 → mac-move-host:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable back | mac-move-host:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable back | mac-move-host:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable back | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable recovery | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable recovery | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer cable recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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

**after the steps** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.972 | test | peer-link-loss started in lab small-mlag-mac-move |
| -0.456 | state | lab state before the test, try 1: pass |
| -0.418 | switch1 log | script,info networka peer-link-loss start |
| -0.377 | switch2 log | script,info networka peer-link-loss start |
| -0.370 | switch log | marker 'networka peer-link-loss start' written on switch1, switch2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.119 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at mac-move-host:bond0 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.010 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.006 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.953 | quiet window | clean |
| 3.953 | step | Peer cable down |
| 3.970 | cable | switch1:eth1 set down |
| 3.970 | cable | switch1:eth1 down at both ends |
| 4.922 | switch2 log | interface,info ether2 link down |
| 4.923 | switch1 log | interface,info ether2 link down |
| 4.924 | switch2 log | bridge,warning "bridge" peer link down |
| 4.925 | switch1 log | bridge,warning "bridge" peer link down |
| 19.063 | state | Peer cable down pass |
| 19.063 | step | Peer cable back |
| 19.078 | cable | switch1:eth1 set up |
| 19.078 | cable | switch1:eth1 up at both ends |
| 19.940 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 19.949 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 84.172 | state | Peer cable back pass |
| 84.172 | step | Peer cable recovery |
| 87.172 | steps | last step ended |
| 88.056 | state | check after the steps: pass |
| 88.056 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 88.056 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 88.056 | streams | measurement ended; captures wait for final replies |
| 88.572 | stopped | captures and streams stopped |
| 88.595 | switch1 log | script,info networka peer-link-loss end |
| 88.624 | switch2 log | script,info networka peer-link-loss end |
| 88.629 | switch log | marker 'networka peer-link-loss end' written on switch1, switch2 |
