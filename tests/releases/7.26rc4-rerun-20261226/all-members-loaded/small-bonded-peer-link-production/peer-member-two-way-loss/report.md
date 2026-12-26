# FAIL — peer-member-two-way-loss

Drop every frame in both directions on peer bond member ether6 while carrier stays up, as a failing SFP does, for 120 s. Measure how long ether6 stays in the bond, whether MLAG stays connected and the traffic outage.

- Log rule must\_not 'peer link down' on every is fail: switch1, switch2 logged it.
- Log rule must\_not 'heartbeat timeout' on every is fail: switch1, switch2 logged it.
- Step ether6 loses every frame, 0 to 10 s is fail.
- Step ether6 loses every frame, 10 to 20 s is fail.
- Step ether6 loses every frame, 20 to 30 s is fail.
- Step ether6 loses every frame, 30 to 40 s is fail.
- Step ether6 loses every frame, 40 to 50 s is error.
- Step ether6 loses every frame, 50 to 60 s is fail.
- Step ether6 loses every frame, 60 to 70 s is fail.
- Step ether6 loses every frame, 70 to 80 s is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Both peer bond members forwarding | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → mac-move-host:bond0 | 4 s | 466 at one ping every 100 ms | 76.72 to 76.929 s | fail |
| ether6 loses every frame, 0 to 10 s | mac-move-host:bond0 → host1:bond0 | 4 s | 693 at one ping every 100 ms | 76.704 to 76.912 s | fail |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 0 to 10 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 0 to 10 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → mac-move-host:bond0 | 4 s | 466 at one ping every 100 ms | 76.72 to 76.929 s | fail |
| ether6 loses every frame, 10 to 20 s | mac-move-host:bond0 → host1:bond0 | 4 s | 693 at one ping every 100 ms | 76.704 to 76.912 s | fail |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 10 to 20 s | host1:via-switch2 → host2:bond0 | 0 s | 1 at one ping every 100 ms | 0 to 0.20804 s | fail |
| ether6 loses every frame, 10 to 20 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → mac-move-host:bond0 | 4 s | 466 at one ping every 100 ms | 76.72 to 76.929 s | fail |
| ether6 loses every frame, 20 to 30 s | mac-move-host:bond0 → host1:bond0 | 4 s | 693 at one ping every 100 ms | 76.704 to 76.912 s | fail |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → mac-move-host:bond0 | 4 s | 466 at one ping every 100 ms | 76.72 to 76.929 s | fail |
| ether6 loses every frame, 30 to 40 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 693 pings recorded lost, 74 sent in this step (configured interval 100 ms) | 76.704 to 76.912 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 466 pings recorded lost, 26 sent in this step (configured interval 100 ms) | 76.72 to 76.929 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 40 to 50 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 693 pings recorded lost, 75 sent in this step (configured interval 100 ms) | 76.704 to 76.912 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 466 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 76.72 to 76.929 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 50 to 60 s | mac-move-host:bond0 → host1:bond0 | 4 s | 693 at one ping every 100 ms | 76.704 to 76.912 s | fail |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 466 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 76.72 to 76.929 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 60 to 70 s | mac-move-host:bond0 → host1:bond0 | 4 s | 693 at one ping every 100 ms | 76.704 to 76.912 s | fail |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 473 pings recorded lost, 85 sent in this step (configured interval 100 ms) | 76.72 to 76.929 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 70 to 80 s | mac-move-host:bond0 → host1:bond0 | 4 s | 695 at one ping every 100 ms | 76.704 to 76.912 s | fail |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host1:via-switch2 → host2:bond0 | 0 s | 3 at one ping every 100 ms | 0.208021 to 0.416007 s | fail |
| ether6 loses every frame, 70 to 80 s | host2:bond0 → mac-move-host:bond0 | 0 s | 4 at one ping every 100 ms | 0.312023 to 0.520028 s | fail |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → mac-move-host:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | mac-move-host:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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
- switch1:eth1 · 342 frames (173 from 52:54:00:1e:e9:01, 169 from 52:54:00:46:6f:01), most in 10 s: 65, from 85.0912 s (ether6 loses every frame, 70 to 80 s), most in 1 s: 27 · pass.
- switch2:eth1 · 342 frames (173 from 52:54:00:1e:e9:01, 169 from 52:54:00:46:6f:01), most in 10 s: 65, from 85.0912 s (ether6 loses every frame, 70 to 80 s), most in 1 s: 27 · pass.
- switch1:eth5 · 92 frames (46 from 52:54:00:1e:e9:01, 46 from 52:54:00:46:6f:01), most in 10 s: 48, from 150.103 s (ether6 loss cleared), most in 1 s: 12 · pass.
- switch2:eth5 · 92 frames (46 from 52:54:00:1e:e9:01, 46 from 52:54:00:46:6f:01), most in 10 s: 48, from 150.103 s (ether6 loss cleared), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 159 samples, 0 unreachable, longest interval 1.0002 s.
- switch2 · 159 samples, 0 unreachable, longest interval 1.00025 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.143 | 3.858 | 148 | 113 |
| switch1 | ether2 | -0.143 | 3.858 | 29 | 0 |
| switch1 | ether3 | -0.143 | 3.858 | 33 | 90 |
| switch1 | ether4 | -0.143 | 3.858 | 33 | 61 |
| switch1 | ether6 | -0.143 | 3.858 | 68 | 10 |
| switch1 | host1 | -0.143 | 3.858 | 33 | 90 |
| switch1 | host2 | -0.143 | 3.858 | 33 | 61 |
| switch1 | mgmt | -0.143 | 3.858 | 148 | 113 |
| switch1 | peer-bond | -0.143 | 3.858 | 97 | 10 |
| switch2 | ether1 | -0.142 | 3.858 | 147 | 112 |
| switch2 | ether2 | -0.142 | 3.858 | 0 | 29 |
| switch2 | ether3 | -0.142 | 3.858 | 91 | 32 |
| switch2 | ether4 | -0.142 | 3.858 | 62 | 32 |
| switch2 | ether5 | -0.142 | 3.858 | 87 | 87 |
| switch2 | ether6 | -0.142 | 3.858 | 10 | 68 |
| switch2 | host1 | -0.142 | 3.858 | 91 | 32 |
| switch2 | host2 | -0.142 | 3.858 | 62 | 32 |
| switch2 | mgmt | -0.142 | 3.858 | 147 | 112 |
| switch2 | peer-bond | -0.142 | 3.858 | 10 | 97 |

**Both peer bond members forwarding**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.858 | 7.858 | 38 | 28 |
| switch1 | ether2 | 3.858 | 7.858 | 38 | 0 |
| switch1 | ether3 | 3.858 | 7.858 | 41 | 118 |
| switch1 | ether4 | 3.858 | 7.858 | 41 | 80 |
| switch1 | ether6 | 3.858 | 7.858 | 86 | 10 |
| switch1 | host1 | 3.858 | 7.858 | 41 | 118 |
| switch1 | host2 | 3.858 | 7.858 | 41 | 80 |
| switch1 | mgmt | 3.858 | 7.858 | 38 | 28 |
| switch1 | peer-bond | 3.858 | 7.858 | 124 | 10 |
| switch2 | ether1 | 3.858 | 7.859 | 39 | 27 |
| switch2 | ether2 | 3.858 | 7.859 | 0 | 38 |
| switch2 | ether3 | 3.858 | 7.859 | 119 | 44 |
| switch2 | ether4 | 3.858 | 7.859 | 79 | 42 |
| switch2 | ether5 | 3.858 | 7.859 | 116 | 116 |
| switch2 | ether6 | 3.858 | 7.859 | 10 | 86 |
| switch2 | host1 | 3.858 | 7.859 | 119 | 44 |
| switch2 | host2 | 3.858 | 7.859 | 79 | 42 |
| switch2 | mgmt | 3.858 | 7.859 | 39 | 27 |
| switch2 | peer-bond | 3.858 | 7.859 | 10 | 124 |

**ether6 loses every frame, 0 to 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.858 | 17.859 | 95 | 68 |
| switch1 | ether2 | 7.858 | 17.859 | 102 | 6 |
| switch1 | ether3 | 7.858 | 17.859 | 110 | 298 |
| switch1 | ether4 | 7.858 | 17.859 | 110 | 202 |
| switch1 | ether5 | 7.858 | 17.859 | 5 | 0 |
| switch1 | ether6 | 7.858 | 17.859 | 219 | 4 |
| switch1 | host1 | 7.858 | 17.859 | 110 | 298 |
| switch1 | host2 | 7.858 | 17.859 | 110 | 202 |
| switch1 | lo | 7.858 | 17.859 | 1 | 1 |
| switch1 | mgmt | 7.858 | 17.859 | 97 | 69 |
| switch1 | peer-bond | 7.858 | 17.859 | 321 | 10 |
| switch2 | ether1 | 7.859 | 17.860 | 95 | 68 |
| switch2 | ether2 | 7.859 | 17.860 | 6 | 102 |
| switch2 | ether3 | 7.859 | 17.860 | 218 | 106 |
| switch2 | ether4 | 7.859 | 17.860 | 207 | 106 |
| switch2 | ether5 | 7.859 | 17.860 | 125 | 204 |
| switch2 | ether6 | 7.859 | 17.860 | 26 | 28 |
| switch2 | host1 | 7.859 | 17.860 | 218 | 106 |
| switch2 | host2 | 7.859 | 17.860 | 207 | 106 |
| switch2 | lo | 7.859 | 17.860 | 1 | 1 |
| switch2 | mgmt | 7.859 | 17.860 | 97 | 70 |
| switch2 | peer-bond | 7.859 | 17.860 | 32 | 130 |

**ether6 loses every frame, 10 to 20 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.859 | 27.860 | 107 | 80 |
| switch1 | ether2 | 17.859 | 27.860 | 96 | 66 |
| switch1 | ether3 | 17.859 | 27.860 | 220 | 299 |
| switch1 | ether4 | 17.859 | 27.860 | 287 | 266 |
| switch1 | ether5 | 17.859 | 27.860 | 101 | 0 |
| switch1 | ether6 | 17.859 | 27.860 | 146 | 0 |
| switch1 | bridge | 17.859 | 27.860 | 4 | 0 |
| switch1 | host1 | 17.859 | 27.860 | 220 | 299 |
| switch1 | host2 | 17.859 | 27.860 | 287 | 266 |
| switch1 | mgmt | 17.859 | 27.860 | 107 | 80 |
| switch1 | peer-bond | 17.859 | 27.860 | 242 | 66 |
| switch2 | ether1 | 17.860 | 27.861 | 111 | 80 |
| switch2 | ether2 | 17.860 | 27.861 | 66 | 96 |
| switch2 | ether3 | 17.860 | 27.861 | 73 | 43 |
| switch2 | ether4 | 17.860 | 27.861 | 71 | 42 |
| switch2 | ether5 | 17.860 | 27.861 | 96 | 193 |
| switch2 | ether6 | 17.860 | 27.861 | 19 | 0 |
| switch2 | bridge | 17.860 | 27.861 | 4 | 0 |
| switch2 | host1 | 17.860 | 27.861 | 73 | 43 |
| switch2 | host2 | 17.860 | 27.861 | 71 | 42 |
| switch2 | mgmt | 17.860 | 27.861 | 111 | 80 |
| switch2 | peer-bond | 17.860 | 27.861 | 85 | 96 |

**ether6 loses every frame, 20 to 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 27.860 | 37.861 | 98 | 65 |
| switch1 | ether2 | 27.860 | 37.861 | 97 | 97 |
| switch1 | ether3 | 27.860 | 37.861 | 293 | 301 |
| switch1 | ether4 | 27.860 | 37.861 | 390 | 302 |
| switch1 | ether5 | 27.860 | 37.861 | 174 | 0 |
| switch1 | ether6 | 27.860 | 37.861 | 106 | 0 |
| switch1 | bridge | 27.860 | 37.861 | 2 | 0 |
| switch1 | host1 | 27.860 | 37.861 | 293 | 301 |
| switch1 | host2 | 27.860 | 37.861 | 390 | 302 |
| switch1 | mgmt | 27.860 | 37.861 | 98 | 65 |
| switch1 | peer-bond | 27.860 | 37.861 | 203 | 97 |
| switch2 | ether1 | 27.861 | 37.862 | 94 | 67 |
| switch2 | ether2 | 27.861 | 37.862 | 97 | 97 |
| switch2 | ether3 | 27.861 | 37.862 | 9 | 9 |
| switch2 | ether4 | 27.861 | 37.862 | 9 | 9 |
| switch2 | ether5 | 27.861 | 37.862 | 97 | 193 |
| switch2 | ether6 | 27.861 | 37.862 | 10 | 0 |
| switch2 | bridge | 27.861 | 37.862 | 2 | 0 |
| switch2 | host1 | 27.861 | 37.862 | 9 | 9 |
| switch2 | host2 | 27.861 | 37.862 | 9 | 9 |
| switch2 | mgmt | 27.861 | 37.862 | 93 | 66 |
| switch2 | peer-bond | 27.861 | 37.862 | 107 | 97 |

**ether6 loses every frame, 30 to 40 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.861 | 47.862 | 100 | 66 |
| switch1 | ether2 | 37.861 | 47.862 | 97 | 97 |
| switch1 | ether3 | 37.861 | 47.862 | 284 | 298 |
| switch1 | ether4 | 37.861 | 47.862 | 380 | 298 |
| switch1 | ether5 | 37.861 | 47.862 | 161 | 0 |
| switch1 | ether6 | 37.861 | 47.862 | 107 | 0 |
| switch1 | bridge | 37.861 | 47.862 | 4 | 0 |
| switch1 | host1 | 37.861 | 47.862 | 284 | 298 |
| switch1 | host2 | 37.861 | 47.862 | 380 | 298 |
| switch1 | lo | 37.861 | 47.862 | 1 | 1 |
| switch1 | mgmt | 37.861 | 47.862 | 101 | 67 |
| switch1 | peer-bond | 37.861 | 47.862 | 204 | 97 |
| switch2 | ether1 | 37.862 | 47.863 | 99 | 70 |
| switch2 | ether2 | 37.862 | 47.863 | 97 | 97 |
| switch2 | ether3 | 37.862 | 47.863 | 10 | 10 |
| switch2 | ether4 | 37.862 | 47.863 | 9 | 10 |
| switch2 | ether5 | 37.862 | 47.863 | 101 | 186 |
| switch2 | ether6 | 37.862 | 47.863 | 10 | 0 |
| switch2 | bridge | 37.862 | 47.863 | 4 | 0 |
| switch2 | host1 | 37.862 | 47.863 | 10 | 10 |
| switch2 | host2 | 37.862 | 47.863 | 9 | 10 |
| switch2 | lo | 37.862 | 47.863 | 1 | 1 |
| switch2 | mgmt | 37.862 | 47.863 | 101 | 72 |
| switch2 | peer-bond | 37.862 | 47.863 | 107 | 97 |

**ether6 loses every frame, 40 to 50 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.862 | 57.863 | 96 | 63 |
| switch1 | ether2 | 47.862 | 57.863 | 102 | 96 |
| switch1 | ether3 | 47.862 | 57.863 | 281 | 249 |
| switch1 | ether4 | 47.862 | 57.863 | 337 | 297 |
| switch1 | ether5 | 47.862 | 57.863 | 120 | 0 |
| switch1 | ether6 | 47.862 | 57.863 | 52 | 0 |
| switch1 | bridge | 47.862 | 57.863 | 4 | 0 |
| switch1 | host1 | 47.862 | 57.863 | 281 | 249 |
| switch1 | host2 | 47.862 | 57.863 | 337 | 297 |
| switch1 | mgmt | 47.862 | 57.863 | 96 | 63 |
| switch1 | peer-bond | 47.862 | 57.863 | 154 | 96 |
| switch2 | ether1 | 47.863 | 57.864 | 98 | 70 |
| switch2 | ether2 | 47.863 | 57.864 | 96 | 102 |
| switch2 | ether3 | 47.863 | 57.864 | 9 | 9 |
| switch2 | ether4 | 47.863 | 57.864 | 9 | 9 |
| switch2 | ether5 | 47.863 | 57.864 | 102 | 169 |
| switch2 | ether6 | 47.863 | 57.864 | 83 | 0 |
| switch2 | bridge | 47.863 | 57.864 | 4 | 0 |
| switch2 | host1 | 47.863 | 57.864 | 9 | 9 |
| switch2 | host2 | 47.863 | 57.864 | 9 | 9 |
| switch2 | mgmt | 47.863 | 57.864 | 98 | 70 |
| switch2 | peer-bond | 47.863 | 57.864 | 179 | 102 |

**ether6 loses every frame, 50 to 60 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 57.863 | 67.864 | 97 | 67 |
| switch1 | ether2 | 57.863 | 67.864 | 106 | 96 |
| switch1 | ether3 | 57.863 | 67.864 | 287 | 212 |
| switch1 | ether4 | 57.863 | 67.864 | 307 | 298 |
| switch1 | ether5 | 57.863 | 67.864 | 96 | 0 |
| switch1 | ether6 | 57.863 | 67.864 | 10 | 0 |
| switch1 | bridge | 57.863 | 67.864 | 2 | 0 |
| switch1 | host1 | 57.863 | 67.864 | 287 | 212 |
| switch1 | host2 | 57.863 | 67.864 | 307 | 298 |
| switch1 | mgmt | 57.863 | 67.864 | 97 | 67 |
| switch1 | peer-bond | 57.863 | 67.864 | 116 | 96 |
| switch2 | ether1 | 57.864 | 67.865 | 97 | 68 |
| switch2 | ether2 | 57.864 | 67.865 | 96 | 106 |
| switch2 | ether3 | 57.864 | 67.865 | 9 | 10 |
| switch2 | ether4 | 57.864 | 67.865 | 9 | 10 |
| switch2 | ether5 | 57.864 | 67.865 | 106 | 207 |
| switch2 | ether6 | 57.864 | 67.865 | 121 | 0 |
| switch2 | bridge | 57.864 | 67.865 | 2 | 0 |
| switch2 | host1 | 57.864 | 67.865 | 9 | 10 |
| switch2 | host2 | 57.864 | 67.865 | 9 | 10 |
| switch2 | mgmt | 57.864 | 67.865 | 97 | 68 |
| switch2 | peer-bond | 57.864 | 67.865 | 217 | 106 |

**ether6 loses every frame, 60 to 70 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 67.864 | 77.866 | 94 | 68 |
| switch1 | ether2 | 67.864 | 77.866 | 106 | 97 |
| switch1 | ether3 | 67.864 | 77.866 | 286 | 213 |
| switch1 | ether4 | 67.864 | 77.866 | 314 | 299 |
| switch1 | ether5 | 67.864 | 77.866 | 94 | 0 |
| switch1 | ether6 | 67.864 | 77.866 | 10 | 0 |
| switch1 | bridge | 67.864 | 77.866 | 4 | 0 |
| switch1 | host1 | 67.864 | 77.866 | 286 | 213 |
| switch1 | host2 | 67.864 | 77.866 | 314 | 299 |
| switch1 | lo | 67.864 | 77.866 | 1 | 1 |
| switch1 | mgmt | 67.864 | 77.866 | 96 | 70 |
| switch1 | peer-bond | 67.864 | 77.866 | 116 | 97 |
| switch2 | ether1 | 67.865 | 77.866 | 95 | 69 |
| switch2 | ether2 | 67.865 | 77.866 | 97 | 106 |
| switch2 | ether3 | 67.865 | 77.866 | 9 | 10 |
| switch2 | ether4 | 67.865 | 77.866 | 9 | 10 |
| switch2 | ether5 | 67.865 | 77.866 | 111 | 207 |
| switch2 | ether6 | 67.865 | 77.866 | 120 | 0 |
| switch2 | bridge | 67.865 | 77.866 | 4 | 0 |
| switch2 | host1 | 67.865 | 77.866 | 9 | 10 |
| switch2 | host2 | 67.865 | 77.866 | 9 | 10 |
| switch2 | lo | 67.865 | 77.866 | 1 | 1 |
| switch2 | mgmt | 67.865 | 77.866 | 96 | 70 |
| switch2 | peer-bond | 67.865 | 77.866 | 217 | 106 |

**ether6 loses every frame, 70 to 80 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 77.866 | 87.867 | 97 | 65 |
| switch1 | ether2 | 77.866 | 87.867 | 149 | 158 |
| switch1 | ether3 | 77.866 | 87.867 | 314 | 328 |
| switch1 | ether4 | 77.866 | 87.867 | 358 | 283 |
| switch1 | ether5 | 77.866 | 87.867 | 165 | 0 |
| switch1 | ether6 | 77.866 | 87.867 | 127 | 0 |
| switch1 | bridge | 77.866 | 87.867 | 4 | 0 |
| switch1 | host1 | 77.866 | 87.867 | 314 | 328 |
| switch1 | host2 | 77.866 | 87.867 | 358 | 283 |
| switch1 | mgmt | 77.866 | 87.867 | 97 | 65 |
| switch1 | peer-bond | 77.866 | 87.867 | 276 | 158 |
| switch2 | ether1 | 77.866 | 87.867 | 98 | 66 |
| switch2 | ether2 | 77.866 | 87.867 | 158 | 149 |
| switch2 | ether3 | 77.866 | 87.867 | 52 | 27 |
| switch2 | ether4 | 77.866 | 87.867 | 37 | 23 |
| switch2 | ether5 | 77.866 | 87.867 | 133 | 215 |
| switch2 | ether6 | 77.866 | 87.867 | 36 | 0 |
| switch2 | bridge | 77.866 | 87.867 | 4 | 0 |
| switch2 | host1 | 77.866 | 87.867 | 52 | 27 |
| switch2 | host2 | 77.866 | 87.867 | 37 | 23 |
| switch2 | mgmt | 77.866 | 87.867 | 98 | 66 |
| switch2 | peer-bond | 77.866 | 87.867 | 194 | 149 |

**ether6 loses every frame, 80 to 90 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 87.867 | 97.868 | 97 | 66 |
| switch1 | ether2 | 87.867 | 97.868 | 312 | 23 |
| switch1 | ether3 | 87.867 | 97.868 | 105 | 299 |
| switch1 | ether4 | 87.867 | 97.868 | 106 | 202 |
| switch1 | ether5 | 87.867 | 97.868 | 1 | 0 |
| switch1 | ether6 | 87.867 | 97.868 | 2 | 0 |
| switch1 | host1 | 87.867 | 97.868 | 105 | 299 |
| switch1 | host2 | 87.867 | 97.868 | 106 | 202 |
| switch1 | mgmt | 87.867 | 97.868 | 96 | 65 |
| switch1 | peer-bond | 87.867 | 97.868 | 314 | 23 |
| switch2 | ether1 | 87.867 | 97.868 | 95 | 64 |
| switch2 | ether2 | 87.867 | 97.868 | 23 | 312 |
| switch2 | ether3 | 87.867 | 97.868 | 297 | 106 |
| switch2 | ether4 | 87.867 | 97.868 | 201 | 106 |
| switch2 | ether5 | 87.867 | 97.868 | 289 | 288 |
| switch2 | host1 | 87.867 | 97.868 | 297 | 106 |
| switch2 | host2 | 87.867 | 97.868 | 201 | 106 |
| switch2 | mgmt | 87.867 | 97.868 | 95 | 64 |
| switch2 | peer-bond | 87.867 | 97.868 | 23 | 312 |

**ether6 loses every frame, 90 to 100 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 97.868 | 107.868 | 96 | 63 |
| switch1 | ether2 | 97.868 | 107.868 | 318 | 29 |
| switch1 | ether3 | 97.868 | 107.868 | 111 | 298 |
| switch1 | ether4 | 97.868 | 107.868 | 111 | 203 |
| switch1 | ether5 | 97.868 | 107.868 | 5 | 0 |
| switch1 | host1 | 97.868 | 107.868 | 111 | 298 |
| switch1 | host2 | 97.868 | 107.868 | 111 | 203 |
| switch1 | lo | 97.868 | 107.868 | 1 | 1 |
| switch1 | mgmt | 97.868 | 107.868 | 98 | 65 |
| switch1 | peer-bond | 97.868 | 107.868 | 318 | 29 |
| switch2 | ether1 | 97.868 | 107.869 | 95 | 66 |
| switch2 | ether2 | 97.868 | 107.869 | 29 | 318 |
| switch2 | ether3 | 97.868 | 107.869 | 303 | 106 |
| switch2 | ether4 | 97.868 | 107.869 | 208 | 106 |
| switch2 | ether5 | 97.868 | 107.869 | 294 | 289 |
| switch2 | host1 | 97.868 | 107.869 | 303 | 106 |
| switch2 | host2 | 97.868 | 107.869 | 208 | 106 |
| switch2 | lo | 97.868 | 107.869 | 1 | 1 |
| switch2 | mgmt | 97.868 | 107.869 | 97 | 68 |
| switch2 | peer-bond | 97.868 | 107.869 | 29 | 318 |

**ether6 loses every frame, 100 to 110 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 107.868 | 117.870 | 89 | 66 |
| switch1 | ether2 | 107.868 | 117.870 | 314 | 25 |
| switch1 | ether3 | 107.868 | 117.870 | 105 | 299 |
| switch1 | ether4 | 107.868 | 117.870 | 106 | 202 |
| switch1 | ether5 | 107.868 | 117.870 | 1 | 0 |
| switch1 | host1 | 107.868 | 117.870 | 105 | 299 |
| switch1 | host2 | 107.868 | 117.870 | 106 | 202 |
| switch1 | mgmt | 107.868 | 117.870 | 89 | 66 |
| switch1 | peer-bond | 107.868 | 117.870 | 314 | 25 |
| switch2 | ether1 | 107.869 | 117.870 | 88 | 64 |
| switch2 | ether2 | 107.869 | 117.870 | 25 | 314 |
| switch2 | ether3 | 107.869 | 117.870 | 297 | 106 |
| switch2 | ether4 | 107.869 | 117.870 | 201 | 106 |
| switch2 | ether5 | 107.869 | 117.870 | 289 | 288 |
| switch2 | ether6 | 107.869 | 117.870 | 1 | 0 |
| switch2 | host1 | 107.869 | 117.870 | 297 | 106 |
| switch2 | host2 | 107.869 | 117.870 | 201 | 106 |
| switch2 | mgmt | 107.869 | 117.870 | 88 | 64 |
| switch2 | peer-bond | 107.869 | 117.870 | 26 | 314 |

**ether6 loses every frame, 110 to 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 117.870 | 127.871 | 94 | 64 |
| switch1 | ether2 | 117.870 | 127.871 | 316 | 28 |
| switch1 | ether3 | 117.870 | 127.871 | 105 | 298 |
| switch1 | ether4 | 117.870 | 127.871 | 105 | 202 |
| switch1 | ether6 | 117.870 | 127.871 | 1 | 0 |
| switch1 | host1 | 117.870 | 127.871 | 105 | 298 |
| switch1 | host2 | 117.870 | 127.871 | 105 | 202 |
| switch1 | mgmt | 117.870 | 127.871 | 94 | 64 |
| switch1 | peer-bond | 117.870 | 127.871 | 317 | 28 |
| switch2 | ether1 | 117.870 | 127.871 | 94 | 64 |
| switch2 | ether2 | 117.870 | 127.871 | 28 | 316 |
| switch2 | ether3 | 117.870 | 127.871 | 300 | 109 |
| switch2 | ether4 | 117.870 | 127.871 | 202 | 107 |
| switch2 | ether5 | 117.870 | 127.871 | 290 | 290 |
| switch2 | host1 | 117.870 | 127.871 | 300 | 109 |
| switch2 | host2 | 117.870 | 127.871 | 202 | 107 |
| switch2 | mgmt | 117.870 | 127.871 | 94 | 64 |
| switch2 | peer-bond | 117.870 | 127.871 | 28 | 316 |

**ether6 loss cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 127.871 | 154.873 | 2038 | 1594 |
| switch1 | ether2 | 127.871 | 154.873 | 759 | 60 |
| switch1 | ether3 | 127.871 | 154.873 | 290 | 806 |
| switch1 | ether4 | 127.871 | 154.873 | 290 | 546 |
| switch1 | ether5 | 127.871 | 154.873 | 5 | 0 |
| switch1 | ether6 | 127.871 | 154.873 | 93 | 12 |
| switch1 | host1 | 127.871 | 154.873 | 290 | 806 |
| switch1 | host2 | 127.871 | 154.873 | 290 | 546 |
| switch1 | lo | 127.871 | 154.873 | 1 | 1 |
| switch1 | mgmt | 127.871 | 154.873 | 2040 | 1596 |
| switch1 | peer-bond | 127.871 | 154.873 | 852 | 72 |
| switch2 | ether1 | 127.871 | 154.874 | 2048 | 1596 |
| switch2 | ether2 | 127.871 | 154.874 | 60 | 759 |
| switch2 | ether3 | 127.871 | 154.874 | 811 | 287 |
| switch2 | ether4 | 127.871 | 154.874 | 551 | 287 |
| switch2 | ether5 | 127.871 | 154.874 | 785 | 780 |
| switch2 | ether6 | 127.871 | 154.874 | 12 | 93 |
| switch2 | host1 | 127.871 | 154.874 | 811 | 287 |
| switch2 | host2 | 127.871 | 154.874 | 551 | 287 |
| switch2 | lo | 127.871 | 154.874 | 1 | 1 |
| switch2 | mgmt | 127.871 | 154.874 | 2050 | 1598 |
| switch2 | peer-bond | 127.871 | 154.874 | 72 | 852 |

**Peer bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 154.873 | 157.873 | 32 | 19 |
| switch1 | ether2 | 154.873 | 157.873 | 28 | 0 |
| switch1 | ether3 | 154.873 | 157.873 | 31 | 89 |
| switch1 | ether4 | 154.873 | 157.873 | 31 | 59 |
| switch1 | ether6 | 154.873 | 157.873 | 67 | 8 |
| switch1 | host1 | 154.873 | 157.873 | 31 | 89 |
| switch1 | host2 | 154.873 | 157.873 | 31 | 59 |
| switch1 | mgmt | 154.873 | 157.873 | 32 | 19 |
| switch1 | peer-bond | 154.873 | 157.873 | 95 | 8 |
| switch2 | ether1 | 154.874 | 157.874 | 28 | 21 |
| switch2 | ether2 | 154.874 | 157.874 | 0 | 28 |
| switch2 | ether3 | 154.874 | 157.874 | 89 | 31 |
| switch2 | ether4 | 154.874 | 157.874 | 59 | 31 |
| switch2 | ether5 | 154.874 | 157.874 | 86 | 86 |
| switch2 | ether6 | 154.874 | 157.874 | 8 | 67 |
| switch2 | host1 | 154.874 | 157.874 | 89 | 31 |
| switch2 | host2 | 154.874 | 157.874 | 59 | 31 |
| switch2 | mgmt | 154.874 | 157.874 | 28 | 21 |
| switch2 | peer-bond | 154.874 | 157.874 | 8 | 95 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.627037 to 159.742 s, switch2 -0.575937 to 159.777 s | must\_not peer link down | fail | switch1, switch2 logged it<br>2026-12-26T13:07:52.273568+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:07:58.281630+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:04.282362+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:10.282783+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:16.293742+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:22.304593+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:28.314957+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:34.325370+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:40.326911+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:46.327676+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:52.328046+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T13:07:52.273568+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:07:58.281793+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:04.292704+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:10.302670+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:16.313771+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:22.314471+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:28.315419+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:34.315803+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:40.317385+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:46.317151+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T13:08:52.317724+00:00 switch2 bridge,warning "bridge" peer link down |
| Whole test | switch1 -0.627037 to 159.742 s, switch2 -0.575937 to 159.777 s | must\_not heartbeat timeout | fail | switch1, switch2 logged it<br>2026-12-26T13:07:52.271125+00:00 switch1 bridge,warning MLAG: remote heartbeat timeout<br>2026-12-26T13:07:52.271125+00:00 switch2 bridge,warning MLAG: remote heartbeat timeout |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.331 | test | peer-member-two-way-loss started in lab small-bonded-peer-link-production |
| -0.661 | state | lab state before the test, try 1: pass |
| -0.627 | switch1 log | script,info networka peer-member-two-way-loss start |
| -0.576 | switch2 log | script,info networka peer-member-two-way-loss start |
| -0.574 | switch log | marker 'networka peer-member-two-way-loss start' written on switch1, switch2 |
| -0.143 | state | check before the steps: pass |
| -0.143 | state | Both peers run RouterOS 7.26rc4. pass |
| -0.143 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.143 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.143 | state | Both peers use the LACP bond as their peer port. pass |
| -0.143 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| -0.143 | state | Both peer bond members forward on both peers. pass |
| -0.143 | state | watching MLAG state on switch1, switch2 |
| -0.143 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.142 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.118 | capture | started at host1:bond0 |
| -0.118 | capture | started at host1:eth1 |
| -0.118 | capture | started at host1:eth2 |
| -0.118 | capture | started at host1:via-switch2 |
| -0.118 | capture | started at host2:bond0 |
| -0.118 | capture | started at host2:eth1 |
| -0.068 | capture | started at host2:eth2 |
| -0.067 | capture | started at mac-move-host:bond0 |
| -0.067 | capture | started at mac-move-host:eth2 |
| -0.067 | capture | started at switch1:eth1 |
| -0.067 | capture | started at switch1:eth5 |
| -0.067 | capture | started at switch2:eth1 |
| -0.067 | capture | started at switch2:eth5 |
| -0.014 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.010 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.140 | quiet window | clean |
| 4.140 | step | Both peer bond members forwarding |
| 8.140 | step | ether6 loses every frame, 0 to 10 s |
| 8.146 | fault | applying the rule for switch1:eth5 on switch1:eth5, switch2:eth5 |
| 8.155 | fault | read back the rule for switch1:eth5 |
| 8.203 | host1-to-mac-move-host | Diagnostic only: 466 pings recorded lost (configured interval 100 ms), observed outage bounds 76.72 to 76.929 s, request absent at destination; lost requests seen at host1:eth1 466 of 466, host1:eth2 0 of 466, host2:eth1 290 of 466, host2:eth2 0 of 466, mac-move-host:eth2 0 of 466, switch1:eth1 0 of 466, switch1:eth5 0 of 466 |
| 8.203 | mac-move-host-to-host1 | Diagnostic only: 693 pings recorded lost (configured interval 100 ms), observed outage bounds 76.704 to 76.912 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 50 of 693, host1:eth2 116 of 693, host2:eth1 0 of 693, host2:eth2 0 of 693, mac-move-host:eth2 693 of 693, switch1:eth1 50 of 693, switch1:eth5 0 of 693; lost replies seen at host1:eth1 166 of 693, host1:eth2 0 of 693, host2:eth1 41 of 693, host2:eth2 0 of 693, mac-move-host:eth2 0 of 693, switch1:eth1 0 of 693, switch1:eth5 0 of 693 |
| 18.248 | state | ether6 loses every frame, 0 to 10 s pass |
| 18.248 | step | ether6 loses every frame, 10 to 20 s |
| 20.045 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 20.045 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 20.048 | switch2 log | bridge,warning "bridge" peer link down |
| 20.048 | switch1 log | bridge,warning "bridge" peer link down |
| 20.171 | host1-via-switch2-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, mac-move-host:eth2 0 of 1, switch1:eth1 0 of 1, switch1:eth5 0 of 1 |
| 20.860 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 20.860 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 21.055 | switch2 log | bridge,info "bridge" peer link up |
| 21.055 | switch1 log | bridge,info "bridge" peer link up |
| 26.056 | switch1 log | bridge,warning "bridge" peer link down |
| 26.056 | switch2 log | bridge,warning "bridge" peer link down |
| 27.055 | switch1 log | bridge,info "bridge" peer link up |
| 27.066 | switch2 log | bridge,info "bridge" peer link up |
| 28.249 | step | ether6 loses every frame, 20 to 30 s |
| 32.056 | switch1 log | bridge,warning "bridge" peer link down |
| 32.067 | switch2 log | bridge,warning "bridge" peer link down |
| 33.056 | switch1 log | bridge,info "bridge" peer link up |
| 33.076 | switch2 log | bridge,info "bridge" peer link up |
| 38.057 | switch1 log | bridge,warning "bridge" peer link down |
| 38.077 | switch2 log | bridge,warning "bridge" peer link down |
| 38.249 | step | ether6 loses every frame, 30 to 40 s |
| 39.067 | switch1 log | bridge,info "bridge" peer link up |
| 39.087 | switch2 log | bridge,info "bridge" peer link up |
| 44.068 | switch1 log | bridge,warning "bridge" peer link down |
| 44.088 | switch2 log | bridge,warning "bridge" peer link down |
| 45.078 | switch1 log | bridge,info "bridge" peer link up |
| 45.088 | switch2 log | bridge,info "bridge" peer link up |
| 48.249 | step | ether6 loses every frame, 40 to 50 s |
| 50.079 | switch1 log | bridge,warning "bridge" peer link down |
| 50.089 | switch2 log | bridge,warning "bridge" peer link down |
| 51.088 | switch1 log | bridge,info "bridge" peer link up |
| 51.093 | switch2 log | bridge,info "bridge" peer link up |
| 56.089 | switch1 log | bridge,warning "bridge" peer link down |
| 56.090 | switch2 log | bridge,warning "bridge" peer link down |
| 57.089 | switch2 log | bridge,info "bridge" peer link up |
| 57.098 | switch1 log | bridge,info "bridge" peer link up |
| 58.249 | step | ether6 loses every frame, 50 to 60 s |
| 62.090 | switch2 log | bridge,warning "bridge" peer link down |
| 62.099 | switch1 log | bridge,warning "bridge" peer link down |
| 63.092 | switch2 log | bridge,info "bridge" peer link up |
| 63.099 | switch1 log | bridge,info "bridge" peer link up |
| 68.092 | switch2 log | bridge,warning "bridge" peer link down |
| 68.101 | switch1 log | bridge,warning "bridge" peer link down |
| 68.250 | step | ether6 loses every frame, 60 to 70 s |
| 69.090 | switch2 log | bridge,info "bridge" peer link up |
| 69.100 | switch1 log | bridge,info "bridge" peer link up |
| 74.091 | switch2 log | bridge,warning "bridge" peer link down |
| 74.102 | switch1 log | bridge,warning "bridge" peer link down |
| 75.091 | switch2 log | bridge,info "bridge" peer link up |
| 75.101 | switch1 log | bridge,info "bridge" peer link up |
| 78.250 | step | ether6 loses every frame, 70 to 80 s |
| 80.092 | switch2 log | bridge,warning "bridge" peer link down |
| 80.102 | switch1 log | bridge,warning "bridge" peer link down |
| 81.091 | switch2 log | bridge,info "bridge" peer link up |
| 81.101 | switch1 log | bridge,info "bridge" peer link up |
| 85.102 | switch1 log | bridge,info "bridge" peer connected |
| 85.102 | switch2 log | bridge,info "bridge" peer connected |
| 85.102 | switch2 log | bridge,info "bridge" peer becomes secondary 02:00:00:11:01:01 |
| 85.103 | switch1 log | bridge,info "bridge" peer becomes primary 02:00:00:11:01:01 |
| 85.115 | mac-move-host-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 1.32 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, mac-move-host:eth2 2 of 2, switch1:eth1 0 of 2, switch1:eth5 0 of 2 |
| 85.131 | host1-to-mac-move-host | Diagnostic only: 7 pings recorded lost (configured interval 100 ms), observed outage bounds 0.625024 to 0.831027 s, late reply, reply absent at source; lost requests seen at host1:eth1 7 of 7, host1:eth2 0 of 7, host2:eth1 0 of 7, host2:eth2 0 of 7, mac-move-host:eth2 7 of 7, switch1:eth1 7 of 7, switch1:eth5 0 of 7; lost replies seen at host1:eth1 0 of 7, host1:eth2 5 of 7, host2:eth1 0 of 7, host2:eth2 0 of 7, mac-move-host:eth2 7 of 7, switch1:eth1 0 of 7, switch1:eth5 0 of 7 |
| 85.171 | host2-to-mac-move-host | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 0 of 4, host1:eth2 0 of 4, host2:eth1 4 of 4, host2:eth2 0 of 4, mac-move-host:eth2 4 of 4, switch1:eth1 4 of 4, switch1:eth5 0 of 4; lost replies seen at host1:eth1 0 of 4, host1:eth2 0 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, mac-move-host:eth2 4 of 4, switch1:eth1 0 of 4, switch1:eth5 0 of 4 |
| 85.275 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, mac-move-host:eth2 0 of 3, switch1:eth1 0 of 3, switch1:eth5 0 of 3 |
| 85.866 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 85.867 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 88.250 | step | ether6 loses every frame, 80 to 90 s |
| 98.251 | step | ether6 loses every frame, 90 to 100 s |
| 108.251 | step | ether6 loses every frame, 100 to 110 s |
| 118.251 | step | ether6 loses every frame, 110 to 120 s |
| 128.419 | state | ether6 loses every frame, 110 to 120 s pass |
| 128.419 | step | ether6 loss cleared |
| 128.436 | fault | removed the rule for switch1:eth5, 1174 packets dropped |
| 128.859 | recovery | full lab state after clearing the rule is fail |
| 129.478 | recovery | full lab state after clearing the rule is fail |
| 130.120 | recovery | full lab state after clearing the rule is fail |
| 130.741 | recovery | full lab state after clearing the rule is fail |
| 131.378 | recovery | full lab state after clearing the rule is fail |
| 131.992 | recovery | full lab state after clearing the rule is fail |
| 132.621 | recovery | full lab state after clearing the rule is fail |
| 133.248 | recovery | full lab state after clearing the rule is fail |
| 133.879 | recovery | full lab state after clearing the rule is fail |
| 134.510 | recovery | full lab state after clearing the rule is fail |
| 135.140 | recovery | full lab state after clearing the rule is fail |
| 135.750 | recovery | full lab state after clearing the rule is fail |
| 136.375 | recovery | full lab state after clearing the rule is fail |
| 137.004 | recovery | full lab state after clearing the rule is fail |
| 137.637 | recovery | full lab state after clearing the rule is fail |
| 138.275 | recovery | full lab state after clearing the rule is fail |
| 138.907 | recovery | full lab state after clearing the rule is fail |
| 139.539 | recovery | full lab state after clearing the rule is fail |
| 140.168 | recovery | full lab state after clearing the rule is fail |
| 140.789 | recovery | full lab state after clearing the rule is fail |
| 141.407 | recovery | full lab state after clearing the rule is fail |
| 142.053 | recovery | full lab state after clearing the rule is fail |
| 142.686 | recovery | full lab state after clearing the rule is fail |
| 143.291 | recovery | full lab state after clearing the rule is fail |
| 143.912 | recovery | full lab state after clearing the rule is fail |
| 144.542 | recovery | full lab state after clearing the rule is fail |
| 145.159 | recovery | full lab state after clearing the rule is fail |
| 145.804 | recovery | full lab state after clearing the rule is fail |
| 146.427 | recovery | full lab state after clearing the rule is fail |
| 147.073 | recovery | full lab state after clearing the rule is fail |
| 147.687 | recovery | full lab state after clearing the rule is fail |
| 148.303 | recovery | full lab state after clearing the rule is fail |
| 148.939 | recovery | full lab state after clearing the rule is fail |
| 149.561 | recovery | full lab state after clearing the rule is fail |
| 150.190 | recovery | full lab state after clearing the rule is pass |
| 155.190 | step | Peer bond recovery |
| 158.191 | state | MLAG-state sampling stopped |
| 158.191 | steps | last step ended |
| 159.202 | state | check after the steps: pass |
| 159.202 | state | Both peers run RouterOS 7.26rc4. pass |
| 159.202 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 159.202 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 159.202 | state | Both peers use the LACP bond as their peer port. pass |
| 159.202 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| 159.202 | state | Both peer bond members forward on both peers. pass |
| 159.202 | streams | measurement ended; captures wait for final replies |
| 159.715 | stopped | captures and streams stopped |
| 159.742 | switch1 log | script,info networka peer-member-two-way-loss end |
| 159.777 | switch2 log | script,info networka peer-member-two-way-loss end |
| 159.781 | switch log | marker 'networka peer-member-two-way-loss end' written on switch1, switch2 |
