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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 352 frames (176 from 52:54:00:7b:74:01, 176 from 52:54:00:97:7e:01), most in 10 s: 64, from 19.4288 s (Peer cable back), most in 1 s: 28 · pass.
- switch2:eth1 · 352 frames (176 from 52:54:00:7b:74:01, 176 from 52:54:00:97:7e:01), most in 10 s: 64, from 19.4288 s (Peer cable back), most in 1 s: 28 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.021 | test | peer-link-loss started in lab small-mlag-mac-move |
| -0.437 | state | lab state before the test, try 1: pass |
| -0.399 | switch1 log | script,info networka peer-link-loss start |
| -0.372 | switch2 log | script,info networka peer-link-loss start |
| -0.372 | switch log | marker 'networka peer-link-loss start' written on switch1, switch2 |
| -0.121 | state | check before the steps: pass |
| -0.121 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.121 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at mac-move-host:bond0 |
| -0.066 | capture | started at switch1:eth1 |
| -0.066 | capture | started at switch2:eth1 |
| -0.012 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.010 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.007 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.004 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.957 | quiet window | clean |
| 3.958 | step | Peer cable down |
| 3.976 | cable | switch1:eth1 set down |
| 3.976 | cable | switch1:eth1 down at both ends |
| 4.417 | switch2 log | interface,info ether2 link down |
| 4.419 | switch2 log | bridge,warning "bridge" peer link down |
| 4.618 | switch1 log | interface,info ether2 link down |
| 4.620 | switch1 log | bridge,warning "bridge" peer link down |
| 19.069 | state | Peer cable down pass |
| 19.069 | step | Peer cable back |
| 19.088 | cable | switch1:eth1 set up |
| 19.088 | cable | switch1:eth1 up at both ends |
| 19.427 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 19.618 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 84.180 | state | Peer cable back pass |
| 84.181 | step | Peer cable recovery |
| 87.181 | steps | last step ended |
| 88.064 | state | check after the steps: pass |
| 88.064 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 88.064 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 88.064 | streams | measurement ended; captures wait for final replies |
| 88.574 | stopped | captures and streams stopped |
| 88.607 | switch1 log | script,info networka peer-link-loss end |
| 88.652 | switch2 log | script,info networka peer-link-loss end |
| 88.661 | switch log | marker 'networka peer-link-loss end' written on switch1, switch2 |
