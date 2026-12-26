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
| ether6 loses every frame, 0 to 10 s | host1:bond0 → mac-move-host:bond0 | 4 s | 778 at one ping every 100 ms | 83.9066 to 84.111 s | fail |
| ether6 loses every frame, 0 to 10 s | mac-move-host:bond0 → host1:bond0 | 4 s | 347 at one ping every 100 ms | 65.176 to 84.0466 s | fail |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → mac-move-host:bond0 | 4 s | 778 at one ping every 100 ms | 83.9066 to 84.111 s | fail |
| ether6 loses every frame, 10 to 20 s | mac-move-host:bond0 → host1:bond0 | 4 s | 347 at one ping every 100 ms | 65.176 to 84.0466 s | fail |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → mac-move-host:bond0 | 4 s | 778 at one ping every 100 ms | 83.9066 to 84.111 s | fail |
| ether6 loses every frame, 20 to 30 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 347 pings recorded lost, 70 sent in this step (configured interval 100 ms) | 65.176 to 84.0466 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → mac-move-host:bond0 | 4 s | 778 at one ping every 100 ms | 83.9066 to 84.111 s | fail |
| ether6 loses every frame, 30 to 40 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 347 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 65.176 to 84.0466 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → mac-move-host:bond0 | 4 s | 778 at one ping every 100 ms | 83.9066 to 84.111 s | fail |
| ether6 loses every frame, 40 to 50 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 347 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 65.176 to 84.0466 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → mac-move-host:bond0 | 4 s | 778 at one ping every 100 ms | 83.9066 to 84.111 s | fail |
| ether6 loses every frame, 50 to 60 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 347 pings recorded lost, 34 sent in this step (configured interval 100 ms) | 65.176 to 84.0466 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → mac-move-host:bond0 | 4 s | 778 at one ping every 100 ms | 83.9066 to 84.111 s | fail |
| ether6 loses every frame, 60 to 70 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 347 pings recorded lost, 50 sent in this step (configured interval 100 ms) | 65.176 to 84.0466 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → mac-move-host:bond0 | 4 s | 778 at one ping every 100 ms | 83.9066 to 84.111 s | fail |
| ether6 loses every frame, 70 to 80 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 0 pings recorded lost, 0 sent in this step (configured interval 100 ms) | error | error. No sender pings were captured in this step. |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → mac-move-host:bond0 | 4 s | 778 at one ping every 100 ms | 83.9066 to 84.111 s | fail |
| ether6 loses every frame, 80 to 90 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 0 pings recorded lost, 59 sent in this step (configured interval 100 ms) | error | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 90 to 100 s | host1:bond0 → mac-move-host:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 90 to 100 s | mac-move-host:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 90 to 100 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 100 to 110 s | host1:bond0 → mac-move-host:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 100 to 110 s | mac-move-host:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 100 to 110 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 110 to 120 s | host1:bond0 → mac-move-host:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 110 to 120 s | mac-move-host:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 110 to 120 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loss cleared | host1:bond0 → mac-move-host:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loss cleared | mac-move-host:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loss cleared | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**ether6 loses every frame, 0 to 10 s state** · pass
- ether6 keeps carrier and MLAG stays connected on both peers. · pass

**ether6 loses every frame, 110 to 120 s state** · pass
- ether6 keeps carrier, is out of the peer bond on both peers, ether2 forwards and MLAG stays connected. · pass

**quiet window** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 316 frames (157 from 52:54:00:86:b3:01, 159 from 52:54:00:a9:d1:01), most in 10 s: 67, from 91.2402 s (ether6 loses every frame, 80 to 90 s), most in 1 s: 27 · pass.
- switch2:eth1 · 316 frames (157 from 52:54:00:86:b3:01, 159 from 52:54:00:a9:d1:01), most in 10 s: 67, from 91.2402 s (ether6 loses every frame, 80 to 90 s), most in 1 s: 27 · pass.
- switch1:eth5 · 184 frames (44 from 52:54:00:86:b3:01, 140 from 52:54:00:a9:d1:01), most in 10 s: 48, from 152.266 s (ether6 loss cleared), most in 1 s: 12 · pass.
- switch2:eth5 · 184 frames (44 from 52:54:00:86:b3:01, 140 from 52:54:00:a9:d1:01), most in 10 s: 48, from 152.266 s (ether6 loss cleared), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 160 samples, 0 unreachable, longest interval 1.00019 s.
- switch2 · 160 samples, 0 unreachable, longest interval 1.00029 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.174 | 3.827 | 222 | 151 |
| switch1 | ether2 | -0.174 | 3.827 | 7 | 5 |
| switch1 | ether3 | -0.174 | 3.827 | 50 | 121 |
| switch1 | ether4 | -0.174 | 3.827 | 52 | 45 |
| switch1 | ether5 | -0.174 | 3.827 | 10 | 0 |
| switch1 | ether6 | -0.174 | 3.827 | 95 | 20 |
| switch1 | host1 | -0.174 | 3.827 | 50 | 121 |
| switch1 | host2 | -0.174 | 3.827 | 52 | 45 |
| switch1 | lo | -0.174 | 3.827 | 1 | 1 |
| switch1 | mgmt | -0.174 | 3.827 | 224 | 151 |
| switch1 | peer-bond | -0.174 | 3.827 | 102 | 25 |
| switch2 | ether1 | -0.173 | 3.827 | 225 | 154 |
| switch2 | ether2 | -0.173 | 3.827 | 5 | 7 |
| switch2 | ether3 | -0.173 | 3.827 | 89 | 7 |
| switch2 | ether4 | -0.173 | 3.827 | 13 | 8 |
| switch2 | ether5 | -0.173 | 3.827 | 83 | 76 |
| switch2 | ether6 | -0.173 | 3.827 | 20 | 95 |
| switch2 | host1 | -0.173 | 3.827 | 89 | 7 |
| switch2 | host2 | -0.173 | 3.827 | 13 | 8 |
| switch2 | lo | -0.173 | 3.827 | 1 | 1 |
| switch2 | mgmt | -0.173 | 3.827 | 227 | 154 |
| switch2 | peer-bond | -0.173 | 3.827 | 25 | 102 |

**Both peer bond members forwarding**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.827 | 7.827 | 35 | 25 |
| switch1 | ether2 | 3.827 | 7.827 | 1 | 1 |
| switch1 | ether3 | 3.827 | 7.827 | 43 | 121 |
| switch1 | ether4 | 3.827 | 7.827 | 43 | 43 |
| switch1 | ether5 | 3.827 | 7.827 | 3 | 0 |
| switch1 | ether6 | 3.827 | 7.827 | 89 | 10 |
| switch1 | host1 | 3.827 | 7.827 | 43 | 121 |
| switch1 | host2 | 3.827 | 7.827 | 43 | 43 |
| switch1 | mgmt | 3.827 | 7.827 | 35 | 25 |
| switch1 | peer-bond | 3.827 | 7.827 | 90 | 11 |
| switch2 | ether1 | 3.827 | 7.827 | 28 | 21 |
| switch2 | ether3 | 3.827 | 7.827 | 62 | 4 |
| switch2 | ether4 | 3.827 | 7.827 | 3 | 3 |
| switch2 | ether5 | 3.827 | 7.827 | 60 | 59 |
| switch2 | ether6 | 3.827 | 7.827 | 8 | 67 |
| switch2 | host1 | 3.827 | 7.827 | 84 | 5 |
| switch2 | host2 | 3.827 | 7.827 | 5 | 4 |
| switch2 | mgmt | 3.827 | 7.827 | 38 | 28 |
| switch2 | peer-bond | 3.827 | 7.827 | 11 | 90 |

**ether6 loses every frame, 0 to 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.827 | 17.828 | 94 | 65 |
| switch1 | ether3 | 7.827 | 17.828 | 105 | 298 |
| switch1 | ether4 | 7.827 | 17.828 | 105 | 106 |
| switch1 | ether6 | 7.827 | 17.828 | 230 | 19 |
| switch1 | host1 | 7.827 | 17.828 | 105 | 298 |
| switch1 | host2 | 7.827 | 17.828 | 105 | 106 |
| switch1 | mgmt | 7.827 | 17.828 | 94 | 64 |
| switch1 | peer-bond | 7.827 | 17.828 | 230 | 19 |
| switch2 | ether1 | 7.827 | 17.828 | 101 | 74 |
| switch2 | ether2 | 7.827 | 17.828 | 1 | 1 |
| switch2 | ether3 | 7.827 | 17.828 | 130 | 11 |
| switch2 | ether4 | 7.827 | 17.828 | 12 | 11 |
| switch2 | ether5 | 7.827 | 17.828 | 25 | 119 |
| switch2 | ether6 | 7.827 | 17.828 | 21 | 26 |
| switch2 | host1 | 7.827 | 17.828 | 108 | 10 |
| switch2 | host2 | 7.827 | 17.828 | 10 | 10 |
| switch2 | mgmt | 7.827 | 17.828 | 91 | 66 |
| switch2 | peer-bond | 7.827 | 17.828 | 19 | 4 |

**ether6 loses every frame, 10 to 20 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.828 | 27.829 | 105 | 78 |
| switch1 | ether2 | 17.828 | 27.829 | 2 | 2 |
| switch1 | ether3 | 17.828 | 27.829 | 108 | 240 |
| switch1 | ether4 | 17.828 | 27.829 | 175 | 108 |
| switch1 | ether5 | 17.828 | 27.829 | 70 | 0 |
| switch1 | ether6 | 17.828 | 27.829 | 170 | 18 |
| switch1 | bridge | 17.828 | 27.829 | 4 | 0 |
| switch1 | host1 | 17.828 | 27.829 | 108 | 240 |
| switch1 | host2 | 17.828 | 27.829 | 175 | 108 |
| switch1 | mgmt | 17.828 | 27.829 | 104 | 77 |
| switch1 | peer-bond | 17.828 | 27.829 | 172 | 20 |
| switch2 | ether1 | 17.828 | 27.829 | 110 | 83 |
| switch2 | ether2 | 17.828 | 27.829 | 2 | 2 |
| switch2 | ether3 | 17.828 | 27.829 | 46 | 10 |
| switch2 | ether4 | 17.828 | 27.829 | 11 | 10 |
| switch2 | ether5 | 17.828 | 27.829 | 1 | 97 |
| switch2 | ether6 | 17.828 | 27.829 | 18 | 0 |
| switch2 | bridge | 17.828 | 27.829 | 4 | 0 |
| switch2 | host1 | 17.828 | 27.829 | 46 | 10 |
| switch2 | host2 | 17.828 | 27.829 | 11 | 10 |
| switch2 | mgmt | 17.828 | 27.829 | 109 | 82 |
| switch2 | peer-bond | 17.828 | 27.829 | 20 | 2 |

**ether6 loses every frame, 20 to 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 27.829 | 37.830 | 101 | 70 |
| switch1 | ether2 | 27.829 | 37.830 | 4 | 0 |
| switch1 | ether3 | 27.829 | 37.830 | 130 | 196 |
| switch1 | ether4 | 27.829 | 37.830 | 199 | 105 |
| switch1 | ether5 | 27.829 | 37.830 | 93 | 0 |
| switch1 | ether6 | 27.829 | 37.830 | 114 | 29 |
| switch1 | bridge | 27.829 | 37.830 | 2 | 0 |
| switch1 | host1 | 27.829 | 37.830 | 130 | 196 |
| switch1 | host2 | 27.829 | 37.830 | 199 | 105 |
| switch1 | lo | 27.829 | 37.830 | 1 | 1 |
| switch1 | mgmt | 27.829 | 37.830 | 103 | 72 |
| switch1 | peer-bond | 27.829 | 37.830 | 118 | 29 |
| switch2 | ether1 | 27.829 | 37.830 | 95 | 66 |
| switch2 | ether2 | 27.829 | 37.830 | 0 | 4 |
| switch2 | ether3 | 27.829 | 37.830 | 9 | 9 |
| switch2 | ether4 | 27.829 | 37.830 | 9 | 9 |
| switch2 | ether5 | 27.829 | 37.830 | 9 | 83 |
| switch2 | ether6 | 27.829 | 37.830 | 29 | 0 |
| switch2 | bridge | 27.829 | 37.830 | 2 | 0 |
| switch2 | host1 | 27.829 | 37.830 | 9 | 9 |
| switch2 | host2 | 27.829 | 37.830 | 9 | 9 |
| switch2 | lo | 27.829 | 37.830 | 1 | 1 |
| switch2 | mgmt | 27.829 | 37.830 | 97 | 68 |
| switch2 | peer-bond | 27.829 | 37.830 | 29 | 4 |

**ether6 loses every frame, 30 to 40 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.830 | 47.831 | 91 | 68 |
| switch1 | ether3 | 37.830 | 47.831 | 115 | 212 |
| switch1 | ether4 | 37.830 | 47.831 | 210 | 107 |
| switch1 | ether5 | 37.830 | 47.831 | 104 | 0 |
| switch1 | ether6 | 37.830 | 47.831 | 133 | 19 |
| switch1 | bridge | 37.830 | 47.831 | 4 | 0 |
| switch1 | host1 | 37.830 | 47.831 | 115 | 212 |
| switch1 | host2 | 37.830 | 47.831 | 210 | 107 |
| switch1 | mgmt | 37.830 | 47.831 | 91 | 68 |
| switch1 | peer-bond | 37.830 | 47.831 | 133 | 19 |
| switch2 | ether1 | 37.830 | 47.831 | 99 | 69 |
| switch2 | ether3 | 37.830 | 47.831 | 9 | 10 |
| switch2 | ether4 | 37.830 | 47.831 | 9 | 10 |
| switch2 | ether5 | 37.830 | 47.831 | 0 | 9 |
| switch2 | ether6 | 37.830 | 47.831 | 19 | 0 |
| switch2 | bridge | 37.830 | 47.831 | 4 | 0 |
| switch2 | host1 | 37.830 | 47.831 | 9 | 10 |
| switch2 | host2 | 37.830 | 47.831 | 9 | 10 |
| switch2 | mgmt | 37.830 | 47.831 | 99 | 69 |
| switch2 | peer-bond | 37.830 | 47.831 | 19 | 0 |

**ether6 loses every frame, 40 to 50 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.831 | 57.832 | 100 | 68 |
| switch1 | ether2 | 47.831 | 57.832 | 2 | 2 |
| switch1 | ether3 | 47.831 | 57.832 | 119 | 215 |
| switch1 | ether4 | 47.831 | 57.832 | 217 | 109 |
| switch1 | ether5 | 47.831 | 57.832 | 111 | 0 |
| switch1 | ether6 | 47.831 | 57.832 | 138 | 21 |
| switch1 | bridge | 47.831 | 57.832 | 3 | 0 |
| switch1 | host1 | 47.831 | 57.832 | 119 | 215 |
| switch1 | host2 | 47.831 | 57.832 | 217 | 109 |
| switch1 | mgmt | 47.831 | 57.832 | 99 | 67 |
| switch1 | peer-bond | 47.831 | 57.832 | 140 | 23 |
| switch2 | ether1 | 47.831 | 57.832 | 96 | 65 |
| switch2 | ether2 | 47.831 | 57.832 | 2 | 2 |
| switch2 | ether3 | 47.831 | 57.832 | 9 | 10 |
| switch2 | ether4 | 47.831 | 57.832 | 9 | 10 |
| switch2 | ether5 | 47.831 | 57.832 | 1 | 11 |
| switch2 | ether6 | 47.831 | 57.832 | 21 | 0 |
| switch2 | bridge | 47.831 | 57.832 | 4 | 0 |
| switch2 | host1 | 47.831 | 57.832 | 9 | 10 |
| switch2 | host2 | 47.831 | 57.832 | 9 | 10 |
| switch2 | mgmt | 47.831 | 57.832 | 96 | 65 |
| switch2 | peer-bond | 47.831 | 57.832 | 23 | 2 |

**ether6 loses every frame, 50 to 60 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 57.832 | 67.833 | 90 | 63 |
| switch1 | ether2 | 57.832 | 67.833 | 1 | 0 |
| switch1 | ether3 | 57.832 | 67.833 | 149 | 243 |
| switch1 | ether4 | 57.832 | 67.833 | 241 | 105 |
| switch1 | ether5 | 57.832 | 67.833 | 136 | 0 |
| switch1 | ether6 | 57.832 | 67.833 | 164 | 49 |
| switch1 | bridge | 57.832 | 67.833 | 3 | 0 |
| switch1 | host1 | 57.832 | 67.833 | 149 | 243 |
| switch1 | host2 | 57.832 | 67.833 | 241 | 105 |
| switch1 | lo | 57.832 | 67.833 | 1 | 1 |
| switch1 | mgmt | 57.832 | 67.833 | 92 | 64 |
| switch1 | peer-bond | 57.832 | 67.833 | 165 | 49 |
| switch2 | ether1 | 57.832 | 67.833 | 93 | 67 |
| switch2 | ether2 | 57.832 | 67.833 | 0 | 1 |
| switch2 | ether3 | 57.832 | 67.833 | 9 | 9 |
| switch2 | ether4 | 57.832 | 67.833 | 9 | 9 |
| switch2 | ether5 | 57.832 | 67.833 | 6 | 39 |
| switch2 | ether6 | 57.832 | 67.833 | 49 | 0 |
| switch2 | bridge | 57.832 | 67.833 | 2 | 0 |
| switch2 | host1 | 57.832 | 67.833 | 9 | 9 |
| switch2 | host2 | 57.832 | 67.833 | 9 | 9 |
| switch2 | lo | 57.832 | 67.833 | 1 | 1 |
| switch2 | mgmt | 57.832 | 67.833 | 95 | 69 |
| switch2 | peer-bond | 57.832 | 67.833 | 49 | 1 |

**ether6 loses every frame, 60 to 70 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 67.833 | 77.834 | 92 | 64 |
| switch1 | ether3 | 67.833 | 77.834 | 166 | 263 |
| switch1 | ether4 | 67.833 | 77.834 | 241 | 106 |
| switch1 | ether5 | 67.833 | 77.834 | 136 | 0 |
| switch1 | ether6 | 67.833 | 77.834 | 183 | 71 |
| switch1 | bridge | 67.833 | 77.834 | 4 | 0 |
| switch1 | host1 | 67.833 | 77.834 | 166 | 263 |
| switch1 | host2 | 67.833 | 77.834 | 241 | 106 |
| switch1 | mgmt | 67.833 | 77.834 | 92 | 64 |
| switch1 | peer-bond | 67.833 | 77.834 | 183 | 71 |
| switch2 | ether1 | 67.833 | 77.834 | 93 | 67 |
| switch2 | ether3 | 67.833 | 77.834 | 9 | 10 |
| switch2 | ether4 | 67.833 | 77.834 | 9 | 10 |
| switch2 | ether5 | 67.833 | 77.834 | 0 | 61 |
| switch2 | ether6 | 67.833 | 77.834 | 71 | 0 |
| switch2 | bridge | 67.833 | 77.834 | 4 | 0 |
| switch2 | host1 | 67.833 | 77.834 | 9 | 10 |
| switch2 | host2 | 67.833 | 77.834 | 9 | 10 |
| switch2 | mgmt | 67.833 | 77.834 | 92 | 66 |
| switch2 | peer-bond | 67.833 | 77.834 | 71 | 0 |

**ether6 loses every frame, 70 to 80 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 77.834 | 87.834 | 101 | 70 |
| switch1 | ether2 | 77.834 | 87.834 | 1 | 1 |
| switch1 | ether3 | 77.834 | 87.834 | 115 | 211 |
| switch1 | ether4 | 77.834 | 87.834 | 213 | 106 |
| switch1 | ether5 | 77.834 | 87.834 | 107 | 0 |
| switch1 | ether6 | 77.834 | 87.834 | 136 | 21 |
| switch1 | bridge | 77.834 | 87.834 | 3 | 0 |
| switch1 | host1 | 77.834 | 87.834 | 115 | 211 |
| switch1 | host2 | 77.834 | 87.834 | 213 | 106 |
| switch1 | mgmt | 77.834 | 87.834 | 100 | 69 |
| switch1 | peer-bond | 77.834 | 87.834 | 137 | 22 |
| switch2 | ether1 | 77.834 | 87.835 | 97 | 68 |
| switch2 | ether2 | 77.834 | 87.835 | 1 | 1 |
| switch2 | ether3 | 77.834 | 87.835 | 9 | 9 |
| switch2 | ether4 | 77.834 | 87.835 | 9 | 9 |
| switch2 | ether5 | 77.834 | 87.835 | 0 | 9 |
| switch2 | ether6 | 77.834 | 87.835 | 21 | 0 |
| switch2 | bridge | 77.834 | 87.835 | 3 | 0 |
| switch2 | host1 | 77.834 | 87.835 | 9 | 9 |
| switch2 | host2 | 77.834 | 87.835 | 9 | 9 |
| switch2 | mgmt | 77.834 | 87.835 | 97 | 67 |
| switch2 | peer-bond | 77.834 | 87.835 | 22 | 1 |

**ether6 loses every frame, 80 to 90 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 87.834 | 97.835 | 96 | 66 |
| switch1 | ether2 | 87.834 | 97.835 | 153 | 35 |
| switch1 | ether3 | 87.834 | 97.835 | 115 | 264 |
| switch1 | ether4 | 87.834 | 97.835 | 148 | 107 |
| switch1 | ether5 | 87.834 | 97.835 | 42 | 0 |
| switch1 | ether6 | 87.834 | 97.835 | 47 | 3 |
| switch1 | bridge | 87.834 | 97.835 | 3 | 0 |
| switch1 | host1 | 87.834 | 97.835 | 115 | 264 |
| switch1 | host2 | 87.834 | 97.835 | 148 | 107 |
| switch1 | lo | 87.834 | 97.835 | 1 | 1 |
| switch1 | mgmt | 87.834 | 97.835 | 98 | 68 |
| switch1 | peer-bond | 87.834 | 97.835 | 200 | 38 |
| switch2 | ether1 | 87.835 | 97.836 | 95 | 66 |
| switch2 | ether2 | 87.835 | 97.836 | 35 | 153 |
| switch2 | ether3 | 87.835 | 97.836 | 124 | 13 |
| switch2 | ether4 | 87.835 | 97.836 | 11 | 11 |
| switch2 | ether5 | 87.835 | 97.836 | 128 | 118 |
| switch2 | ether6 | 87.835 | 97.836 | 3 | 0 |
| switch2 | bridge | 87.835 | 97.836 | 3 | 0 |
| switch2 | host1 | 87.835 | 97.836 | 124 | 13 |
| switch2 | host2 | 87.835 | 97.836 | 11 | 11 |
| switch2 | lo | 87.835 | 97.836 | 1 | 1 |
| switch2 | mgmt | 87.835 | 97.836 | 97 | 68 |
| switch2 | peer-bond | 87.835 | 97.836 | 38 | 153 |

**ether6 loses every frame, 90 to 100 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 97.835 | 107.836 | 94 | 65 |
| switch1 | ether2 | 97.835 | 107.836 | 215 | 23 |
| switch1 | ether3 | 97.835 | 107.836 | 105 | 298 |
| switch1 | ether4 | 97.835 | 107.836 | 105 | 106 |
| switch1 | host1 | 97.835 | 107.836 | 105 | 298 |
| switch1 | host2 | 97.835 | 107.836 | 105 | 106 |
| switch1 | mgmt | 97.835 | 107.836 | 94 | 65 |
| switch1 | peer-bond | 97.835 | 107.836 | 215 | 23 |
| switch2 | ether1 | 97.836 | 107.837 | 96 | 69 |
| switch2 | ether2 | 97.836 | 107.837 | 23 | 215 |
| switch2 | ether3 | 97.836 | 107.837 | 201 | 10 |
| switch2 | ether4 | 97.836 | 107.837 | 9 | 10 |
| switch2 | ether5 | 97.836 | 107.837 | 192 | 192 |
| switch2 | host1 | 97.836 | 107.837 | 201 | 10 |
| switch2 | host2 | 97.836 | 107.837 | 9 | 10 |
| switch2 | mgmt | 97.836 | 107.837 | 96 | 69 |
| switch2 | peer-bond | 97.836 | 107.837 | 23 | 215 |

**ether6 loses every frame, 100 to 110 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 107.836 | 117.837 | 89 | 65 |
| switch1 | ether2 | 107.836 | 117.837 | 217 | 25 |
| switch1 | ether3 | 107.836 | 117.837 | 105 | 298 |
| switch1 | ether4 | 107.836 | 117.837 | 106 | 105 |
| switch1 | ether5 | 107.836 | 117.837 | 2 | 0 |
| switch1 | host1 | 107.836 | 117.837 | 105 | 298 |
| switch1 | host2 | 107.836 | 117.837 | 106 | 105 |
| switch1 | mgmt | 107.836 | 117.837 | 89 | 65 |
| switch1 | peer-bond | 107.836 | 117.837 | 217 | 25 |
| switch2 | ether1 | 107.837 | 117.838 | 89 | 67 |
| switch2 | ether2 | 107.837 | 117.838 | 25 | 217 |
| switch2 | ether3 | 107.837 | 117.838 | 203 | 10 |
| switch2 | ether4 | 107.837 | 117.838 | 11 | 10 |
| switch2 | ether5 | 107.837 | 117.838 | 193 | 193 |
| switch2 | host1 | 107.837 | 117.838 | 203 | 10 |
| switch2 | host2 | 107.837 | 117.838 | 11 | 10 |
| switch2 | mgmt | 107.837 | 117.838 | 89 | 67 |
| switch2 | peer-bond | 107.837 | 117.838 | 25 | 217 |

**ether6 loses every frame, 110 to 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 117.837 | 127.838 | 92 | 62 |
| switch1 | ether2 | 117.837 | 127.838 | 224 | 30 |
| switch1 | ether3 | 117.837 | 127.838 | 112 | 300 |
| switch1 | ether4 | 117.837 | 127.838 | 111 | 108 |
| switch1 | ether5 | 117.837 | 127.838 | 6 | 0 |
| switch1 | ether6 | 117.837 | 127.838 | 2 | 1 |
| switch1 | host1 | 117.837 | 127.838 | 112 | 300 |
| switch1 | host2 | 117.837 | 127.838 | 111 | 108 |
| switch1 | lo | 117.837 | 127.838 | 1 | 1 |
| switch1 | mgmt | 117.837 | 127.838 | 94 | 64 |
| switch1 | peer-bond | 117.837 | 127.838 | 226 | 31 |
| switch2 | ether1 | 117.838 | 127.839 | 93 | 65 |
| switch2 | ether2 | 117.838 | 127.839 | 30 | 224 |
| switch2 | ether3 | 117.838 | 127.839 | 209 | 12 |
| switch2 | ether4 | 117.838 | 127.839 | 14 | 10 |
| switch2 | ether5 | 117.838 | 127.839 | 201 | 195 |
| switch2 | ether6 | 117.838 | 127.839 | 1 | 0 |
| switch2 | host1 | 117.838 | 127.839 | 209 | 12 |
| switch2 | host2 | 117.838 | 127.839 | 14 | 10 |
| switch2 | lo | 117.838 | 127.839 | 1 | 1 |
| switch2 | mgmt | 117.838 | 127.839 | 95 | 67 |
| switch2 | peer-bond | 117.838 | 127.839 | 31 | 224 |

**ether6 loss cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 127.838 | 155.841 | 2208 | 1727 |
| switch1 | ether2 | 127.838 | 155.841 | 519 | 64 |
| switch1 | ether3 | 127.838 | 155.841 | 300 | 834 |
| switch1 | ether4 | 127.838 | 155.841 | 300 | 296 |
| switch1 | ether5 | 127.838 | 155.841 | 5 | 0 |
| switch1 | ether6 | 127.838 | 155.841 | 101 | 13 |
| switch1 | host1 | 127.838 | 155.841 | 300 | 834 |
| switch1 | host2 | 127.838 | 155.841 | 300 | 296 |
| switch1 | lo | 127.838 | 155.841 | 1 | 1 |
| switch1 | mgmt | 127.838 | 155.841 | 2210 | 1729 |
| switch1 | peer-bond | 127.838 | 155.841 | 620 | 77 |
| switch2 | ether1 | 127.839 | 155.841 | 2196 | 1724 |
| switch2 | ether2 | 127.839 | 155.841 | 64 | 519 |
| switch2 | ether3 | 127.839 | 155.841 | 573 | 31 |
| switch2 | ether4 | 127.839 | 155.841 | 33 | 29 |
| switch2 | ether5 | 127.839 | 155.841 | 545 | 540 |
| switch2 | ether6 | 127.839 | 155.841 | 13 | 101 |
| switch2 | host1 | 127.839 | 155.841 | 573 | 31 |
| switch2 | host2 | 127.839 | 155.841 | 33 | 29 |
| switch2 | lo | 127.839 | 155.841 | 1 | 1 |
| switch2 | mgmt | 127.839 | 155.841 | 2198 | 1726 |
| switch2 | peer-bond | 127.839 | 155.841 | 77 | 620 |

**Peer bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 155.841 | 158.841 | 27 | 20 |
| switch1 | ether3 | 155.841 | 158.841 | 32 | 90 |
| switch1 | ether4 | 155.841 | 158.841 | 32 | 32 |
| switch1 | ether6 | 155.841 | 158.841 | 67 | 9 |
| switch1 | host1 | 155.841 | 158.841 | 32 | 90 |
| switch1 | host2 | 155.841 | 158.841 | 32 | 32 |
| switch1 | mgmt | 155.841 | 158.841 | 27 | 20 |
| switch1 | peer-bond | 155.841 | 158.841 | 67 | 9 |
| switch2 | ether1 | 155.841 | 158.842 | 28 | 22 |
| switch2 | ether3 | 155.841 | 158.842 | 61 | 3 |
| switch2 | ether4 | 155.841 | 158.842 | 3 | 3 |
| switch2 | ether5 | 155.841 | 158.842 | 58 | 58 |
| switch2 | ether6 | 155.841 | 158.842 | 9 | 67 |
| switch2 | host1 | 155.841 | 158.842 | 61 | 3 |
| switch2 | host2 | 155.841 | 158.842 | 3 | 3 |
| switch2 | mgmt | 155.841 | 158.842 | 28 | 22 |
| switch2 | peer-bond | 155.841 | 158.842 | 9 | 67 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.645036 to 161.398 s, switch2 -0.6016 to 161.429 s | must\_not peer link down | fail | switch1, switch2 logged it<br>2026-12-26T11:33:43.214659+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:33:49.222685+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:33:55.223196+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:01.223978+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:07.234662+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:13.236578+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:19.245962+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:25.246709+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:31.246833+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:37.257197+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:43.268581+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:49.269131+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:33:43.211794+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:33:49.212504+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:33:55.213077+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:01.213665+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:07.214282+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:13.216346+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:19.215702+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:25.216749+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:31.226512+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:37.227021+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:43.227698+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:34:49.238669+00:00 switch2 bridge,warning "bridge" peer link down |
| Whole test | switch1 -0.645036 to 161.398 s, switch2 -0.6016 to 161.429 s | must\_not heartbeat timeout | fail | switch2 logged it<br>2026-12-26T11:33:43.210791+00:00 switch2 bridge,warning MLAG: remote heartbeat timeout |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.503 | test | peer-member-one-way-loss started in lab small-bonded-peer-link-production |
| -0.681 | state | lab state before the test, try 1: pass |
| -0.645 | switch1 log | script,info networka peer-member-one-way-loss start |
| -0.602 | switch2 log | script,info networka peer-member-one-way-loss start |
| -0.595 | switch log | marker 'networka peer-member-one-way-loss start' written on switch1, switch2 |
| -0.174 | state | check before the steps: pass |
| -0.174 | state | Both peers run RouterOS 7.26rc4. pass |
| -0.174 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.174 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.174 | state | Both peers use the LACP bond as their peer port. pass |
| -0.174 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| -0.174 | state | Both peer bond members forward on both peers. pass |
| -0.174 | state | watching MLAG state on switch1, switch2 |
| -0.174 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.173 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host2:bond0 |
| -0.063 | capture | started at mac-move-host:bond0 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch1:eth5 |
| -0.063 | capture | started at switch2:eth1 |
| -0.063 | capture | started at switch2:eth5 |
| -0.009 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.006 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.992 | quiet window | clean |
| 3.992 | step | Both peer bond members forwarding |
| 7.992 | step | ether6 loses every frame, 0 to 10 s |
| 8.029 | fault | applying the rule for switch1:eth5 on switch1:eth5 |
| 8.038 | fault | read back the rule for switch1:eth5 |
| 8.097 | host1-to-mac-move-host | 778 pings lost at one ping every 100 ms, traffic stopped for 83.907 to 84.111 s, reply absent at destination, request absent at destination |
| 8.108 | mac-move-host-to-host1 | Diagnostic only: 347 pings recorded lost (configured interval 100 ms), observed outage bounds 65.176 to 84.0466 s, reply absent at source, request absent at destination |
| 18.130 | state | ether6 loses every frame, 0 to 10 s pass |
| 18.130 | step | ether6 loses every frame, 10 to 20 s |
| 21.203 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 21.204 | switch2 log | bridge,warning "bridge" peer link down |
| 21.206 | switch1 log | bridge,warning "bridge" peer disconnected |
| 21.207 | switch1 log | bridge,warning "bridge" peer link down |
| 21.828 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 21.829 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 22.208 | switch2 log | bridge,info "bridge" peer link up |
| 22.214 | switch1 log | bridge,info "bridge" peer link up |
| 27.205 | switch2 log | bridge,warning "bridge" peer link down |
| 27.215 | switch1 log | bridge,warning "bridge" peer link down |
| 28.130 | step | ether6 loses every frame, 20 to 30 s |
| 28.205 | switch2 log | bridge,info "bridge" peer link up |
| 28.214 | switch1 log | bridge,info "bridge" peer link up |
| 33.205 | switch2 log | bridge,warning "bridge" peer link down |
| 33.216 | switch1 log | bridge,warning "bridge" peer link down |
| 34.204 | switch2 log | bridge,info "bridge" peer link up |
| 34.214 | switch1 log | bridge,info "bridge" peer link up |
| 38.131 | step | ether6 loses every frame, 30 to 40 s |
| 39.206 | switch2 log | bridge,warning "bridge" peer link down |
| 39.216 | switch1 log | bridge,warning "bridge" peer link down |
| 40.205 | switch2 log | bridge,info "bridge" peer link up |
| 40.226 | switch1 log | bridge,info "bridge" peer link up |
| 45.207 | switch2 log | bridge,warning "bridge" peer link down |
| 45.227 | switch1 log | bridge,warning "bridge" peer link down |
| 46.206 | switch2 log | bridge,info "bridge" peer link up |
| 46.235 | switch1 log | bridge,info "bridge" peer link up |
| 48.131 | step | ether6 loses every frame, 40 to 50 s |
| 51.209 | switch2 log | bridge,warning "bridge" peer link down |
| 51.229 | switch1 log | bridge,warning "bridge" peer link down |
| 52.206 | switch2 log | bridge,info "bridge" peer link up |
| 52.229 | switch1 log | bridge,info "bridge" peer link up |
| 57.208 | switch2 log | bridge,warning "bridge" peer link down |
| 57.238 | switch1 log | bridge,warning "bridge" peer link down |
| 58.131 | step | ether6 loses every frame, 50 to 60 s |
| 58.207 | switch2 log | bridge,info "bridge" peer link up |
| 58.247 | switch1 log | bridge,info "bridge" peer link up |
| 63.209 | switch2 log | bridge,warning "bridge" peer link down |
| 63.239 | switch1 log | bridge,warning "bridge" peer link down |
| 64.219 | switch2 log | bridge,info "bridge" peer link up |
| 64.247 | switch1 log | bridge,info "bridge" peer link up |
| 68.131 | step | ether6 loses every frame, 60 to 70 s |
| 69.219 | switch2 log | bridge,warning "bridge" peer link down |
| 69.239 | switch1 log | bridge,warning "bridge" peer link down |
| 70.218 | switch2 log | bridge,info "bridge" peer link up |
| 70.248 | switch1 log | bridge,info "bridge" peer link up |
| 75.219 | switch2 log | bridge,warning "bridge" peer link down |
| 75.250 | switch1 log | bridge,warning "bridge" peer link down |
| 76.219 | switch2 log | bridge,info "bridge" peer link up |
| 76.259 | switch1 log | bridge,info "bridge" peer link up |
| 78.132 | step | ether6 loses every frame, 70 to 80 s |
| 81.220 | switch2 log | bridge,warning "bridge" peer link down |
| 81.261 | switch1 log | bridge,warning "bridge" peer link down |
| 82.229 | switch2 log | bridge,info "bridge" peer link up |
| 82.259 | switch1 log | bridge,info "bridge" peer link up |
| 87.231 | switch2 log | bridge,warning "bridge" peer link down |
| 87.261 | switch1 log | bridge,warning "bridge" peer link down |
| 88.132 | step | ether6 loses every frame, 80 to 90 s |
| 88.241 | switch2 log | bridge,info "bridge" peer link up |
| 88.265 | switch1 log | bridge,info "bridge" peer link up |
| 91.261 | switch1 log | bridge,info "bridge" peer connected |
| 91.262 | switch2 log | bridge,info "bridge" peer connected |
| 91.262 | switch2 log | bridge,info "bridge" peer becomes secondary 02:00:00:11:01:01 |
| 91.262 | switch1 log | bridge,info "bridge" peer becomes primary 02:00:00:11:01:01 |
| 91.835 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 91.835 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 98.132 | step | ether6 loses every frame, 90 to 100 s |
| 108.132 | step | ether6 loses every frame, 100 to 110 s |
| 118.133 | step | ether6 loses every frame, 110 to 120 s |
| 128.316 | state | ether6 loses every frame, 110 to 120 s pass |
| 128.316 | step | ether6 loss cleared |
| 128.328 | fault | removed the rule for switch1:eth5, 1313 packets dropped |
| 128.764 | recovery | full lab state after clearing the rule is fail |
| 129.375 | recovery | full lab state after clearing the rule is fail |
| 130.011 | recovery | full lab state after clearing the rule is fail |
| 130.622 | recovery | full lab state after clearing the rule is fail |
| 131.252 | recovery | full lab state after clearing the rule is fail |
| 131.864 | recovery | full lab state after clearing the rule is fail |
| 132.488 | recovery | full lab state after clearing the rule is fail |
| 133.099 | recovery | full lab state after clearing the rule is fail |
| 133.723 | recovery | full lab state after clearing the rule is fail |
| 134.346 | recovery | full lab state after clearing the rule is fail |
| 134.975 | recovery | full lab state after clearing the rule is fail |
| 135.585 | recovery | full lab state after clearing the rule is fail |
| 136.224 | recovery | full lab state after clearing the rule is fail |
| 136.835 | recovery | full lab state after clearing the rule is fail |
| 137.462 | recovery | full lab state after clearing the rule is fail |
| 138.091 | recovery | full lab state after clearing the rule is fail |
| 138.703 | recovery | full lab state after clearing the rule is fail |
| 139.323 | recovery | full lab state after clearing the rule is fail |
| 139.940 | recovery | full lab state after clearing the rule is fail |
| 140.562 | recovery | full lab state after clearing the rule is fail |
| 141.200 | recovery | full lab state after clearing the rule is fail |
| 141.811 | recovery | full lab state after clearing the rule is fail |
| 142.424 | recovery | full lab state after clearing the rule is fail |
| 143.051 | recovery | full lab state after clearing the rule is fail |
| 143.695 | recovery | full lab state after clearing the rule is fail |
| 144.316 | recovery | full lab state after clearing the rule is fail |
| 144.947 | recovery | full lab state after clearing the rule is fail |
| 145.577 | recovery | full lab state after clearing the rule is fail |
| 146.215 | recovery | full lab state after clearing the rule is fail |
| 146.841 | recovery | full lab state after clearing the rule is fail |
| 147.447 | recovery | full lab state after clearing the rule is fail |
| 148.076 | recovery | full lab state after clearing the rule is fail |
| 148.704 | recovery | full lab state after clearing the rule is fail |
| 149.337 | recovery | full lab state after clearing the rule is fail |
| 149.974 | recovery | full lab state after clearing the rule is fail |
| 150.596 | recovery | full lab state after clearing the rule is fail |
| 151.214 | recovery | full lab state after clearing the rule is fail |
| 151.832 | recovery | full lab state after clearing the rule is pass |
| 156.832 | step | Peer bond recovery |
| 159.833 | state | MLAG-state sampling stopped |
| 159.833 | steps | last step ended |
| 160.846 | state | check after the steps: pass |
| 160.846 | state | Both peers run RouterOS 7.26rc4. pass |
| 160.846 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 160.846 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 160.846 | state | Both peers use the LACP bond as their peer port. pass |
| 160.846 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| 160.846 | state | Both peer bond members forward on both peers. pass |
| 160.846 | streams | measurement ended; captures wait for final replies |
| 161.358 | stopped | captures and streams stopped |
| 161.398 | switch1 log | script,info networka peer-member-one-way-loss end |
| 161.429 | switch2 log | script,info networka peer-member-one-way-loss end |
| 161.434 | switch log | marker 'networka peer-member-one-way-loss end' written on switch1, switch2 |
