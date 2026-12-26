# FAIL — peer-member-two-way-loss

Drop every frame in both directions on peer bond member ether6 while carrier stays up, as a failing SFP does, for 120 s. Measure how long ether6 stays in the bond, whether MLAG stays connected and the traffic outage.

- Log rule must\_not 'peer link down' on every is fail: switch1, switch2 logged it.
- Log rule must\_not 'heartbeat timeout' on every is fail: switch1, switch2 logged it.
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
| ether6 loses every frame, 0 to 10 s | host1:bond0 → mac-move-host:bond0 | 4 s | 354 at one ping every 100 ms | 80.424 to 80.632 s | fail |
| ether6 loses every frame, 0 to 10 s | mac-move-host:bond0 → host1:bond0 | 4 s | 749 at one ping every 100 ms | 80.416 to 80.624 s | fail |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → mac-move-host:bond0 | 4 s | 354 at one ping every 100 ms | 80.424 to 80.632 s | fail |
| ether6 loses every frame, 10 to 20 s | mac-move-host:bond0 → host1:bond0 | 4 s | 749 at one ping every 100 ms | 80.416 to 80.624 s | fail |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → mac-move-host:bond0 | 4 s | 354 at one ping every 100 ms | 80.424 to 80.632 s | fail |
| ether6 loses every frame, 20 to 30 s | mac-move-host:bond0 → host1:bond0 | 4 s | 749 at one ping every 100 ms | 80.416 to 80.624 s | fail |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 354 pings recorded lost, 9 sent in this step (configured interval 100 ms) | 80.424 to 80.632 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 30 to 40 s | mac-move-host:bond0 → host1:bond0 | 4 s | 749 at one ping every 100 ms | 80.416 to 80.624 s | fail |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 354 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 80.424 to 80.632 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 40 to 50 s | mac-move-host:bond0 → host1:bond0 | 4 s | 749 at one ping every 100 ms | 80.416 to 80.624 s | fail |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 354 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 80.424 to 80.632 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 50 to 60 s | mac-move-host:bond0 → host1:bond0 | 4 s | 749 at one ping every 100 ms | 80.416 to 80.624 s | fail |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 354 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 80.424 to 80.632 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 60 to 70 s | mac-move-host:bond0 → host1:bond0 | 4 s | 749 at one ping every 100 ms | 80.416 to 80.624 s | fail |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 354 pings recorded lost, 52 sent in this step (configured interval 100 ms) | 80.424 to 80.632 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 70 to 80 s | mac-move-host:bond0 → host1:bond0 | 4 s | 749 at one ping every 100 ms | 80.416 to 80.624 s | fail |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → mac-move-host:bond0 | 4 s | 354 at one ping every 100 ms | 80.424 to 80.632 s | fail |
| ether6 loses every frame, 80 to 90 s | mac-move-host:bond0 → host1:bond0 | 4 s | 749 at one ping every 100 ms | 80.416 to 80.624 s | fail |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 90 to 100 s | host1:bond0 → mac-move-host:bond0 | 4 s | 4 at one ping every 100 ms | 0.312017 to 0.52 s | pass |
| ether6 loses every frame, 90 to 100 s | mac-move-host:bond0 → host1:bond0 | 4 s | 4 at one ping every 100 ms | 0.312016 to 0.519976 s | pass |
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

**ether6 loses every frame, 0 to 10 s state** · fail
- ether6 keeps carrier and MLAG stays connected on both peers. · fail
  - switch2 mlag · expected {'connected': True}, observed {'connected': False}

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
- switch1:eth1 · 314 frames (149 from 52:54:00:86:b3:01, 165 from 52:54:00:a9:d1:01), most in 10 s: 70, from 98.8958 s (ether6 loses every frame, 90 to 100 s), most in 1 s: 27 · pass.
- switch2:eth1 · 314 frames (149 from 52:54:00:86:b3:01, 165 from 52:54:00:a9:d1:01), most in 10 s: 70, from 98.8957 s (ether6 loses every frame, 90 to 100 s), most in 1 s: 27 · pass.
- switch1:eth5 · 84 frames (42 from 52:54:00:86:b3:01, 42 from 52:54:00:a9:d1:01), most in 10 s: 48, from 153.889 s (ether6 loss cleared), most in 1 s: 10 · pass.
- switch2:eth5 · 84 frames (42 from 52:54:00:86:b3:01, 42 from 52:54:00:a9:d1:01), most in 10 s: 48, from 153.889 s (ether6 loss cleared), most in 1 s: 10 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 162 samples, 0 unreachable, longest interval 1.00046 s.
- switch2 · 162 samples, 0 unreachable, longest interval 1.00021 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.131 | 3.870 | 86 | 68 |
| switch1 | ether3 | -0.131 | 3.870 | 37 | 103 |
| switch1 | ether4 | -0.131 | 3.870 | 37 | 37 |
| switch1 | ether6 | -0.131 | 3.870 | 74 | 8 |
| switch1 | host1 | -0.131 | 3.870 | 37 | 103 |
| switch1 | host2 | -0.131 | 3.870 | 37 | 37 |
| switch1 | mgmt | -0.131 | 3.870 | 86 | 68 |
| switch1 | peer-bond | -0.131 | 3.870 | 74 | 8 |
| switch2 | ether1 | -0.130 | 3.870 | 92 | 68 |
| switch2 | ether3 | -0.130 | 3.870 | 70 | 4 |
| switch2 | ether4 | -0.130 | 3.870 | 3 | 4 |
| switch2 | ether5 | -0.130 | 3.870 | 67 | 67 |
| switch2 | ether6 | -0.130 | 3.870 | 8 | 75 |
| switch2 | host1 | -0.130 | 3.870 | 70 | 4 |
| switch2 | host2 | -0.130 | 3.870 | 3 | 4 |
| switch2 | mgmt | -0.130 | 3.870 | 92 | 68 |
| switch2 | peer-bond | -0.130 | 3.870 | 8 | 75 |

**Both peer bond members forwarding**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.870 | 7.870 | 39 | 27 |
| switch1 | ether3 | 3.870 | 7.870 | 42 | 121 |
| switch1 | ether4 | 3.870 | 7.870 | 42 | 43 |
| switch1 | ether6 | 3.870 | 7.870 | 88 | 10 |
| switch1 | host1 | 3.870 | 7.870 | 42 | 121 |
| switch1 | host2 | 3.870 | 7.870 | 42 | 43 |
| switch1 | mgmt | 3.870 | 7.870 | 39 | 27 |
| switch1 | peer-bond | 3.870 | 7.870 | 88 | 10 |
| switch2 | ether1 | 3.870 | 7.870 | 38 | 28 |
| switch2 | ether3 | 3.870 | 7.870 | 84 | 7 |
| switch2 | ether4 | 3.870 | 7.870 | 6 | 6 |
| switch2 | ether5 | 3.870 | 7.870 | 78 | 78 |
| switch2 | ether6 | 3.870 | 7.870 | 10 | 87 |
| switch2 | host1 | 3.870 | 7.870 | 84 | 7 |
| switch2 | host2 | 3.870 | 7.870 | 6 | 6 |
| switch2 | mgmt | 3.870 | 7.870 | 38 | 28 |
| switch2 | peer-bond | 3.870 | 7.870 | 10 | 87 |

**ether6 loses every frame, 0 to 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.870 | 17.871 | 91 | 70 |
| switch1 | ether2 | 7.870 | 17.871 | 6 | 6 |
| switch1 | ether3 | 7.870 | 17.871 | 110 | 266 |
| switch1 | ether4 | 7.870 | 17.871 | 110 | 106 |
| switch1 | ether5 | 7.870 | 17.871 | 5 | 0 |
| switch1 | ether6 | 7.870 | 17.871 | 190 | 2 |
| switch1 | host1 | 7.870 | 17.871 | 110 | 266 |
| switch1 | host2 | 7.870 | 17.871 | 110 | 106 |
| switch1 | lo | 7.870 | 17.871 | 1 | 1 |
| switch1 | mgmt | 7.870 | 17.871 | 93 | 72 |
| switch1 | peer-bond | 7.870 | 17.871 | 196 | 8 |
| switch2 | ether1 | 7.870 | 17.871 | 93 | 63 |
| switch2 | ether2 | 7.870 | 17.871 | 6 | 6 |
| switch2 | ether3 | 7.870 | 17.871 | 87 | 12 |
| switch2 | ether4 | 7.870 | 17.871 | 15 | 11 |
| switch2 | ether5 | 7.870 | 17.871 | 18 | 103 |
| switch2 | ether6 | 7.870 | 17.871 | 23 | 14 |
| switch2 | bridge | 7.870 | 17.871 | 2 | 0 |
| switch2 | host1 | 7.870 | 17.871 | 87 | 12 |
| switch2 | host2 | 7.870 | 17.871 | 15 | 11 |
| switch2 | lo | 7.870 | 17.871 | 1 | 1 |
| switch2 | mgmt | 7.870 | 17.871 | 95 | 65 |
| switch2 | peer-bond | 7.870 | 17.871 | 29 | 20 |

**ether6 loses every frame, 10 to 20 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.871 | 27.872 | 110 | 83 |
| switch1 | ether3 | 17.871 | 27.872 | 105 | 201 |
| switch1 | ether4 | 17.871 | 27.872 | 187 | 105 |
| switch1 | ether5 | 17.871 | 27.872 | 82 | 0 |
| switch1 | ether6 | 17.871 | 27.872 | 109 | 0 |
| switch1 | bridge | 17.871 | 27.872 | 4 | 0 |
| switch1 | host1 | 17.871 | 27.872 | 105 | 201 |
| switch1 | host2 | 17.871 | 27.872 | 187 | 105 |
| switch1 | mgmt | 17.871 | 27.872 | 109 | 81 |
| switch1 | peer-bond | 17.871 | 27.872 | 109 | 0 |
| switch2 | ether1 | 17.871 | 27.872 | 109 | 80 |
| switch2 | ether3 | 17.871 | 27.872 | 9 | 9 |
| switch2 | ether4 | 17.871 | 27.872 | 9 | 9 |
| switch2 | ether5 | 17.871 | 27.872 | 0 | 96 |
| switch2 | ether6 | 17.871 | 27.872 | 11 | 0 |
| switch2 | bridge | 17.871 | 27.872 | 4 | 0 |
| switch2 | host1 | 17.871 | 27.872 | 9 | 9 |
| switch2 | host2 | 17.871 | 27.872 | 9 | 9 |
| switch2 | mgmt | 17.871 | 27.872 | 109 | 80 |
| switch2 | peer-bond | 17.871 | 27.872 | 11 | 0 |

**ether6 loses every frame, 20 to 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 27.872 | 37.873 | 96 | 67 |
| switch1 | ether3 | 27.872 | 37.873 | 107 | 205 |
| switch1 | ether4 | 27.872 | 37.873 | 205 | 107 |
| switch1 | ether5 | 27.872 | 37.873 | 98 | 0 |
| switch1 | ether6 | 27.872 | 37.873 | 108 | 0 |
| switch1 | bridge | 27.872 | 37.873 | 4 | 0 |
| switch1 | host1 | 27.872 | 37.873 | 107 | 205 |
| switch1 | host2 | 27.872 | 37.873 | 205 | 107 |
| switch1 | mgmt | 27.872 | 37.873 | 96 | 67 |
| switch1 | peer-bond | 27.872 | 37.873 | 108 | 0 |
| switch2 | ether1 | 27.872 | 37.873 | 96 | 68 |
| switch2 | ether3 | 27.872 | 37.873 | 9 | 10 |
| switch2 | ether4 | 27.872 | 37.873 | 9 | 10 |
| switch2 | ether5 | 27.872 | 37.873 | 0 | 91 |
| switch2 | ether6 | 27.872 | 37.873 | 10 | 0 |
| switch2 | bridge | 27.872 | 37.873 | 2 | 0 |
| switch2 | host1 | 27.872 | 37.873 | 9 | 10 |
| switch2 | host2 | 27.872 | 37.873 | 9 | 10 |
| switch2 | mgmt | 27.872 | 37.873 | 96 | 68 |
| switch2 | peer-bond | 27.872 | 37.873 | 10 | 0 |

**ether6 loses every frame, 30 to 40 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.873 | 47.874 | 97 | 65 |
| switch1 | ether2 | 37.873 | 47.874 | 9 | 0 |
| switch1 | ether3 | 37.873 | 47.874 | 111 | 132 |
| switch1 | ether4 | 37.873 | 47.874 | 137 | 106 |
| switch1 | ether5 | 37.873 | 47.874 | 31 | 0 |
| switch1 | ether6 | 37.873 | 47.874 | 27 | 0 |
| switch1 | bridge | 37.873 | 47.874 | 2 | 0 |
| switch1 | host1 | 37.873 | 47.874 | 111 | 132 |
| switch1 | host2 | 37.873 | 47.874 | 137 | 106 |
| switch1 | lo | 37.873 | 47.874 | 1 | 1 |
| switch1 | mgmt | 37.873 | 47.874 | 99 | 67 |
| switch1 | peer-bond | 37.873 | 47.874 | 36 | 0 |
| switch2 | ether1 | 37.873 | 47.874 | 98 | 69 |
| switch2 | ether2 | 37.873 | 47.874 | 0 | 9 |
| switch2 | ether3 | 37.873 | 47.874 | 10 | 9 |
| switch2 | ether4 | 37.873 | 47.874 | 10 | 9 |
| switch2 | ether5 | 37.873 | 47.874 | 14 | 100 |
| switch2 | ether6 | 37.873 | 47.874 | 49 | 0 |
| switch2 | bridge | 37.873 | 47.874 | 4 | 0 |
| switch2 | host1 | 37.873 | 47.874 | 10 | 9 |
| switch2 | host2 | 37.873 | 47.874 | 10 | 9 |
| switch2 | lo | 37.873 | 47.874 | 1 | 1 |
| switch2 | mgmt | 37.873 | 47.874 | 99 | 69 |
| switch2 | peer-bond | 37.873 | 47.874 | 49 | 9 |

**ether6 loses every frame, 40 to 50 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.874 | 57.875 | 101 | 70 |
| switch1 | ether2 | 47.874 | 57.875 | 10 | 1 |
| switch1 | ether3 | 47.874 | 57.875 | 106 | 116 |
| switch1 | ether4 | 47.874 | 57.875 | 115 | 107 |
| switch1 | ether5 | 47.874 | 57.875 | 9 | 0 |
| switch1 | ether6 | 47.874 | 57.875 | 11 | 0 |
| switch1 | bridge | 47.874 | 57.875 | 4 | 0 |
| switch1 | host1 | 47.874 | 57.875 | 106 | 116 |
| switch1 | host2 | 47.874 | 57.875 | 115 | 107 |
| switch1 | mgmt | 47.874 | 57.875 | 100 | 69 |
| switch1 | peer-bond | 47.874 | 57.875 | 21 | 1 |
| switch2 | ether1 | 47.874 | 57.875 | 96 | 66 |
| switch2 | ether2 | 47.874 | 57.875 | 1 | 10 |
| switch2 | ether3 | 47.874 | 57.875 | 9 | 10 |
| switch2 | ether4 | 47.874 | 57.875 | 9 | 10 |
| switch2 | ether5 | 47.874 | 57.875 | 9 | 109 |
| switch2 | ether6 | 47.874 | 57.875 | 120 | 0 |
| switch2 | bridge | 47.874 | 57.875 | 4 | 0 |
| switch2 | host1 | 47.874 | 57.875 | 9 | 10 |
| switch2 | host2 | 47.874 | 57.875 | 9 | 10 |
| switch2 | mgmt | 47.874 | 57.875 | 96 | 66 |
| switch2 | peer-bond | 47.874 | 57.875 | 121 | 10 |

**ether6 loses every frame, 50 to 60 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 57.875 | 67.876 | 97 | 67 |
| switch1 | ether2 | 57.875 | 67.876 | 10 | 0 |
| switch1 | ether3 | 57.875 | 67.876 | 106 | 118 |
| switch1 | ether4 | 57.875 | 67.876 | 117 | 107 |
| switch1 | ether5 | 57.875 | 67.876 | 11 | 0 |
| switch1 | ether6 | 57.875 | 67.876 | 11 | 0 |
| switch1 | bridge | 57.875 | 67.876 | 4 | 0 |
| switch1 | host1 | 57.875 | 67.876 | 106 | 118 |
| switch1 | host2 | 57.875 | 67.876 | 117 | 107 |
| switch1 | mgmt | 57.875 | 67.876 | 97 | 67 |
| switch1 | peer-bond | 57.875 | 67.876 | 21 | 0 |
| switch2 | ether1 | 57.875 | 67.876 | 95 | 67 |
| switch2 | ether2 | 57.875 | 67.876 | 0 | 10 |
| switch2 | ether3 | 57.875 | 67.876 | 9 | 10 |
| switch2 | ether4 | 57.875 | 67.876 | 9 | 10 |
| switch2 | ether5 | 57.875 | 67.876 | 10 | 108 |
| switch2 | ether6 | 57.875 | 67.876 | 118 | 0 |
| switch2 | bridge | 57.875 | 67.876 | 2 | 0 |
| switch2 | host1 | 57.875 | 67.876 | 9 | 10 |
| switch2 | host2 | 57.875 | 67.876 | 9 | 10 |
| switch2 | mgmt | 57.875 | 67.876 | 95 | 67 |
| switch2 | peer-bond | 57.875 | 67.876 | 118 | 10 |

**ether6 loses every frame, 60 to 70 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 67.876 | 77.877 | 94 | 70 |
| switch1 | ether2 | 67.876 | 77.877 | 10 | 1 |
| switch1 | ether3 | 67.876 | 77.877 | 111 | 115 |
| switch1 | ether4 | 67.876 | 77.877 | 121 | 105 |
| switch1 | ether5 | 67.876 | 77.877 | 16 | 0 |
| switch1 | ether6 | 67.876 | 77.877 | 10 | 0 |
| switch1 | bridge | 67.876 | 77.877 | 2 | 0 |
| switch1 | host1 | 67.876 | 77.877 | 111 | 115 |
| switch1 | host2 | 67.876 | 77.877 | 121 | 105 |
| switch1 | lo | 67.876 | 77.877 | 1 | 1 |
| switch1 | mgmt | 67.876 | 77.877 | 96 | 72 |
| switch1 | peer-bond | 67.876 | 77.877 | 20 | 1 |
| switch2 | ether1 | 67.876 | 77.877 | 94 | 69 |
| switch2 | ether2 | 67.876 | 77.877 | 1 | 10 |
| switch2 | ether3 | 67.876 | 77.877 | 9 | 9 |
| switch2 | ether4 | 67.876 | 77.877 | 9 | 9 |
| switch2 | ether5 | 67.876 | 77.877 | 15 | 109 |
| switch2 | ether6 | 67.876 | 77.877 | 118 | 0 |
| switch2 | bridge | 67.876 | 77.877 | 4 | 0 |
| switch2 | host1 | 67.876 | 77.877 | 9 | 9 |
| switch2 | host2 | 67.876 | 77.877 | 9 | 9 |
| switch2 | lo | 67.876 | 77.877 | 1 | 1 |
| switch2 | mgmt | 67.876 | 77.877 | 96 | 71 |
| switch2 | peer-bond | 67.876 | 77.877 | 119 | 10 |

**ether6 loses every frame, 70 to 80 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 77.877 | 87.878 | 101 | 71 |
| switch1 | ether2 | 77.877 | 87.878 | 7 | 51 |
| switch1 | ether3 | 77.877 | 87.878 | 152 | 203 |
| switch1 | ether4 | 77.877 | 87.878 | 183 | 107 |
| switch1 | ether5 | 77.877 | 87.878 | 77 | 0 |
| switch1 | ether6 | 77.877 | 87.878 | 107 | 0 |
| switch1 | bridge | 77.877 | 87.878 | 4 | 0 |
| switch1 | host1 | 77.877 | 87.878 | 152 | 203 |
| switch1 | host2 | 77.877 | 87.878 | 183 | 107 |
| switch1 | mgmt | 77.877 | 87.878 | 100 | 70 |
| switch1 | peer-bond | 77.877 | 87.878 | 114 | 51 |
| switch2 | ether1 | 77.877 | 87.878 | 98 | 66 |
| switch2 | ether2 | 77.877 | 87.878 | 51 | 7 |
| switch2 | ether3 | 77.877 | 87.878 | 9 | 10 |
| switch2 | ether4 | 77.877 | 87.878 | 9 | 10 |
| switch2 | ether5 | 77.877 | 87.878 | 6 | 105 |
| switch2 | ether6 | 77.877 | 87.878 | 69 | 0 |
| switch2 | bridge | 77.877 | 87.878 | 4 | 0 |
| switch2 | host1 | 77.877 | 87.878 | 9 | 10 |
| switch2 | host2 | 77.877 | 87.878 | 9 | 10 |
| switch2 | mgmt | 77.877 | 87.878 | 97 | 65 |
| switch2 | peer-bond | 77.877 | 87.878 | 120 | 7 |

**ether6 loses every frame, 80 to 90 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 87.878 | 97.879 | 98 | 69 |
| switch1 | ether2 | 87.878 | 97.879 | 179 | 201 |
| switch1 | ether3 | 87.878 | 97.879 | 289 | 300 |
| switch1 | ether4 | 87.878 | 97.879 | 271 | 108 |
| switch1 | ether5 | 87.878 | 97.879 | 166 | 0 |
| switch1 | ether6 | 87.878 | 97.879 | 29 | 0 |
| switch1 | bridge | 87.878 | 97.879 | 4 | 0 |
| switch1 | host1 | 87.878 | 97.879 | 289 | 300 |
| switch1 | host2 | 87.878 | 97.879 | 271 | 108 |
| switch1 | mgmt | 87.878 | 97.879 | 98 | 69 |
| switch1 | peer-bond | 87.878 | 97.879 | 208 | 201 |
| switch2 | ether1 | 87.878 | 97.879 | 97 | 71 |
| switch2 | ether2 | 87.878 | 97.879 | 201 | 179 |
| switch2 | ether3 | 87.878 | 97.879 | 9 | 10 |
| switch2 | ether4 | 87.878 | 97.879 | 9 | 10 |
| switch2 | ether5 | 87.878 | 97.879 | 172 | 182 |
| switch2 | bridge | 87.878 | 97.879 | 2 | 0 |
| switch2 | host1 | 87.878 | 97.879 | 9 | 10 |
| switch2 | host2 | 87.878 | 97.879 | 9 | 10 |
| switch2 | mgmt | 87.878 | 97.879 | 97 | 71 |
| switch2 | peer-bond | 87.878 | 97.879 | 201 | 179 |

**ether6 loses every frame, 90 to 100 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 97.879 | 107.880 | 98 | 65 |
| switch1 | ether2 | 97.879 | 107.880 | 224 | 64 |
| switch1 | ether3 | 97.879 | 107.880 | 138 | 293 |
| switch1 | ether4 | 97.879 | 107.880 | 128 | 105 |
| switch1 | ether5 | 97.879 | 107.880 | 23 | 0 |
| switch1 | bridge | 97.879 | 107.880 | 2 | 0 |
| switch1 | host1 | 97.879 | 107.880 | 138 | 293 |
| switch1 | host2 | 97.879 | 107.880 | 128 | 105 |
| switch1 | lo | 97.879 | 107.880 | 1 | 1 |
| switch1 | mgmt | 97.879 | 107.880 | 99 | 66 |
| switch1 | peer-bond | 97.879 | 107.880 | 224 | 64 |
| switch2 | ether1 | 97.879 | 107.880 | 97 | 69 |
| switch2 | ether2 | 97.879 | 107.880 | 64 | 224 |
| switch2 | ether3 | 97.879 | 107.880 | 171 | 10 |
| switch2 | ether4 | 97.879 | 107.880 | 15 | 10 |
| switch2 | ether5 | 97.879 | 107.880 | 193 | 192 |
| switch2 | bridge | 97.879 | 107.880 | 4 | 0 |
| switch2 | host1 | 97.879 | 107.880 | 171 | 10 |
| switch2 | host2 | 97.879 | 107.880 | 15 | 10 |
| switch2 | lo | 97.879 | 107.880 | 1 | 1 |
| switch2 | mgmt | 97.879 | 107.880 | 99 | 71 |
| switch2 | peer-bond | 97.879 | 107.880 | 64 | 224 |

**ether6 loses every frame, 100 to 110 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 107.880 | 117.881 | 91 | 66 |
| switch1 | ether2 | 107.880 | 117.881 | 216 | 24 |
| switch1 | ether3 | 107.880 | 117.881 | 106 | 299 |
| switch1 | ether4 | 107.880 | 117.881 | 106 | 107 |
| switch1 | host1 | 107.880 | 117.881 | 106 | 299 |
| switch1 | host2 | 107.880 | 117.881 | 106 | 107 |
| switch1 | mgmt | 107.880 | 117.881 | 91 | 66 |
| switch1 | peer-bond | 107.880 | 117.881 | 216 | 24 |
| switch2 | ether1 | 107.880 | 117.881 | 91 | 68 |
| switch2 | ether2 | 107.880 | 117.881 | 24 | 216 |
| switch2 | ether3 | 107.880 | 117.881 | 204 | 13 |
| switch2 | ether4 | 107.880 | 117.881 | 10 | 11 |
| switch2 | ether5 | 107.880 | 117.881 | 194 | 194 |
| switch2 | host1 | 107.880 | 117.881 | 204 | 13 |
| switch2 | host2 | 107.880 | 117.881 | 10 | 11 |
| switch2 | mgmt | 107.880 | 117.881 | 91 | 68 |
| switch2 | peer-bond | 107.880 | 117.881 | 24 | 216 |

**ether6 loses every frame, 110 to 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 117.881 | 127.881 | 92 | 63 |
| switch1 | ether2 | 117.881 | 127.881 | 220 | 28 |
| switch1 | ether3 | 117.881 | 127.881 | 105 | 297 |
| switch1 | ether4 | 117.881 | 127.881 | 105 | 105 |
| switch1 | ether6 | 117.881 | 127.881 | 1 | 0 |
| switch1 | host1 | 117.881 | 127.881 | 105 | 297 |
| switch1 | host2 | 117.881 | 127.881 | 105 | 105 |
| switch1 | mgmt | 117.881 | 127.881 | 92 | 63 |
| switch1 | peer-bond | 117.881 | 127.881 | 221 | 28 |
| switch2 | ether1 | 117.881 | 127.882 | 95 | 66 |
| switch2 | ether2 | 117.881 | 127.882 | 28 | 222 |
| switch2 | ether3 | 117.881 | 127.882 | 204 | 10 |
| switch2 | ether4 | 117.881 | 127.882 | 10 | 10 |
| switch2 | ether5 | 117.881 | 127.882 | 194 | 194 |
| switch2 | ether6 | 117.881 | 127.882 | 1 | 0 |
| switch2 | host1 | 117.881 | 127.882 | 204 | 10 |
| switch2 | host2 | 117.881 | 127.882 | 10 | 10 |
| switch2 | mgmt | 117.881 | 127.882 | 95 | 66 |
| switch2 | peer-bond | 117.881 | 127.882 | 29 | 222 |

**ether6 loss cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 127.881 | 157.885 | 2393 | 1866 |
| switch1 | ether2 | 127.881 | 157.885 | 560 | 66 |
| switch1 | ether3 | 127.881 | 157.885 | 320 | 895 |
| switch1 | ether4 | 127.881 | 157.885 | 320 | 317 |
| switch1 | ether5 | 127.881 | 157.885 | 5 | 0 |
| switch1 | ether6 | 127.881 | 157.885 | 96 | 12 |
| switch1 | host1 | 127.881 | 157.885 | 320 | 895 |
| switch1 | host2 | 127.881 | 157.885 | 320 | 317 |
| switch1 | lo | 127.881 | 157.885 | 1 | 1 |
| switch1 | mgmt | 127.881 | 157.885 | 2395 | 1868 |
| switch1 | peer-bond | 127.881 | 157.885 | 656 | 78 |
| switch2 | ether1 | 127.882 | 157.884 | 2378 | 1878 |
| switch2 | ether2 | 127.882 | 157.884 | 66 | 558 |
| switch2 | ether3 | 127.882 | 157.884 | 612 | 32 |
| switch2 | ether4 | 127.882 | 157.884 | 34 | 30 |
| switch2 | ether5 | 127.882 | 157.884 | 583 | 578 |
| switch2 | ether6 | 127.882 | 157.884 | 12 | 96 |
| switch2 | host1 | 127.882 | 157.884 | 612 | 32 |
| switch2 | host2 | 127.882 | 157.884 | 34 | 30 |
| switch2 | lo | 127.882 | 157.884 | 1 | 1 |
| switch2 | mgmt | 127.882 | 157.884 | 2380 | 1880 |
| switch2 | peer-bond | 127.882 | 157.884 | 78 | 654 |

**Peer bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 157.885 | 160.885 | 30 | 21 |
| switch1 | ether3 | 157.885 | 160.885 | 32 | 90 |
| switch1 | ether4 | 157.885 | 160.885 | 32 | 32 |
| switch1 | ether6 | 157.885 | 160.885 | 67 | 8 |
| switch1 | host1 | 157.885 | 160.885 | 32 | 90 |
| switch1 | host2 | 157.885 | 160.885 | 32 | 32 |
| switch1 | mgmt | 157.885 | 160.885 | 30 | 21 |
| switch1 | peer-bond | 157.885 | 160.885 | 67 | 8 |
| switch2 | ether1 | 157.884 | 160.885 | 30 | 21 |
| switch2 | ether3 | 157.884 | 160.885 | 60 | 3 |
| switch2 | ether4 | 157.884 | 160.885 | 2 | 3 |
| switch2 | ether5 | 157.884 | 160.885 | 58 | 58 |
| switch2 | ether6 | 157.884 | 160.885 | 8 | 67 |
| switch2 | host1 | 157.884 | 160.885 | 60 | 3 |
| switch2 | host2 | 157.884 | 160.885 | 2 | 3 |
| switch2 | mgmt | 157.884 | 160.885 | 30 | 21 |
| switch2 | peer-bond | 157.884 | 160.885 | 8 | 67 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.578013 to 163.26 s, switch2 -0.545663 to 163.29 s | must\_not peer link down | fail | switch1, switch2 logged it<br>2026-12-26T11:36:28.275982+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:36:34.284375+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:36:40.281300+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:36:46.281830+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:36:52.282423+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:36:58.282693+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:04.283902+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:10.283978+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:16.284889+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:22.285716+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:28.295194+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:34.304913+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:40.306151+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:46.316810+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-26T11:36:23.282262+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:36:29.290511+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:36:35.299646+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:36:41.311179+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:36:47.311730+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:36:53.312143+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:36:59.312574+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:05.312791+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:11.313264+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:17.314484+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:23.315412+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:29.315411+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:35.316250+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:41.316872+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-26T11:37:47.316928+00:00 switch2 bridge,warning "bridge" peer link down |
| Whole test | switch1 -0.578013 to 163.26 s, switch2 -0.545663 to 163.29 s | must\_not heartbeat timeout | fail | switch1, switch2 logged it<br>2026-12-26T11:36:28.272837+00:00 switch1 bridge,warning MLAG: remote heartbeat timeout<br>2026-12-26T11:36:23.279139+00:00 switch2 bridge,warning MLAG: remote heartbeat timeout |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.300 | test | peer-member-two-way-loss started in lab small-bonded-peer-link-production |
| -0.612 | state | lab state before the test, try 1: pass |
| -0.578 | switch1 log | script,info networka peer-member-two-way-loss start |
| -0.546 | switch2 log | script,info networka peer-member-two-way-loss start |
| -0.541 | switch log | marker 'networka peer-member-two-way-loss start' written on switch1, switch2 |
| -0.131 | state | check before the steps: pass |
| -0.131 | state | Both peers run RouterOS 7.26rc4. pass |
| -0.131 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.131 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.131 | state | Both peers use the LACP bond as their peer port. pass |
| -0.131 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| -0.131 | state | Both peer bond members forward on both peers. pass |
| -0.131 | state | watching MLAG state on switch1, switch2 |
| -0.131 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.130 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at mac-move-host:bond0 |
| -0.066 | capture | started at switch1:eth1 |
| -0.066 | capture | started at switch1:eth5 |
| -0.066 | capture | started at switch2:eth1 |
| -0.066 | capture | started at switch2:eth5 |
| -0.011 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.006 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.020 | quiet window | clean |
| 4.021 | step | Both peer bond members forwarding |
| 8.021 | step | ether6 loses every frame, 0 to 10 s |
| 8.027 | fault | applying the rule for switch1:eth5 on switch1:eth5, switch2:eth5 |
| 8.038 | fault | read back the rule for switch1:eth5 |
| 8.101 | host1-to-mac-move-host | Diagnostic only: 354 pings recorded lost (configured interval 100 ms), observed outage bounds 80.424 to 80.632 s, request absent at destination |
| 8.109 | mac-move-host-to-host1 | 749 pings lost at one ping every 100 ms, traffic stopped for 80.416 to 80.624 s, reply absent at source, request absent at destination |
| 13.856 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 13.860 | switch2 log | bridge,warning "bridge" peer link down |
| 13.871 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 14.859 | switch2 log | bridge,info "bridge" peer link up |
| 18.132 | state | ether6 loses every frame, 0 to 10 s fail |
| 18.132 | step | ether6 loses every frame, 10 to 20 s |
| 18.850 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 18.853 | switch1 log | bridge,warning "bridge" peer link down |
| 18.871 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 19.860 | switch1 log | bridge,info "bridge" peer link up |
| 19.868 | switch2 log | bridge,warning "bridge" peer link down |
| 20.869 | switch2 log | bridge,info "bridge" peer link up |
| 24.862 | switch1 log | bridge,warning "bridge" peer link down |
| 25.859 | switch1 log | bridge,info "bridge" peer link up |
| 25.877 | switch2 log | bridge,warning "bridge" peer link down |
| 26.888 | switch2 log | bridge,info "bridge" peer link up |
| 28.132 | step | ether6 loses every frame, 20 to 30 s |
| 30.859 | switch1 log | bridge,warning "bridge" peer link down |
| 31.860 | switch1 log | bridge,info "bridge" peer link up |
| 31.888 | switch2 log | bridge,warning "bridge" peer link down |
| 32.888 | switch2 log | bridge,info "bridge" peer link up |
| 36.859 | switch1 log | bridge,warning "bridge" peer link down |
| 37.860 | switch1 log | bridge,info "bridge" peer link up |
| 37.889 | switch2 log | bridge,warning "bridge" peer link down |
| 38.133 | step | ether6 loses every frame, 30 to 40 s |
| 38.888 | switch2 log | bridge,info "bridge" peer link up |
| 42.860 | switch1 log | bridge,warning "bridge" peer link down |
| 43.861 | switch1 log | bridge,info "bridge" peer link up |
| 43.889 | switch2 log | bridge,warning "bridge" peer link down |
| 44.889 | switch2 log | bridge,info "bridge" peer link up |
| 48.133 | step | ether6 loses every frame, 40 to 50 s |
| 48.860 | switch1 log | bridge,warning "bridge" peer link down |
| 49.863 | switch1 log | bridge,info "bridge" peer link up |
| 49.890 | switch2 log | bridge,warning "bridge" peer link down |
| 50.890 | switch2 log | bridge,info "bridge" peer link up |
| 54.861 | switch1 log | bridge,warning "bridge" peer link down |
| 55.862 | switch1 log | bridge,info "bridge" peer link up |
| 55.890 | switch2 log | bridge,warning "bridge" peer link down |
| 56.890 | switch2 log | bridge,info "bridge" peer link up |
| 58.133 | step | ether6 loses every frame, 50 to 60 s |
| 60.861 | switch1 log | bridge,warning "bridge" peer link down |
| 61.862 | switch1 log | bridge,info "bridge" peer link up |
| 61.891 | switch2 log | bridge,warning "bridge" peer link down |
| 62.890 | switch2 log | bridge,info "bridge" peer link up |
| 66.862 | switch1 log | bridge,warning "bridge" peer link down |
| 67.863 | switch1 log | bridge,info "bridge" peer link up |
| 67.892 | switch2 log | bridge,warning "bridge" peer link down |
| 68.133 | step | ether6 loses every frame, 60 to 70 s |
| 68.892 | switch2 log | bridge,info "bridge" peer link up |
| 72.863 | switch1 log | bridge,warning "bridge" peer link down |
| 73.874 | switch1 log | bridge,info "bridge" peer link up |
| 73.893 | switch2 log | bridge,warning "bridge" peer link down |
| 74.892 | switch2 log | bridge,info "bridge" peer link up |
| 78.134 | step | ether6 loses every frame, 70 to 80 s |
| 78.872 | switch1 log | bridge,warning "bridge" peer link down |
| 79.876 | switch1 log | bridge,info "bridge" peer link up |
| 79.893 | switch2 log | bridge,warning "bridge" peer link down |
| 80.892 | switch2 log | bridge,info "bridge" peer link up |
| 84.882 | switch1 log | bridge,warning "bridge" peer link down |
| 85.880 | switch1 log | bridge,info "bridge" peer link up |
| 85.894 | switch2 log | bridge,warning "bridge" peer link down |
| 86.892 | switch2 log | bridge,info "bridge" peer link up |
| 88.134 | step | ether6 loses every frame, 80 to 90 s |
| 90.883 | switch1 log | bridge,warning "bridge" peer link down |
| 91.894 | switch1 log | bridge,info "bridge" peer link up |
| 91.894 | switch2 log | bridge,warning "bridge" peer link down |
| 92.894 | switch2 log | bridge,info "bridge" peer link up |
| 96.894 | switch1 log | bridge,warning "bridge" peer link down |
| 97.894 | switch2 log | bridge,warning "bridge" peer link down |
| 97.904 | switch1 log | bridge,info "bridge" peer link up |
| 98.134 | step | ether6 loses every frame, 90 to 100 s |
| 98.896 | switch2 log | bridge,info "bridge" peer link up |
| 98.897 | switch1 log | bridge,info "bridge" peer connected |
| 98.897 | switch1 log | bridge,info "bridge" peer becomes primary 02:00:00:11:01:01 |
| 98.897 | switch2 log | bridge,info "bridge" peer connected |
| 98.897 | switch2 log | bridge,info "bridge" peer becomes secondary 02:00:00:11:01:01 |
| 98.925 | host1-to-mac-move-host | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source |
| 98.925 | mac-move-host-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 99.879 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 99.879 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 108.135 | step | ether6 loses every frame, 100 to 110 s |
| 118.135 | step | ether6 loses every frame, 110 to 120 s |
| 128.313 | state | ether6 loses every frame, 110 to 120 s pass |
| 128.313 | step | ether6 loss cleared |
| 128.336 | fault | removed the rule for switch1:eth5, 1106 packets dropped |
| 128.749 | recovery | full lab state after clearing the rule is fail |
| 129.369 | recovery | full lab state after clearing the rule is fail |
| 129.993 | recovery | full lab state after clearing the rule is fail |
| 130.606 | recovery | full lab state after clearing the rule is fail |
| 131.243 | recovery | full lab state after clearing the rule is fail |
| 131.874 | recovery | full lab state after clearing the rule is fail |
| 132.505 | recovery | full lab state after clearing the rule is fail |
| 133.130 | recovery | full lab state after clearing the rule is fail |
| 133.761 | recovery | full lab state after clearing the rule is fail |
| 134.384 | recovery | full lab state after clearing the rule is fail |
| 135.010 | recovery | full lab state after clearing the rule is fail |
| 135.631 | recovery | full lab state after clearing the rule is fail |
| 136.268 | recovery | full lab state after clearing the rule is fail |
| 136.891 | recovery | full lab state after clearing the rule is fail |
| 137.512 | recovery | full lab state after clearing the rule is fail |
| 138.148 | recovery | full lab state after clearing the rule is fail |
| 138.757 | recovery | full lab state after clearing the rule is fail |
| 139.375 | recovery | full lab state after clearing the rule is fail |
| 140.000 | recovery | full lab state after clearing the rule is fail |
| 140.610 | recovery | full lab state after clearing the rule is fail |
| 141.234 | recovery | full lab state after clearing the rule is fail |
| 141.845 | recovery | full lab state after clearing the rule is fail |
| 142.464 | recovery | full lab state after clearing the rule is fail |
| 143.088 | recovery | full lab state after clearing the rule is fail |
| 143.718 | recovery | full lab state after clearing the rule is fail |
| 144.320 | recovery | full lab state after clearing the rule is fail |
| 144.957 | recovery | full lab state after clearing the rule is fail |
| 145.589 | recovery | full lab state after clearing the rule is fail |
| 146.224 | recovery | full lab state after clearing the rule is fail |
| 146.845 | recovery | full lab state after clearing the rule is fail |
| 147.465 | recovery | full lab state after clearing the rule is fail |
| 148.113 | recovery | full lab state after clearing the rule is fail |
| 148.726 | recovery | full lab state after clearing the rule is fail |
| 149.358 | recovery | full lab state after clearing the rule is fail |
| 149.977 | recovery | full lab state after clearing the rule is fail |
| 150.607 | recovery | full lab state after clearing the rule is fail |
| 151.252 | recovery | full lab state after clearing the rule is fail |
| 151.872 | recovery | full lab state after clearing the rule is fail |
| 152.493 | recovery | full lab state after clearing the rule is fail |
| 153.118 | recovery | full lab state after clearing the rule is fail |
| 153.729 | recovery | full lab state after clearing the rule is pass |
| 158.729 | step | Peer bond recovery |
| 161.730 | state | MLAG-state sampling stopped |
| 161.730 | steps | last step ended |
| 162.720 | state | check after the steps: pass |
| 162.720 | state | Both peers run RouterOS 7.26rc4. pass |
| 162.720 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 162.720 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 162.720 | state | Both peers use the LACP bond as their peer port. pass |
| 162.720 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| 162.720 | state | Both peer bond members forward on both peers. pass |
| 162.720 | streams | measurement ended; captures wait for final replies |
| 163.232 | stopped | captures and streams stopped |
| 163.260 | switch1 log | script,info networka peer-member-two-way-loss end |
| 163.290 | switch2 log | script,info networka peer-member-two-way-loss end |
| 163.292 | switch log | marker 'networka peer-member-two-way-loss end' written on switch1, switch2 |
