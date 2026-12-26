# FAIL — peer-member-one-way-loss

Drop every frame that switch1 sends on peer bond member ether6 while carrier stays up, as a failing SFP does, for 120 s. Measure how long ether6 stays in the bond, whether MLAG stays connected and the traffic outage.

- Log rule must\_not 'peer link down' on every is fail: switch1, switch2 logged it.
- Log rule must\_not 'heartbeat timeout' on every is fail: switch2 logged it.
- Step ether6 loses every frame, 0 to 10 s is fail.
- Step ether6 loses every frame, 10 to 20 s is fail.
- Step ether6 loses every frame, 20 to 30 s is fail.
- Step ether6 loses every frame, 30 to 40 s is fail.
- Step ether6 loses every frame, 40 to 50 s is fail.
- Step ether6 loses every frame, 50 to 60 s is fail.
- Step ether6 loses every frame, 60 to 70 s is fail.
- Step ether6 loses every frame, 70 to 80 s is fail.
- Step ether6 loses every frame, 80 to 90 s is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Both peer bond members forwarding | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → mac-move-host:bond0 | 4 s | 798 at one ping every 100 ms | 82.888 to 83.096 s | fail |
| ether6 loses every frame, 0 to 10 s | mac-move-host:bond0 → host1:bond0 | 4 s | 449 at one ping every 100 ms | 82.879 to 83.088 s | fail |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 0 to 10 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 0 to 10 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → mac-move-host:bond0 | 4 s | 798 at one ping every 100 ms | 82.888 to 83.096 s | fail |
| ether6 loses every frame, 10 to 20 s | mac-move-host:bond0 → host1:bond0 | 4 s | 449 at one ping every 100 ms | 82.879 to 83.088 s | fail |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 10 to 20 s | host1:via-switch2 → host2:bond0 | 0 s | 2 at one ping every 100 ms | 0.105004 to 0.312007 s | fail |
| ether6 loses every frame, 10 to 20 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → mac-move-host:bond0 | 4 s | 798 at one ping every 100 ms | 82.888 to 83.096 s | fail |
| ether6 loses every frame, 20 to 30 s | mac-move-host:bond0 → host1:bond0 | 4 s | 449 at one ping every 100 ms | 82.879 to 83.088 s | fail |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → mac-move-host:bond0 | 4 s | 798 at one ping every 100 ms | 82.888 to 83.096 s | fail |
| ether6 loses every frame, 30 to 40 s | mac-move-host:bond0 → host1:bond0 | 4 s | 449 at one ping every 100 ms | 82.879 to 83.088 s | fail |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → mac-move-host:bond0 | 4 s | 798 at one ping every 100 ms | 82.888 to 83.096 s | fail |
| ether6 loses every frame, 40 to 50 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 449 pings recorded lost, 54 sent in this step (configured interval 100 ms) | 82.879 to 83.088 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host2:bond0 → mac-move-host:bond0 | 0 s | 1 at one ping every 100 ms | 0 to 0.208015 s | fail |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → mac-move-host:bond0 | 4 s | 798 at one ping every 100 ms | 82.888 to 83.096 s | fail |
| ether6 loses every frame, 50 to 60 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 449 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 82.879 to 83.088 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → mac-move-host:bond0 | 4 s | 798 at one ping every 100 ms | 82.888 to 83.096 s | fail |
| ether6 loses every frame, 60 to 70 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 449 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 82.879 to 83.088 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → mac-move-host:bond0 | 4 s | 798 at one ping every 100 ms | 82.888 to 83.096 s | fail |
| ether6 loses every frame, 70 to 80 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 449 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 82.879 to 83.088 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → mac-move-host:bond0 | 4 s | 798 at one ping every 100 ms | 82.888 to 83.096 s | fail |
| ether6 loses every frame, 80 to 90 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 449 pings recorded lost, 78 sent in this step (configured interval 100 ms) | 82.879 to 83.088 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host1:via-switch2 → host2:bond0 | 0 s | 1 at one ping every 100 ms | 0 to 0.207986 s | fail |
| ether6 loses every frame, 80 to 90 s | host2:bond0 → mac-move-host:bond0 | 0 s | 3 at one ping every 100 ms | 0.208023 to 0.416011 s | fail |
| ether6 loses every frame, 90 to 100 s | host1:bond0 → mac-move-host:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 90 to 100 s | mac-move-host:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 90 to 100 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 90 to 100 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 90 to 100 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 100 to 110 s | host1:bond0 → mac-move-host:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 100 to 110 s | mac-move-host:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 100 to 110 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 100 to 110 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 100 to 110 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 110 to 120 s | host1:bond0 → mac-move-host:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 110 to 120 s | mac-move-host:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 110 to 120 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 110 to 120 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 110 to 120 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loss cleared | host1:bond0 → mac-move-host:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loss cleared | mac-move-host:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loss cleared | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loss cleared | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loss cleared | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**ether6 loses every frame, 0 to 10 s state** · pass
- ether6 keeps carrier and MLAG stays connected on both peers. · pass

**ether6 loses every frame, 110 to 120 s state** · pass
- ether6 keeps carrier, is out of the peer bond on both peers, ether2 forwards and MLAG stays connected. · pass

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

## Path check · Both peer bond members forwarding

**pass**
- host1-to-mac-move-host requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-mac-move-host requests at switch1:eth5 · 38 of 38 delivered pings.
- host1-to-mac-move-host requests at mac-move-host:eth2 · 38 of 38 delivered pings.
- host1-to-mac-move-host replies at mac-move-host:eth2 · 38 of 38 delivered pings.
- host1-to-mac-move-host replies at host1:eth2 · 38 of 38 delivered pings.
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
- switch1:eth1 · 310 frames (156 from 52:54:00:1e:e9:01, 154 from 52:54:00:46:6f:01), most in 10 s: 63, from 90.8907 s (ether6 loses every frame, 80 to 90 s), most in 1 s: 27 · pass.
- switch2:eth1 · 310 frames (156 from 52:54:00:1e:e9:01, 154 from 52:54:00:46:6f:01), most in 10 s: 63, from 90.8907 s (ether6 loses every frame, 80 to 90 s), most in 1 s: 27 · pass.
- switch1:eth5 · 182 frames (138 from 52:54:00:1e:e9:01, 44 from 52:54:00:46:6f:01), most in 10 s: 48, from 151.885 s (ether6 loss cleared), most in 1 s: 12 · pass.
- switch2:eth5 · 182 frames (138 from 52:54:00:1e:e9:01, 44 from 52:54:00:46:6f:01), most in 10 s: 48, from 151.885 s (ether6 loss cleared), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 161 samples, 0 unreachable, longest interval 1.00022 s.
- switch2 · 161 samples, 0 unreachable, longest interval 1.00015 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.233 | 3.767 | 227 | 158 |
| switch1 | ether2 | -0.233 | 3.767 | 44 | 5 |
| switch1 | ether3 | -0.233 | 3.767 | 50 | 122 |
| switch1 | ether4 | -0.233 | 3.767 | 53 | 82 |
| switch1 | ether5 | -0.233 | 3.767 | 11 | 0 |
| switch1 | ether6 | -0.233 | 3.767 | 96 | 20 |
| switch1 | host1 | -0.233 | 3.767 | 50 | 122 |
| switch1 | host2 | -0.233 | 3.767 | 53 | 82 |
| switch1 | lo | -0.233 | 3.767 | 1 | 1 |
| switch1 | mgmt | -0.233 | 3.767 | 229 | 158 |
| switch1 | peer-bond | -0.233 | 3.767 | 140 | 25 |
| switch2 | ether1 | -0.234 | 3.767 | 221 | 155 |
| switch2 | ether2 | -0.234 | 3.767 | 5 | 44 |
| switch2 | ether3 | -0.234 | 3.767 | 125 | 43 |
| switch2 | ether4 | -0.234 | 3.767 | 86 | 44 |
| switch2 | ether5 | -0.234 | 3.767 | 121 | 113 |
| switch2 | ether6 | -0.234 | 3.767 | 18 | 94 |
| switch2 | host1 | -0.234 | 3.767 | 125 | 43 |
| switch2 | host2 | -0.234 | 3.767 | 86 | 44 |
| switch2 | lo | -0.234 | 3.767 | 1 | 1 |
| switch2 | mgmt | -0.234 | 3.767 | 223 | 154 |
| switch2 | peer-bond | -0.234 | 3.767 | 23 | 138 |

**Both peer bond members forwarding**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.767 | 7.768 | 37 | 27 |
| switch1 | ether2 | 3.767 | 7.768 | 38 | 0 |
| switch1 | ether3 | 3.767 | 7.768 | 42 | 118 |
| switch1 | ether4 | 3.767 | 7.768 | 42 | 80 |
| switch1 | ether6 | 3.767 | 7.768 | 86 | 10 |
| switch1 | host1 | 3.767 | 7.768 | 42 | 118 |
| switch1 | host2 | 3.767 | 7.768 | 42 | 80 |
| switch1 | mgmt | 3.767 | 7.768 | 37 | 26 |
| switch1 | peer-bond | 3.767 | 7.768 | 124 | 10 |
| switch2 | ether1 | 3.767 | 7.767 | 36 | 25 |
| switch2 | ether2 | 3.767 | 7.767 | 0 | 38 |
| switch2 | ether3 | 3.767 | 7.767 | 120 | 44 |
| switch2 | ether4 | 3.767 | 7.767 | 81 | 43 |
| switch2 | ether5 | 3.767 | 7.767 | 115 | 115 |
| switch2 | ether6 | 3.767 | 7.767 | 10 | 86 |
| switch2 | host1 | 3.767 | 7.767 | 120 | 44 |
| switch2 | host2 | 3.767 | 7.767 | 81 | 43 |
| switch2 | mgmt | 3.767 | 7.767 | 36 | 25 |
| switch2 | peer-bond | 3.767 | 7.767 | 10 | 124 |

**ether6 loses every frame, 0 to 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.768 | 17.769 | 95 | 67 |
| switch1 | ether2 | 7.768 | 17.769 | 97 | 1 |
| switch1 | ether3 | 7.768 | 17.769 | 106 | 300 |
| switch1 | ether4 | 7.768 | 17.769 | 107 | 202 |
| switch1 | ether5 | 7.768 | 17.769 | 4 | 0 |
| switch1 | ether6 | 7.768 | 17.769 | 233 | 20 |
| switch1 | host1 | 7.768 | 17.769 | 106 | 300 |
| switch1 | host2 | 7.768 | 17.769 | 107 | 202 |
| switch1 | mgmt | 7.768 | 17.769 | 95 | 67 |
| switch1 | peer-bond | 7.768 | 17.769 | 330 | 21 |
| switch2 | ether1 | 7.767 | 17.768 | 95 | 64 |
| switch2 | ether2 | 7.767 | 17.768 | 1 | 97 |
| switch2 | ether3 | 7.767 | 17.768 | 206 | 105 |
| switch2 | ether4 | 7.767 | 17.768 | 202 | 105 |
| switch2 | ether5 | 7.767 | 17.768 | 105 | 197 |
| switch2 | ether6 | 7.767 | 17.768 | 20 | 10 |
| switch2 | host1 | 7.767 | 17.768 | 206 | 105 |
| switch2 | host2 | 7.767 | 17.768 | 202 | 105 |
| switch2 | mgmt | 7.767 | 17.768 | 95 | 64 |
| switch2 | peer-bond | 7.767 | 17.768 | 21 | 107 |

**ether6 loses every frame, 10 to 20 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.769 | 27.770 | 107 | 80 |
| switch1 | ether2 | 17.769 | 27.770 | 99 | 69 |
| switch1 | ether3 | 17.769 | 27.770 | 223 | 300 |
| switch1 | ether4 | 17.769 | 27.770 | 292 | 269 |
| switch1 | ether5 | 17.769 | 27.770 | 105 | 0 |
| switch1 | ether6 | 17.769 | 27.770 | 170 | 18 |
| switch1 | bridge | 17.769 | 27.770 | 4 | 0 |
| switch1 | host1 | 17.769 | 27.770 | 223 | 300 |
| switch1 | host2 | 17.769 | 27.770 | 292 | 269 |
| switch1 | mgmt | 17.769 | 27.770 | 107 | 80 |
| switch1 | peer-bond | 17.769 | 27.770 | 269 | 87 |
| switch2 | ether1 | 17.768 | 27.769 | 103 | 75 |
| switch2 | ether2 | 17.768 | 27.769 | 68 | 98 |
| switch2 | ether3 | 17.768 | 27.769 | 72 | 44 |
| switch2 | ether4 | 17.768 | 27.769 | 71 | 42 |
| switch2 | ether5 | 17.768 | 27.769 | 97 | 194 |
| switch2 | ether6 | 17.768 | 27.769 | 18 | 0 |
| switch2 | bridge | 17.768 | 27.769 | 4 | 0 |
| switch2 | host1 | 17.768 | 27.769 | 72 | 44 |
| switch2 | host2 | 17.768 | 27.769 | 71 | 42 |
| switch2 | mgmt | 17.768 | 27.769 | 102 | 74 |
| switch2 | peer-bond | 17.768 | 27.769 | 86 | 98 |

**ether6 loses every frame, 20 to 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 27.770 | 37.771 | 95 | 62 |
| switch1 | ether2 | 27.770 | 37.771 | 96 | 96 |
| switch1 | ether3 | 27.770 | 37.771 | 293 | 298 |
| switch1 | ether4 | 27.770 | 37.771 | 389 | 298 |
| switch1 | ether5 | 27.770 | 37.771 | 179 | 0 |
| switch1 | ether6 | 27.770 | 37.771 | 122 | 10 |
| switch1 | bridge | 27.770 | 37.771 | 2 | 0 |
| switch1 | host1 | 27.770 | 37.771 | 293 | 298 |
| switch1 | host2 | 27.770 | 37.771 | 389 | 298 |
| switch1 | lo | 27.770 | 37.771 | 1 | 1 |
| switch1 | mgmt | 27.770 | 37.771 | 96 | 63 |
| switch1 | peer-bond | 27.770 | 37.771 | 218 | 106 |
| switch2 | ether1 | 27.769 | 37.770 | 96 | 65 |
| switch2 | ether2 | 27.769 | 37.770 | 97 | 97 |
| switch2 | ether3 | 27.769 | 37.770 | 9 | 10 |
| switch2 | ether4 | 27.769 | 37.770 | 9 | 10 |
| switch2 | ether5 | 27.769 | 37.770 | 102 | 193 |
| switch2 | ether6 | 27.769 | 37.770 | 10 | 0 |
| switch2 | bridge | 27.769 | 37.770 | 2 | 0 |
| switch2 | host1 | 27.769 | 37.770 | 9 | 10 |
| switch2 | host2 | 27.769 | 37.770 | 9 | 10 |
| switch2 | lo | 27.769 | 37.770 | 1 | 1 |
| switch2 | mgmt | 27.769 | 37.770 | 98 | 67 |
| switch2 | peer-bond | 27.769 | 37.770 | 107 | 97 |

**ether6 loses every frame, 30 to 40 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.771 | 47.772 | 95 | 67 |
| switch1 | ether2 | 37.771 | 47.772 | 97 | 96 |
| switch1 | ether3 | 37.771 | 47.772 | 301 | 322 |
| switch1 | ether4 | 37.771 | 47.772 | 398 | 298 |
| switch1 | ether5 | 37.771 | 47.772 | 178 | 0 |
| switch1 | ether6 | 37.771 | 47.772 | 143 | 30 |
| switch1 | bridge | 37.771 | 47.772 | 4 | 0 |
| switch1 | host1 | 37.771 | 47.772 | 301 | 322 |
| switch1 | host2 | 37.771 | 47.772 | 398 | 298 |
| switch1 | mgmt | 37.771 | 47.772 | 95 | 67 |
| switch1 | peer-bond | 37.771 | 47.772 | 240 | 126 |
| switch2 | ether1 | 37.770 | 47.771 | 95 | 66 |
| switch2 | ether2 | 37.770 | 47.771 | 96 | 97 |
| switch2 | ether3 | 37.770 | 47.771 | 9 | 9 |
| switch2 | ether4 | 37.770 | 47.771 | 9 | 9 |
| switch2 | ether5 | 37.770 | 47.771 | 97 | 196 |
| switch2 | ether6 | 37.770 | 47.771 | 30 | 0 |
| switch2 | bridge | 37.770 | 47.771 | 4 | 0 |
| switch2 | host1 | 37.770 | 47.771 | 9 | 9 |
| switch2 | host2 | 37.770 | 47.771 | 9 | 9 |
| switch2 | mgmt | 37.770 | 47.771 | 95 | 66 |
| switch2 | peer-bond | 37.770 | 47.771 | 126 | 97 |

**ether6 loses every frame, 40 to 50 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.772 | 57.773 | 98 | 65 |
| switch1 | ether2 | 47.772 | 57.773 | 96 | 97 |
| switch1 | ether3 | 47.772 | 57.773 | 348 | 365 |
| switch1 | ether4 | 47.772 | 57.773 | 437 | 299 |
| switch1 | ether5 | 47.772 | 57.773 | 219 | 0 |
| switch1 | ether6 | 47.772 | 57.773 | 192 | 77 |
| switch1 | bridge | 47.772 | 57.773 | 3 | 0 |
| switch1 | host1 | 47.772 | 57.773 | 348 | 365 |
| switch1 | host2 | 47.772 | 57.773 | 437 | 299 |
| switch1 | mgmt | 47.772 | 57.773 | 98 | 65 |
| switch1 | peer-bond | 47.772 | 57.773 | 288 | 174 |
| switch2 | ether1 | 47.771 | 57.772 | 98 | 66 |
| switch2 | ether2 | 47.771 | 57.772 | 97 | 96 |
| switch2 | ether3 | 47.771 | 57.772 | 9 | 10 |
| switch2 | ether4 | 47.771 | 57.772 | 9 | 10 |
| switch2 | ether5 | 47.771 | 57.772 | 95 | 162 |
| switch2 | ether6 | 47.771 | 57.772 | 77 | 0 |
| switch2 | bridge | 47.771 | 57.772 | 3 | 0 |
| switch2 | host1 | 47.771 | 57.772 | 9 | 10 |
| switch2 | host2 | 47.771 | 57.772 | 9 | 10 |
| switch2 | mgmt | 47.771 | 57.772 | 98 | 66 |
| switch2 | peer-bond | 47.771 | 57.772 | 174 | 96 |

**ether6 loses every frame, 50 to 60 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 57.773 | 67.774 | 95 | 64 |
| switch1 | ether2 | 57.773 | 67.774 | 97 | 96 |
| switch1 | ether3 | 57.773 | 67.774 | 303 | 310 |
| switch1 | ether4 | 57.773 | 67.774 | 409 | 299 |
| switch1 | ether5 | 57.773 | 67.774 | 199 | 0 |
| switch1 | ether6 | 57.773 | 67.774 | 136 | 20 |
| switch1 | bridge | 57.773 | 67.774 | 3 | 0 |
| switch1 | host1 | 57.773 | 67.774 | 303 | 310 |
| switch1 | host2 | 57.773 | 67.774 | 409 | 299 |
| switch1 | lo | 57.773 | 67.774 | 1 | 1 |
| switch1 | mgmt | 57.773 | 67.774 | 97 | 65 |
| switch1 | peer-bond | 57.773 | 67.774 | 233 | 116 |
| switch2 | ether1 | 57.772 | 67.774 | 98 | 68 |
| switch2 | ether2 | 57.772 | 67.774 | 96 | 97 |
| switch2 | ether3 | 57.772 | 67.774 | 9 | 10 |
| switch2 | ether4 | 57.772 | 67.774 | 9 | 10 |
| switch2 | ether5 | 57.772 | 67.774 | 102 | 106 |
| switch2 | ether6 | 57.772 | 67.774 | 20 | 0 |
| switch2 | bridge | 57.772 | 67.774 | 3 | 0 |
| switch2 | host1 | 57.772 | 67.774 | 9 | 10 |
| switch2 | host2 | 57.772 | 67.774 | 9 | 10 |
| switch2 | lo | 57.772 | 67.774 | 1 | 1 |
| switch2 | mgmt | 57.772 | 67.774 | 99 | 68 |
| switch2 | peer-bond | 57.772 | 67.774 | 116 | 97 |

**ether6 loses every frame, 60 to 70 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 67.774 | 77.775 | 94 | 66 |
| switch1 | ether2 | 67.774 | 77.775 | 96 | 96 |
| switch1 | ether3 | 67.774 | 77.775 | 292 | 307 |
| switch1 | ether4 | 67.774 | 77.775 | 395 | 297 |
| switch1 | ether5 | 67.774 | 77.775 | 177 | 0 |
| switch1 | ether6 | 67.774 | 77.775 | 134 | 20 |
| switch1 | bridge | 67.774 | 77.775 | 4 | 0 |
| switch1 | host1 | 67.774 | 77.775 | 292 | 307 |
| switch1 | host2 | 67.774 | 77.775 | 395 | 297 |
| switch1 | mgmt | 67.774 | 77.775 | 94 | 66 |
| switch1 | peer-bond | 67.774 | 77.775 | 230 | 116 |
| switch2 | ether1 | 67.774 | 77.775 | 95 | 66 |
| switch2 | ether2 | 67.774 | 77.775 | 96 | 96 |
| switch2 | ether3 | 67.774 | 77.775 | 9 | 9 |
| switch2 | ether4 | 67.774 | 77.775 | 9 | 9 |
| switch2 | ether5 | 67.774 | 77.775 | 96 | 106 |
| switch2 | ether6 | 67.774 | 77.775 | 20 | 0 |
| switch2 | bridge | 67.774 | 77.775 | 4 | 0 |
| switch2 | host1 | 67.774 | 77.775 | 9 | 9 |
| switch2 | host2 | 67.774 | 77.775 | 9 | 9 |
| switch2 | mgmt | 67.774 | 77.775 | 95 | 66 |
| switch2 | peer-bond | 67.774 | 77.775 | 116 | 96 |

**ether6 loses every frame, 70 to 80 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 77.775 | 87.776 | 100 | 66 |
| switch1 | ether2 | 77.775 | 87.776 | 97 | 97 |
| switch1 | ether3 | 77.775 | 87.776 | 291 | 312 |
| switch1 | ether4 | 77.775 | 87.776 | 397 | 301 |
| switch1 | ether5 | 77.775 | 87.776 | 177 | 0 |
| switch1 | ether6 | 77.775 | 87.776 | 138 | 21 |
| switch1 | bridge | 77.775 | 87.776 | 4 | 0 |
| switch1 | host1 | 77.775 | 87.776 | 291 | 312 |
| switch1 | host2 | 77.775 | 87.776 | 397 | 301 |
| switch1 | mgmt | 77.775 | 87.776 | 99 | 65 |
| switch1 | peer-bond | 77.775 | 87.776 | 235 | 118 |
| switch2 | ether1 | 77.775 | 87.776 | 95 | 60 |
| switch2 | ether2 | 77.775 | 87.776 | 97 | 97 |
| switch2 | ether3 | 77.775 | 87.776 | 10 | 10 |
| switch2 | ether4 | 77.775 | 87.776 | 10 | 10 |
| switch2 | ether5 | 77.775 | 87.776 | 96 | 105 |
| switch2 | ether6 | 77.775 | 87.776 | 21 | 0 |
| switch2 | bridge | 77.775 | 87.776 | 4 | 0 |
| switch2 | host1 | 77.775 | 87.776 | 10 | 10 |
| switch2 | host2 | 77.775 | 87.776 | 10 | 10 |
| switch2 | mgmt | 77.775 | 87.776 | 95 | 60 |
| switch2 | peer-bond | 77.775 | 87.776 | 118 | 97 |

**ether6 loses every frame, 80 to 90 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 87.776 | 97.777 | 98 | 65 |
| switch1 | ether2 | 87.776 | 97.777 | 258 | 73 |
| switch1 | ether3 | 87.776 | 97.777 | 182 | 309 |
| switch1 | ether4 | 87.776 | 97.777 | 215 | 233 |
| switch1 | ether5 | 87.776 | 97.777 | 77 | 0 |
| switch1 | ether6 | 87.776 | 97.777 | 51 | 3 |
| switch1 | bridge | 87.776 | 97.777 | 2 | 0 |
| switch1 | host1 | 87.776 | 97.777 | 182 | 309 |
| switch1 | host2 | 87.776 | 97.777 | 215 | 233 |
| switch1 | lo | 87.776 | 97.777 | 1 | 1 |
| switch1 | mgmt | 87.776 | 97.777 | 100 | 67 |
| switch1 | peer-bond | 87.776 | 97.777 | 309 | 76 |
| switch2 | ether1 | 87.776 | 97.777 | 99 | 67 |
| switch2 | ether2 | 87.776 | 97.777 | 73 | 258 |
| switch2 | ether3 | 87.776 | 97.777 | 208 | 76 |
| switch2 | ether4 | 87.776 | 97.777 | 143 | 74 |
| switch2 | ether5 | 87.776 | 97.777 | 234 | 241 |
| switch2 | ether6 | 87.776 | 97.777 | 3 | 0 |
| switch2 | bridge | 87.776 | 97.777 | 2 | 0 |
| switch2 | host1 | 87.776 | 97.777 | 208 | 76 |
| switch2 | host2 | 87.776 | 97.777 | 143 | 74 |
| switch2 | lo | 87.776 | 97.777 | 1 | 1 |
| switch2 | mgmt | 87.776 | 97.777 | 100 | 68 |
| switch2 | peer-bond | 87.776 | 97.777 | 76 | 258 |

**ether6 loses every frame, 90 to 100 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 97.777 | 107.778 | 96 | 69 |
| switch1 | ether2 | 97.777 | 107.778 | 312 | 24 |
| switch1 | ether3 | 97.777 | 107.778 | 105 | 298 |
| switch1 | ether4 | 97.777 | 107.778 | 105 | 202 |
| switch1 | host1 | 97.777 | 107.778 | 105 | 298 |
| switch1 | host2 | 97.777 | 107.778 | 105 | 202 |
| switch1 | mgmt | 97.777 | 107.778 | 96 | 69 |
| switch1 | peer-bond | 97.777 | 107.778 | 312 | 24 |
| switch2 | ether1 | 97.777 | 107.778 | 95 | 65 |
| switch2 | ether2 | 97.777 | 107.778 | 24 | 312 |
| switch2 | ether3 | 97.777 | 107.778 | 298 | 107 |
| switch2 | ether4 | 97.777 | 107.778 | 202 | 107 |
| switch2 | ether5 | 97.777 | 107.778 | 288 | 288 |
| switch2 | host1 | 97.777 | 107.778 | 298 | 107 |
| switch2 | host2 | 97.777 | 107.778 | 202 | 107 |
| switch2 | mgmt | 97.777 | 107.778 | 95 | 65 |
| switch2 | peer-bond | 97.777 | 107.778 | 24 | 312 |

**ether6 loses every frame, 100 to 110 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 107.778 | 117.779 | 89 | 65 |
| switch1 | ether2 | 107.778 | 117.779 | 312 | 24 |
| switch1 | ether3 | 107.778 | 117.779 | 105 | 298 |
| switch1 | ether4 | 107.778 | 117.779 | 105 | 202 |
| switch1 | host1 | 107.778 | 117.779 | 105 | 298 |
| switch1 | host2 | 107.778 | 117.779 | 105 | 202 |
| switch1 | mgmt | 107.778 | 117.779 | 89 | 65 |
| switch1 | peer-bond | 107.778 | 117.779 | 312 | 24 |
| switch2 | ether1 | 107.778 | 117.779 | 89 | 67 |
| switch2 | ether2 | 107.778 | 117.779 | 24 | 312 |
| switch2 | ether3 | 107.778 | 117.779 | 297 | 106 |
| switch2 | ether4 | 107.778 | 117.779 | 201 | 106 |
| switch2 | ether5 | 107.778 | 117.779 | 288 | 288 |
| switch2 | host1 | 107.778 | 117.779 | 297 | 106 |
| switch2 | host2 | 107.778 | 117.779 | 201 | 106 |
| switch2 | mgmt | 107.778 | 117.779 | 89 | 67 |
| switch2 | peer-bond | 107.778 | 117.779 | 24 | 312 |

**ether6 loses every frame, 110 to 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 117.779 | 127.780 | 95 | 69 |
| switch1 | ether2 | 117.779 | 127.780 | 320 | 31 |
| switch1 | ether3 | 117.779 | 127.780 | 111 | 298 |
| switch1 | ether4 | 117.779 | 127.780 | 111 | 202 |
| switch1 | ether5 | 117.779 | 127.780 | 8 | 0 |
| switch1 | ether6 | 117.779 | 127.780 | 2 | 1 |
| switch1 | host1 | 117.779 | 127.780 | 111 | 298 |
| switch1 | host2 | 117.779 | 127.780 | 111 | 202 |
| switch1 | lo | 117.779 | 127.780 | 1 | 1 |
| switch1 | mgmt | 117.779 | 127.780 | 97 | 71 |
| switch1 | peer-bond | 117.779 | 127.780 | 322 | 32 |
| switch2 | ether1 | 117.779 | 127.780 | 93 | 65 |
| switch2 | ether2 | 117.779 | 127.780 | 31 | 320 |
| switch2 | ether3 | 117.779 | 127.780 | 304 | 106 |
| switch2 | ether4 | 117.779 | 127.780 | 208 | 106 |
| switch2 | ether5 | 117.779 | 127.780 | 295 | 289 |
| switch2 | ether6 | 117.779 | 127.780 | 1 | 0 |
| switch2 | host1 | 117.779 | 127.780 | 304 | 106 |
| switch2 | host2 | 117.779 | 127.780 | 208 | 106 |
| switch2 | lo | 117.779 | 127.780 | 1 | 1 |
| switch2 | mgmt | 117.779 | 127.780 | 95 | 67 |
| switch2 | peer-bond | 117.779 | 127.780 | 32 | 320 |

**ether6 loss cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 127.780 | 156.783 | 2210 | 1734 |
| switch1 | ether2 | 127.780 | 156.783 | 800 | 62 |
| switch1 | ether3 | 127.780 | 156.783 | 310 | 866 |
| switch1 | ether4 | 127.780 | 156.783 | 311 | 586 |
| switch1 | ether5 | 127.780 | 156.783 | 6 | 0 |
| switch1 | ether6 | 127.780 | 156.783 | 114 | 18 |
| switch1 | host1 | 127.780 | 156.783 | 310 | 866 |
| switch1 | host2 | 127.780 | 156.783 | 311 | 586 |
| switch1 | lo | 127.780 | 156.783 | 1 | 1 |
| switch1 | mgmt | 127.780 | 156.783 | 2212 | 1736 |
| switch1 | peer-bond | 127.780 | 156.783 | 914 | 80 |
| switch2 | ether1 | 127.780 | 156.783 | 2217 | 1725 |
| switch2 | ether2 | 127.780 | 156.783 | 62 | 800 |
| switch2 | ether3 | 127.780 | 156.783 | 871 | 310 |
| switch2 | ether4 | 127.780 | 156.783 | 590 | 308 |
| switch2 | ether5 | 127.780 | 156.783 | 845 | 839 |
| switch2 | ether6 | 127.780 | 156.783 | 18 | 114 |
| switch2 | host1 | 127.780 | 156.783 | 871 | 310 |
| switch2 | host2 | 127.780 | 156.783 | 590 | 308 |
| switch2 | lo | 127.780 | 156.783 | 1 | 1 |
| switch2 | mgmt | 127.780 | 156.783 | 2219 | 1727 |
| switch2 | peer-bond | 127.780 | 156.783 | 80 | 914 |

**Peer bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 156.783 | 159.783 | 27 | 19 |
| switch1 | ether2 | 156.783 | 159.783 | 29 | 0 |
| switch1 | ether3 | 156.783 | 159.783 | 32 | 90 |
| switch1 | ether4 | 156.783 | 159.783 | 32 | 61 |
| switch1 | ether6 | 156.783 | 159.783 | 64 | 7 |
| switch1 | host1 | 156.783 | 159.783 | 32 | 90 |
| switch1 | host2 | 156.783 | 159.783 | 32 | 61 |
| switch1 | mgmt | 156.783 | 159.783 | 27 | 19 |
| switch1 | peer-bond | 156.783 | 159.783 | 93 | 7 |
| switch2 | ether1 | 156.783 | 159.783 | 32 | 19 |
| switch2 | ether2 | 156.783 | 159.783 | 0 | 29 |
| switch2 | ether3 | 156.783 | 159.783 | 90 | 32 |
| switch2 | ether4 | 156.783 | 159.783 | 61 | 32 |
| switch2 | ether5 | 156.783 | 159.783 | 87 | 87 |
| switch2 | ether6 | 156.783 | 159.783 | 7 | 64 |
| switch2 | host1 | 156.783 | 159.783 | 90 | 32 |
| switch2 | host2 | 156.783 | 159.783 | 61 | 32 |
| switch2 | mgmt | 156.783 | 159.783 | 32 | 19 |
| switch2 | peer-bond | 156.783 | 159.783 | 7 | 93 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.681007 to 161.473 s, switch2 -0.649 to 161.507 s | must\_not peer link down | fail | switch1, switch2 logged it<br>2026-12-26T13:05:02.238114+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:08.245033+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:14.255502+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:20.266018+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:26.267010+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:32.267414+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:38.268430+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:44.269624+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:50.269311+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:56.270299+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:06:02.270525+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:06:08.271541+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:02.234862+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:08.244854+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:14.255407+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:20.266183+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:26.266812+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:32.267052+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:38.268430+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:44.268749+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:50.269311+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:05:56.270299+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:06:02.270151+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:06:08.271452+00:00 switch2 bridge,warning "bridge" peer link down |
| Whole test | switch1 -0.681007 to 161.473 s, switch2 -0.649 to 161.507 s | must\_not heartbeat timeout | fail | switch2 logged it<br>2026-12-26T13:05:02.233872+00:00 switch2 bridge,warning MLAG: remote heartbeat timeout |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.535 | test | peer-member-one-way-loss started in lab small-bonded-peer-link-production |
| -0.711 | state | lab state before the test, try 1: pass |
| -0.681 | switch1 log | script,info networka peer-member-one-way-loss start |
| -0.649 | switch2 log | script,info networka peer-member-one-way-loss start |
| -0.645 | switch log | marker 'networka peer-member-one-way-loss start' written on switch1, switch2 |
| -0.234 | state | check before the steps: pass |
| -0.234 | state | Both peers run RouterOS 7.26rc4. pass |
| -0.234 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.234 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.234 | state | Both peers use the LACP bond as their peer port. pass |
| -0.234 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| -0.234 | state | Both peer bond members forward on both peers. pass |
| -0.234 | state | watching MLAG state on switch1, switch2 |
| -0.234 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.233 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.068 | capture | started at host1:bond0 |
| -0.068 | capture | started at host1:eth1 |
| -0.068 | capture | started at host1:eth2 |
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
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.148 | quiet window | clean |
| 4.148 | step | Both peer bond members forwarding |
| 8.148 | step | ether6 loses every frame, 0 to 10 s |
| 8.192 | fault | applying the rule for switch1:eth5 on switch1:eth5 |
| 8.201 | fault | read back the rule for switch1:eth5 |
| 8.201 | host1-to-mac-move-host | 798 pings lost at one ping every 100 ms, traffic stopped for 82.888 to 83.096 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 798 of 798, host1:eth2 0 of 798, host2:eth1 569 of 798, host2:eth2 0 of 798, mac-move-host:eth2 2 of 798, switch1:eth1 2 of 798, switch1:eth5 0 of 798; lost replies seen at host1:eth1 0 of 798, host1:eth2 0 of 798, host2:eth1 0 of 798, host2:eth2 0 of 798, mac-move-host:eth2 2 of 798, switch1:eth1 0 of 798, switch1:eth5 0 of 798 |
| 8.210 | mac-move-host-to-host1 | Diagnostic only: 449 pings recorded lost (configured interval 100 ms), observed outage bounds 82.879 to 83.088 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 86 of 449, host1:eth2 123 of 449, host2:eth1 0 of 449, host2:eth2 0 of 449, mac-move-host:eth2 449 of 449, switch1:eth1 7 of 449, switch1:eth5 79 of 449; lost replies seen at host1:eth1 209 of 449, host1:eth2 0 of 449, host2:eth1 76 of 449, host2:eth2 0 of 449, mac-move-host:eth2 0 of 449, switch1:eth1 0 of 449, switch1:eth5 0 of 449 |
| 18.282 | state | ether6 loses every frame, 0 to 10 s pass |
| 18.282 | step | ether6 loses every frame, 10 to 20 s |
| 20.854 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 20.855 | switch2 log | bridge,warning "bridge" peer link down |
| 20.857 | switch1 log | bridge,warning "bridge" peer disconnected |
| 20.858 | switch1 log | bridge,warning "bridge" peer link down |
| 21.001 | host1-via-switch2-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, mac-move-host:eth2 0 of 2, switch1:eth1 0 of 2, switch1:eth5 0 of 2 |
| 21.769 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 21.769 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 21.864 | switch2 log | bridge,info "bridge" peer link up |
| 21.864 | switch1 log | bridge,info "bridge" peer link up |
| 26.865 | switch2 log | bridge,warning "bridge" peer link down |
| 26.865 | switch1 log | bridge,warning "bridge" peer link down |
| 27.867 | switch2 log | bridge,info "bridge" peer link up |
| 27.876 | switch1 log | bridge,info "bridge" peer link up |
| 28.283 | step | ether6 loses every frame, 20 to 30 s |
| 32.876 | switch2 log | bridge,warning "bridge" peer link down |
| 32.876 | switch1 log | bridge,warning "bridge" peer link down |
| 33.885 | switch2 log | bridge,info "bridge" peer link up |
| 33.886 | switch1 log | bridge,info "bridge" peer link up |
| 38.283 | step | ether6 loses every frame, 30 to 40 s |
| 38.886 | switch1 log | bridge,warning "bridge" peer link down |
| 38.886 | switch2 log | bridge,warning "bridge" peer link down |
| 39.886 | switch2 log | bridge,info "bridge" peer link up |
| 39.895 | switch1 log | bridge,info "bridge" peer link up |
| 44.887 | switch2 log | bridge,warning "bridge" peer link down |
| 44.887 | switch1 log | bridge,warning "bridge" peer link down |
| 45.886 | switch2 log | bridge,info "bridge" peer link up |
| 45.887 | switch1 log | bridge,info "bridge" peer link up |
| 48.283 | step | ether6 loses every frame, 40 to 50 s |
| 50.887 | switch2 log | bridge,warning "bridge" peer link down |
| 50.888 | switch1 log | bridge,warning "bridge" peer link down |
| 51.887 | switch2 log | bridge,info "bridge" peer link up |
| 51.887 | switch1 log | bridge,info "bridge" peer link up |
| 56.889 | switch2 log | bridge,warning "bridge" peer link down |
| 56.889 | switch1 log | bridge,warning "bridge" peer link down |
| 56.889 | host2-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, mac-move-host:eth2 0 of 1, switch1:eth1 0 of 1, switch1:eth5 0 of 1 |
| 57.888 | switch2 log | bridge,info "bridge" peer link up |
| 57.889 | switch1 log | bridge,info "bridge" peer link up |
| 58.283 | step | ether6 loses every frame, 50 to 60 s |
| 62.889 | switch2 log | bridge,warning "bridge" peer link down |
| 62.890 | switch1 log | bridge,warning "bridge" peer link down |
| 63.889 | switch1 log | bridge,info "bridge" peer link up |
| 63.889 | switch2 log | bridge,info "bridge" peer link up |
| 68.284 | step | ether6 loses every frame, 60 to 70 s |
| 68.889 | switch1 log | bridge,warning "bridge" peer link down |
| 68.889 | switch2 log | bridge,warning "bridge" peer link down |
| 69.889 | switch2 log | bridge,info "bridge" peer link up |
| 69.889 | switch1 log | bridge,info "bridge" peer link up |
| 74.890 | switch1 log | bridge,warning "bridge" peer link down |
| 74.890 | switch2 log | bridge,warning "bridge" peer link down |
| 75.890 | switch1 log | bridge,info "bridge" peer link up |
| 75.890 | switch2 log | bridge,info "bridge" peer link up |
| 78.284 | step | ether6 loses every frame, 70 to 80 s |
| 80.890 | switch2 log | bridge,warning "bridge" peer link down |
| 80.891 | switch1 log | bridge,warning "bridge" peer link down |
| 81.890 | switch2 log | bridge,info "bridge" peer link up |
| 81.890 | switch1 log | bridge,info "bridge" peer link up |
| 86.892 | switch2 log | bridge,warning "bridge" peer link down |
| 86.892 | switch1 log | bridge,warning "bridge" peer link down |
| 87.891 | switch2 log | bridge,info "bridge" peer link up |
| 87.892 | switch1 log | bridge,info "bridge" peer link up |
| 88.284 | step | ether6 loses every frame, 80 to 90 s |
| 90.891 | switch2 log | bridge,info "bridge" peer connected |
| 90.892 | switch2 log | bridge,info "bridge" peer becomes secondary 02:00:00:11:01:01 |
| 90.892 | switch1 log | bridge,info "bridge" peer connected |
| 90.892 | switch1 log | bridge,info "bridge" peer becomes primary 02:00:00:11:01:01 |
| 90.897 | host2-to-mac-move-host | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 0 of 3, host1:eth2 0 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3, mac-move-host:eth2 3 of 3, switch1:eth1 3 of 3, switch1:eth5 0 of 3; lost replies seen at host1:eth1 0 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, mac-move-host:eth2 3 of 3, switch1:eth1 0 of 3, switch1:eth5 0 of 3 |
| 91.097 | host1-via-switch2-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, mac-move-host:eth2 0 of 1, switch1:eth1 0 of 1, switch1:eth5 0 of 1 |
| 91.776 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 91.776 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 98.284 | step | ether6 loses every frame, 90 to 100 s |
| 108.285 | step | ether6 loses every frame, 100 to 110 s |
| 118.285 | step | ether6 loses every frame, 110 to 120 s |
| 128.465 | state | ether6 loses every frame, 110 to 120 s pass |
| 128.465 | step | ether6 loss cleared |
| 128.474 | fault | removed the rule for switch1:eth5, 1311 packets dropped |
| 128.892 | recovery | full lab state after clearing the rule is fail |
| 129.523 | recovery | full lab state after clearing the rule is fail |
| 130.159 | recovery | full lab state after clearing the rule is fail |
| 130.793 | recovery | full lab state after clearing the rule is fail |
| 131.405 | recovery | full lab state after clearing the rule is fail |
| 132.046 | recovery | full lab state after clearing the rule is fail |
| 132.686 | recovery | full lab state after clearing the rule is fail |
| 133.279 | recovery | full lab state after clearing the rule is fail |
| 133.893 | recovery | full lab state after clearing the rule is fail |
| 134.513 | recovery | full lab state after clearing the rule is fail |
| 135.144 | recovery | full lab state after clearing the rule is fail |
| 135.754 | recovery | full lab state after clearing the rule is fail |
| 136.357 | recovery | full lab state after clearing the rule is fail |
| 136.983 | recovery | full lab state after clearing the rule is fail |
| 137.592 | recovery | full lab state after clearing the rule is fail |
| 138.190 | recovery | full lab state after clearing the rule is fail |
| 138.803 | recovery | full lab state after clearing the rule is fail |
| 139.445 | recovery | full lab state after clearing the rule is fail |
| 140.081 | recovery | full lab state after clearing the rule is fail |
| 140.702 | recovery | full lab state after clearing the rule is fail |
| 141.332 | recovery | full lab state after clearing the rule is fail |
| 141.949 | recovery | full lab state after clearing the rule is fail |
| 142.555 | recovery | full lab state after clearing the rule is fail |
| 143.171 | recovery | full lab state after clearing the rule is fail |
| 143.801 | recovery | full lab state after clearing the rule is fail |
| 144.422 | recovery | full lab state after clearing the rule is fail |
| 145.058 | recovery | full lab state after clearing the rule is fail |
| 145.679 | recovery | full lab state after clearing the rule is fail |
| 146.295 | recovery | full lab state after clearing the rule is fail |
| 146.912 | recovery | full lab state after clearing the rule is fail |
| 147.522 | recovery | full lab state after clearing the rule is fail |
| 148.164 | recovery | full lab state after clearing the rule is fail |
| 148.788 | recovery | full lab state after clearing the rule is fail |
| 149.389 | recovery | full lab state after clearing the rule is fail |
| 150.023 | recovery | full lab state after clearing the rule is fail |
| 150.655 | recovery | full lab state after clearing the rule is fail |
| 151.270 | recovery | full lab state after clearing the rule is fail |
| 151.886 | recovery | full lab state after clearing the rule is pass |
| 156.886 | step | Peer bond recovery |
| 159.887 | state | MLAG-state sampling stopped |
| 159.887 | steps | last step ended |
| 160.917 | state | check after the steps: pass |
| 160.917 | state | Both peers run RouterOS 7.26rc4. pass |
| 160.917 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 160.917 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 160.917 | state | Both peers use the LACP bond as their peer port. pass |
| 160.917 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| 160.917 | state | Both peer bond members forward on both peers. pass |
| 160.917 | streams | measurement ended; captures wait for final replies |
| 161.432 | stopped | captures and streams stopped |
| 161.473 | switch1 log | script,info networka peer-member-one-way-loss end |
| 161.507 | switch2 log | script,info networka peer-member-one-way-loss end |
| 161.508 | switch log | marker 'networka peer-member-one-way-loss end' written on switch1, switch2 |
