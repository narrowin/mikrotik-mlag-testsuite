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

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Both peer bond members forwarding | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → mac-move-host:bond0 | 4 s | 767 at one ping every 100 ms | 79.664 to 79.872 s | fail |
| ether6 loses every frame, 0 to 10 s | mac-move-host:bond0 → host1:bond0 | 4 s | 383 at one ping every 100 ms | 70.408 to 79.8942 s | fail |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → mac-move-host:bond0 | 4 s | 767 at one ping every 100 ms | 79.664 to 79.872 s | fail |
| ether6 loses every frame, 10 to 20 s | mac-move-host:bond0 → host1:bond0 | 4 s | 383 at one ping every 100 ms | 70.408 to 79.8942 s | fail |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → mac-move-host:bond0 | 4 s | 767 at one ping every 100 ms | 79.664 to 79.872 s | fail |
| ether6 loses every frame, 20 to 30 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 383 pings recorded lost, 57 sent in this step (configured interval 100 ms) | 70.408 to 79.8942 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → mac-move-host:bond0 | 4 s | 767 at one ping every 100 ms | 79.664 to 79.872 s | fail |
| ether6 loses every frame, 30 to 40 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 383 pings recorded lost, 48 sent in this step (configured interval 100 ms) | 70.408 to 79.8942 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → mac-move-host:bond0 | 4 s | 767 at one ping every 100 ms | 79.664 to 79.872 s | fail |
| ether6 loses every frame, 40 to 50 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 383 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 70.408 to 79.8942 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → mac-move-host:bond0 | 4 s | 767 at one ping every 100 ms | 79.664 to 79.872 s | fail |
| ether6 loses every frame, 50 to 60 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 383 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 70.408 to 79.8942 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → mac-move-host:bond0 | 4 s | 767 at one ping every 100 ms | 79.664 to 79.872 s | fail |
| ether6 loses every frame, 60 to 70 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 383 pings recorded lost, 81 sent in this step (configured interval 100 ms) | 70.408 to 79.8942 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → mac-move-host:bond0 | 4 s | 767 at one ping every 100 ms | 79.664 to 79.872 s | fail |
| ether6 loses every frame, 70 to 80 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 383 pings recorded lost, 6 sent in this step (configured interval 100 ms) | 70.408 to 79.8942 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → mac-move-host:bond0 | 4 s | 5 at one ping every 100 ms | 0.416002 to 0.623979 s | pass |
| ether6 loses every frame, 80 to 90 s | mac-move-host:bond0 → host1:bond0 | 4 s | 5 at one ping every 100 ms | 0.415999 to 0.623996 s | pass |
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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 158 samples, 0 unreachable, longest interval 1.00023 s.
- switch2 · 158 samples, 0 unreachable, longest interval 1.00023 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.294 | 3.706 | 144 | 112 |
| switch1 | ether2 | -0.294 | 3.706 | 7 | 5 |
| switch1 | ether3 | -0.294 | 3.706 | 52 | 121 |
| switch1 | ether4 | -0.294 | 3.706 | 54 | 47 |
| switch1 | ether5 | -0.294 | 3.706 | 11 | 0 |
| switch1 | ether6 | -0.294 | 3.706 | 102 | 30 |
| switch1 | host1 | -0.294 | 3.706 | 52 | 121 |
| switch1 | host2 | -0.294 | 3.706 | 54 | 47 |
| switch1 | lo | -0.294 | 3.706 | 1 | 1 |
| switch1 | mgmt | -0.294 | 3.706 | 146 | 114 |
| switch1 | peer-bond | -0.294 | 3.706 | 109 | 35 |
| switch2 | ether1 | -0.294 | 3.706 | 142 | 111 |
| switch2 | ether2 | -0.294 | 3.706 | 5 | 7 |
| switch2 | ether3 | -0.294 | 3.706 | 91 | 12 |
| switch2 | ether4 | -0.294 | 3.706 | 17 | 12 |
| switch2 | ether5 | -0.294 | 3.706 | 82 | 75 |
| switch2 | ether6 | -0.294 | 3.706 | 30 | 102 |
| switch2 | host1 | -0.294 | 3.706 | 91 | 12 |
| switch2 | host2 | -0.294 | 3.706 | 17 | 12 |
| switch2 | lo | -0.294 | 3.706 | 1 | 1 |
| switch2 | mgmt | -0.294 | 3.706 | 144 | 112 |
| switch2 | peer-bond | -0.294 | 3.706 | 35 | 109 |

**Both peer bond members forwarding**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.706 | 7.707 | 36 | 28 |
| switch1 | ether2 | 3.706 | 7.707 | 1 | 1 |
| switch1 | ether3 | 3.706 | 7.707 | 43 | 121 |
| switch1 | ether4 | 3.706 | 7.707 | 43 | 43 |
| switch1 | ether5 | 3.706 | 7.707 | 3 | 0 |
| switch1 | ether6 | 3.706 | 7.707 | 89 | 10 |
| switch1 | host1 | 3.706 | 7.707 | 43 | 121 |
| switch1 | host2 | 3.706 | 7.707 | 43 | 43 |
| switch1 | mgmt | 3.706 | 7.707 | 36 | 27 |
| switch1 | peer-bond | 3.706 | 7.707 | 90 | 11 |
| switch2 | ether1 | 3.706 | 7.707 | 35 | 26 |
| switch2 | ether2 | 3.706 | 7.707 | 1 | 1 |
| switch2 | ether3 | 3.706 | 7.707 | 83 | 4 |
| switch2 | ether4 | 3.706 | 7.707 | 5 | 4 |
| switch2 | ether5 | 3.706 | 7.707 | 80 | 79 |
| switch2 | ether6 | 3.706 | 7.707 | 10 | 89 |
| switch2 | host1 | 3.706 | 7.707 | 83 | 4 |
| switch2 | host2 | 3.706 | 7.707 | 5 | 4 |
| switch2 | mgmt | 3.706 | 7.707 | 35 | 26 |
| switch2 | peer-bond | 3.706 | 7.707 | 11 | 90 |

**ether6 loses every frame, 0 to 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.707 | 17.707 | 90 | 63 |
| switch1 | ether2 | 7.707 | 17.707 | 1 | 1 |
| switch1 | ether3 | 7.707 | 17.707 | 105 | 298 |
| switch1 | ether4 | 7.707 | 17.707 | 105 | 106 |
| switch1 | ether6 | 7.707 | 17.707 | 231 | 20 |
| switch1 | host1 | 7.707 | 17.707 | 105 | 298 |
| switch1 | host2 | 7.707 | 17.707 | 105 | 106 |
| switch1 | mgmt | 7.707 | 17.707 | 90 | 63 |
| switch1 | peer-bond | 7.707 | 17.707 | 232 | 21 |
| switch2 | ether1 | 7.707 | 17.708 | 94 | 66 |
| switch2 | ether2 | 7.707 | 17.708 | 1 | 1 |
| switch2 | ether3 | 7.707 | 17.708 | 108 | 10 |
| switch2 | ether4 | 7.707 | 17.708 | 9 | 10 |
| switch2 | ether5 | 7.707 | 17.708 | 6 | 99 |
| switch2 | ether6 | 7.707 | 17.708 | 20 | 6 |
| switch2 | host1 | 7.707 | 17.708 | 108 | 10 |
| switch2 | host2 | 7.707 | 17.708 | 9 | 10 |
| switch2 | mgmt | 7.707 | 17.708 | 94 | 66 |
| switch2 | peer-bond | 7.707 | 17.708 | 21 | 7 |

**ether6 loses every frame, 10 to 20 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.707 | 27.708 | 113 | 82 |
| switch1 | ether2 | 17.707 | 27.708 | 1 | 1 |
| switch1 | ether3 | 17.707 | 27.708 | 107 | 251 |
| switch1 | ether4 | 17.707 | 27.708 | 155 | 107 |
| switch1 | ether5 | 17.707 | 27.708 | 51 | 0 |
| switch1 | ether6 | 17.707 | 27.708 | 185 | 19 |
| switch1 | bridge | 17.707 | 27.708 | 2 | 0 |
| switch1 | host1 | 17.707 | 27.708 | 107 | 251 |
| switch1 | host2 | 17.707 | 27.708 | 155 | 107 |
| switch1 | mgmt | 17.707 | 27.708 | 112 | 81 |
| switch1 | peer-bond | 17.707 | 27.708 | 186 | 20 |
| switch2 | ether1 | 17.708 | 27.709 | 111 | 80 |
| switch2 | ether2 | 17.708 | 27.709 | 1 | 1 |
| switch2 | ether3 | 17.708 | 27.709 | 62 | 11 |
| switch2 | ether4 | 17.708 | 27.709 | 13 | 11 |
| switch2 | ether5 | 17.708 | 27.709 | 1 | 98 |
| switch2 | ether6 | 17.708 | 27.709 | 19 | 0 |
| switch2 | bridge | 17.708 | 27.709 | 2 | 0 |
| switch2 | host1 | 17.708 | 27.709 | 62 | 11 |
| switch2 | host2 | 17.708 | 27.709 | 13 | 11 |
| switch2 | mgmt | 17.708 | 27.709 | 110 | 79 |
| switch2 | peer-bond | 17.708 | 27.709 | 20 | 1 |

**ether6 loses every frame, 20 to 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 27.708 | 37.709 | 97 | 68 |
| switch1 | ether2 | 27.708 | 37.709 | 1 | 0 |
| switch1 | ether3 | 27.708 | 37.709 | 149 | 242 |
| switch1 | ether4 | 27.708 | 37.709 | 230 | 106 |
| switch1 | ether5 | 27.708 | 37.709 | 123 | 0 |
| switch1 | ether6 | 27.708 | 37.709 | 159 | 47 |
| switch1 | bridge | 27.708 | 37.709 | 4 | 0 |
| switch1 | host1 | 27.708 | 37.709 | 149 | 242 |
| switch1 | host2 | 27.708 | 37.709 | 230 | 106 |
| switch1 | lo | 27.708 | 37.709 | 1 | 1 |
| switch1 | mgmt | 27.708 | 37.709 | 99 | 70 |
| switch1 | peer-bond | 27.708 | 37.709 | 160 | 47 |
| switch2 | ether1 | 27.709 | 37.709 | 93 | 66 |
| switch2 | ether2 | 27.709 | 37.709 | 0 | 1 |
| switch2 | ether3 | 27.709 | 37.709 | 9 | 9 |
| switch2 | ether4 | 27.709 | 37.709 | 9 | 9 |
| switch2 | ether5 | 27.709 | 37.709 | 6 | 65 |
| switch2 | ether6 | 27.709 | 37.709 | 47 | 0 |
| switch2 | bridge | 27.709 | 37.709 | 4 | 0 |
| switch2 | host1 | 27.709 | 37.709 | 9 | 9 |
| switch2 | host2 | 27.709 | 37.709 | 9 | 9 |
| switch2 | lo | 27.709 | 37.709 | 1 | 1 |
| switch2 | mgmt | 27.709 | 37.709 | 95 | 68 |
| switch2 | peer-bond | 27.709 | 37.709 | 47 | 1 |

**ether6 loses every frame, 30 to 40 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.709 | 47.710 | 97 | 68 |
| switch1 | ether2 | 37.709 | 47.710 | 0 | 1 |
| switch1 | ether3 | 37.709 | 47.710 | 169 | 265 |
| switch1 | ether4 | 37.709 | 47.710 | 248 | 108 |
| switch1 | ether5 | 37.709 | 47.710 | 141 | 0 |
| switch1 | ether6 | 37.709 | 47.710 | 185 | 71 |
| switch1 | bridge | 37.709 | 47.710 | 4 | 0 |
| switch1 | host1 | 37.709 | 47.710 | 169 | 265 |
| switch1 | host2 | 37.709 | 47.710 | 248 | 108 |
| switch1 | mgmt | 37.709 | 47.710 | 97 | 68 |
| switch1 | peer-bond | 37.709 | 47.710 | 185 | 72 |
| switch2 | ether1 | 37.709 | 47.710 | 94 | 64 |
| switch2 | ether2 | 37.709 | 47.710 | 1 | 0 |
| switch2 | ether3 | 37.709 | 47.710 | 9 | 10 |
| switch2 | ether4 | 37.709 | 47.710 | 9 | 10 |
| switch2 | ether5 | 37.709 | 47.710 | 0 | 62 |
| switch2 | ether6 | 37.709 | 47.710 | 71 | 0 |
| switch2 | bridge | 37.709 | 47.710 | 4 | 0 |
| switch2 | host1 | 37.709 | 47.710 | 9 | 10 |
| switch2 | host2 | 37.709 | 47.710 | 9 | 10 |
| switch2 | mgmt | 37.709 | 47.710 | 94 | 64 |
| switch2 | peer-bond | 37.709 | 47.710 | 72 | 0 |

**ether6 loses every frame, 40 to 50 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.710 | 57.711 | 98 | 68 |
| switch1 | ether2 | 47.710 | 57.711 | 2 | 1 |
| switch1 | ether3 | 47.710 | 57.711 | 116 | 213 |
| switch1 | ether4 | 47.710 | 57.711 | 219 | 107 |
| switch1 | ether5 | 47.710 | 57.711 | 115 | 0 |
| switch1 | ether6 | 47.710 | 57.711 | 135 | 21 |
| switch1 | bridge | 47.710 | 57.711 | 2 | 0 |
| switch1 | host1 | 47.710 | 57.711 | 116 | 213 |
| switch1 | host2 | 47.710 | 57.711 | 219 | 107 |
| switch1 | mgmt | 47.710 | 57.711 | 97 | 67 |
| switch1 | peer-bond | 47.710 | 57.711 | 137 | 22 |
| switch2 | ether1 | 47.710 | 57.711 | 96 | 67 |
| switch2 | ether2 | 47.710 | 57.711 | 1 | 2 |
| switch2 | ether3 | 47.710 | 57.711 | 9 | 10 |
| switch2 | ether4 | 47.710 | 57.711 | 9 | 10 |
| switch2 | ether5 | 47.710 | 57.711 | 1 | 10 |
| switch2 | ether6 | 47.710 | 57.711 | 21 | 0 |
| switch2 | bridge | 47.710 | 57.711 | 2 | 0 |
| switch2 | host1 | 47.710 | 57.711 | 9 | 10 |
| switch2 | host2 | 47.710 | 57.711 | 9 | 10 |
| switch2 | mgmt | 47.710 | 57.711 | 96 | 66 |
| switch2 | peer-bond | 47.710 | 57.711 | 22 | 2 |

**ether6 loses every frame, 50 to 60 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 57.711 | 67.712 | 98 | 67 |
| switch1 | ether3 | 57.711 | 67.712 | 120 | 213 |
| switch1 | ether4 | 57.711 | 67.712 | 217 | 106 |
| switch1 | ether5 | 57.711 | 67.712 | 111 | 0 |
| switch1 | ether6 | 57.711 | 67.712 | 133 | 19 |
| switch1 | bridge | 57.711 | 67.712 | 4 | 0 |
| switch1 | host1 | 57.711 | 67.712 | 120 | 213 |
| switch1 | host2 | 57.711 | 67.712 | 217 | 106 |
| switch1 | lo | 57.711 | 67.712 | 1 | 1 |
| switch1 | mgmt | 57.711 | 67.712 | 100 | 69 |
| switch1 | peer-bond | 57.711 | 67.712 | 133 | 19 |
| switch2 | ether1 | 57.711 | 67.712 | 98 | 67 |
| switch2 | ether3 | 57.711 | 67.712 | 9 | 9 |
| switch2 | ether4 | 57.711 | 67.712 | 9 | 9 |
| switch2 | ether5 | 57.711 | 67.712 | 5 | 9 |
| switch2 | ether6 | 57.711 | 67.712 | 19 | 0 |
| switch2 | bridge | 57.711 | 67.712 | 4 | 0 |
| switch2 | host1 | 57.711 | 67.712 | 9 | 9 |
| switch2 | host2 | 57.711 | 67.712 | 9 | 9 |
| switch2 | lo | 57.711 | 67.712 | 1 | 1 |
| switch2 | mgmt | 57.711 | 67.712 | 99 | 68 |
| switch2 | peer-bond | 57.711 | 67.712 | 19 | 0 |

**ether6 loses every frame, 60 to 70 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 67.712 | 77.713 | 97 | 68 |
| switch1 | ether2 | 67.712 | 77.713 | 1 | 0 |
| switch1 | ether3 | 67.712 | 77.713 | 188 | 287 |
| switch1 | ether4 | 67.712 | 77.713 | 250 | 106 |
| switch1 | ether5 | 67.712 | 77.713 | 145 | 0 |
| switch1 | ether6 | 67.712 | 77.713 | 205 | 93 |
| switch1 | bridge | 67.712 | 77.713 | 4 | 0 |
| switch1 | host1 | 67.712 | 77.713 | 188 | 287 |
| switch1 | host2 | 67.712 | 77.713 | 250 | 106 |
| switch1 | mgmt | 67.712 | 77.713 | 97 | 67 |
| switch1 | peer-bond | 67.712 | 77.713 | 206 | 93 |
| switch2 | ether1 | 67.712 | 77.713 | 99 | 67 |
| switch2 | ether2 | 67.712 | 77.713 | 0 | 1 |
| switch2 | ether3 | 67.712 | 77.713 | 9 | 10 |
| switch2 | ether4 | 67.712 | 77.713 | 9 | 10 |
| switch2 | ether5 | 67.712 | 77.713 | 1 | 83 |
| switch2 | ether6 | 67.712 | 77.713 | 93 | 0 |
| switch2 | bridge | 67.712 | 77.713 | 4 | 0 |
| switch2 | host1 | 67.712 | 77.713 | 9 | 10 |
| switch2 | host2 | 67.712 | 77.713 | 9 | 10 |
| switch2 | mgmt | 67.712 | 77.713 | 99 | 67 |
| switch2 | peer-bond | 67.712 | 77.713 | 93 | 1 |

**ether6 loses every frame, 70 to 80 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 77.713 | 87.714 | 92 | 68 |
| switch1 | ether2 | 77.713 | 87.714 | 1 | 8 |
| switch1 | ether3 | 77.713 | 87.714 | 123 | 219 |
| switch1 | ether4 | 77.713 | 87.714 | 218 | 106 |
| switch1 | ether5 | 77.713 | 87.714 | 112 | 0 |
| switch1 | ether6 | 77.713 | 87.714 | 146 | 24 |
| switch1 | bridge | 77.713 | 87.714 | 2 | 0 |
| switch1 | host1 | 77.713 | 87.714 | 123 | 219 |
| switch1 | host2 | 77.713 | 87.714 | 218 | 106 |
| switch1 | mgmt | 77.713 | 87.714 | 92 | 68 |
| switch1 | peer-bond | 77.713 | 87.714 | 147 | 32 |
| switch2 | ether1 | 77.713 | 87.714 | 92 | 65 |
| switch2 | ether2 | 77.713 | 87.714 | 8 | 1 |
| switch2 | ether3 | 77.713 | 87.714 | 9 | 9 |
| switch2 | ether4 | 77.713 | 87.714 | 9 | 9 |
| switch2 | ether5 | 77.713 | 87.714 | 0 | 17 |
| switch2 | ether6 | 77.713 | 87.714 | 24 | 0 |
| switch2 | bridge | 77.713 | 87.714 | 2 | 0 |
| switch2 | host1 | 77.713 | 87.714 | 9 | 9 |
| switch2 | host2 | 77.713 | 87.714 | 9 | 9 |
| switch2 | mgmt | 77.713 | 87.714 | 92 | 65 |
| switch2 | peer-bond | 77.713 | 87.714 | 32 | 1 |

**ether6 loses every frame, 80 to 90 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 87.714 | 97.715 | 99 | 69 |
| switch1 | ether2 | 87.714 | 97.715 | 216 | 64 |
| switch1 | ether3 | 87.714 | 97.715 | 148 | 293 |
| switch1 | ether4 | 87.714 | 97.715 | 131 | 106 |
| switch1 | ether5 | 87.714 | 97.715 | 25 | 0 |
| switch1 | ether6 | 87.714 | 97.715 | 2 | 1 |
| switch1 | bridge | 87.714 | 97.715 | 3 | 0 |
| switch1 | host1 | 87.714 | 97.715 | 148 | 293 |
| switch1 | host2 | 87.714 | 97.715 | 131 | 106 |
| switch1 | lo | 87.714 | 97.715 | 1 | 1 |
| switch1 | mgmt | 87.714 | 97.715 | 100 | 70 |
| switch1 | peer-bond | 87.714 | 97.715 | 218 | 65 |
| switch2 | ether1 | 87.714 | 97.715 | 100 | 68 |
| switch2 | ether2 | 87.714 | 97.715 | 64 | 216 |
| switch2 | ether3 | 87.714 | 97.715 | 155 | 12 |
| switch2 | ether4 | 87.714 | 97.715 | 12 | 12 |
| switch2 | ether5 | 87.714 | 97.715 | 191 | 191 |
| switch2 | ether6 | 87.714 | 97.715 | 1 | 0 |
| switch2 | bridge | 87.714 | 97.715 | 4 | 0 |
| switch2 | host1 | 87.714 | 97.715 | 155 | 12 |
| switch2 | host2 | 87.714 | 97.715 | 12 | 12 |
| switch2 | lo | 87.714 | 97.715 | 1 | 1 |
| switch2 | mgmt | 87.714 | 97.715 | 102 | 70 |
| switch2 | peer-bond | 87.714 | 97.715 | 65 | 216 |

**ether6 loses every frame, 90 to 100 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 97.715 | 107.716 | 95 | 68 |
| switch1 | ether2 | 97.715 | 107.716 | 216 | 25 |
| switch1 | ether3 | 97.715 | 107.716 | 106 | 299 |
| switch1 | ether4 | 97.715 | 107.716 | 106 | 107 |
| switch1 | ether5 | 97.715 | 107.716 | 1 | 0 |
| switch1 | host1 | 97.715 | 107.716 | 106 | 299 |
| switch1 | host2 | 97.715 | 107.716 | 106 | 107 |
| switch1 | mgmt | 97.715 | 107.716 | 95 | 68 |
| switch1 | peer-bond | 97.715 | 107.716 | 216 | 25 |
| switch2 | ether1 | 97.715 | 107.716 | 93 | 65 |
| switch2 | ether2 | 97.715 | 107.716 | 25 | 216 |
| switch2 | ether3 | 97.715 | 107.716 | 203 | 11 |
| switch2 | ether4 | 97.715 | 107.716 | 10 | 10 |
| switch2 | ether5 | 97.715 | 107.716 | 193 | 194 |
| switch2 | host1 | 97.715 | 107.716 | 203 | 11 |
| switch2 | host2 | 97.715 | 107.716 | 10 | 10 |
| switch2 | mgmt | 97.715 | 107.716 | 93 | 65 |
| switch2 | peer-bond | 97.715 | 107.716 | 25 | 216 |

**ether6 loses every frame, 100 to 110 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 107.716 | 117.717 | 92 | 68 |
| switch1 | ether2 | 107.716 | 117.717 | 217 | 25 |
| switch1 | ether3 | 107.716 | 117.717 | 105 | 297 |
| switch1 | ether4 | 107.716 | 117.717 | 105 | 105 |
| switch1 | ether6 | 107.716 | 117.717 | 1 | 0 |
| switch1 | host1 | 107.716 | 117.717 | 105 | 297 |
| switch1 | host2 | 107.716 | 117.717 | 105 | 105 |
| switch1 | mgmt | 107.716 | 117.717 | 92 | 68 |
| switch1 | peer-bond | 107.716 | 117.717 | 218 | 25 |
| switch2 | ether1 | 107.716 | 117.717 | 96 | 67 |
| switch2 | ether2 | 107.716 | 117.717 | 27 | 218 |
| switch2 | ether3 | 107.716 | 117.717 | 203 | 11 |
| switch2 | ether4 | 107.716 | 117.717 | 10 | 10 |
| switch2 | ether5 | 107.716 | 117.717 | 193 | 193 |
| switch2 | host1 | 107.716 | 117.717 | 203 | 11 |
| switch2 | host2 | 107.716 | 117.717 | 10 | 10 |
| switch2 | mgmt | 107.716 | 117.717 | 96 | 67 |
| switch2 | peer-bond | 107.716 | 117.717 | 27 | 218 |

**ether6 loses every frame, 110 to 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 117.717 | 127.717 | 90 | 67 |
| switch1 | ether2 | 117.717 | 127.717 | 223 | 29 |
| switch1 | ether3 | 117.717 | 127.717 | 111 | 299 |
| switch1 | ether4 | 117.717 | 127.717 | 111 | 107 |
| switch1 | ether5 | 117.717 | 127.717 | 7 | 0 |
| switch1 | ether6 | 117.717 | 127.717 | 1 | 1 |
| switch1 | host1 | 117.717 | 127.717 | 111 | 299 |
| switch1 | host2 | 117.717 | 127.717 | 111 | 107 |
| switch1 | lo | 117.717 | 127.717 | 1 | 1 |
| switch1 | mgmt | 117.717 | 127.717 | 92 | 69 |
| switch1 | peer-bond | 117.717 | 127.717 | 224 | 30 |
| switch2 | ether1 | 117.717 | 127.718 | 88 | 67 |
| switch2 | ether2 | 117.717 | 127.718 | 27 | 222 |
| switch2 | ether3 | 117.717 | 127.718 | 206 | 10 |
| switch2 | ether4 | 117.717 | 127.718 | 14 | 10 |
| switch2 | ether5 | 117.717 | 127.718 | 199 | 192 |
| switch2 | ether6 | 117.717 | 127.718 | 1 | 0 |
| switch2 | host1 | 117.717 | 127.718 | 206 | 10 |
| switch2 | host2 | 117.717 | 127.718 | 14 | 10 |
| switch2 | lo | 117.717 | 127.718 | 1 | 1 |
| switch2 | mgmt | 117.717 | 127.718 | 90 | 69 |
| switch2 | peer-bond | 117.717 | 127.718 | 28 | 222 |

**ether6 loss cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 127.717 | 153.720 | 1942 | 1526 |
| switch1 | ether2 | 127.717 | 153.720 | 452 | 56 |
| switch1 | ether3 | 127.717 | 153.720 | 279 | 775 |
| switch1 | ether4 | 127.717 | 153.720 | 279 | 275 |
| switch1 | ether5 | 127.717 | 153.720 | 5 | 0 |
| switch1 | ether6 | 127.717 | 153.720 | 123 | 22 |
| switch1 | host1 | 127.717 | 153.720 | 279 | 775 |
| switch1 | host2 | 127.717 | 153.720 | 279 | 275 |
| switch1 | lo | 127.717 | 153.720 | 1 | 1 |
| switch1 | mgmt | 127.717 | 153.720 | 1944 | 1528 |
| switch1 | peer-bond | 127.717 | 153.720 | 575 | 78 |
| switch2 | ether1 | 127.718 | 153.720 | 1935 | 1527 |
| switch2 | ether2 | 127.718 | 153.720 | 56 | 452 |
| switch2 | ether3 | 127.718 | 153.720 | 533 | 29 |
| switch2 | ether4 | 127.718 | 153.720 | 31 | 27 |
| switch2 | ether5 | 127.718 | 153.720 | 507 | 502 |
| switch2 | ether6 | 127.718 | 153.720 | 22 | 123 |
| switch2 | host1 | 127.718 | 153.720 | 533 | 29 |
| switch2 | host2 | 127.718 | 153.720 | 31 | 27 |
| switch2 | lo | 127.718 | 153.720 | 1 | 1 |
| switch2 | mgmt | 127.718 | 153.720 | 1937 | 1529 |
| switch2 | peer-bond | 127.718 | 153.720 | 78 | 575 |

**Peer bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 153.720 | 156.720 | 27 | 21 |
| switch1 | ether3 | 153.720 | 156.720 | 32 | 90 |
| switch1 | ether4 | 153.720 | 156.720 | 32 | 32 |
| switch1 | ether6 | 153.720 | 156.720 | 66 | 9 |
| switch1 | host1 | 153.720 | 156.720 | 32 | 90 |
| switch1 | host2 | 153.720 | 156.720 | 32 | 32 |
| switch1 | mgmt | 153.720 | 156.720 | 27 | 21 |
| switch1 | peer-bond | 153.720 | 156.720 | 66 | 9 |
| switch2 | ether1 | 153.720 | 156.720 | 27 | 21 |
| switch2 | ether3 | 153.720 | 156.720 | 61 | 3 |
| switch2 | ether4 | 153.720 | 156.720 | 3 | 3 |
| switch2 | ether5 | 153.720 | 156.720 | 58 | 58 |
| switch2 | ether6 | 153.720 | 156.720 | 9 | 66 |
| switch2 | host1 | 153.720 | 156.720 | 61 | 3 |
| switch2 | host2 | 153.720 | 156.720 | 3 | 3 |
| switch2 | mgmt | 153.720 | 156.720 | 27 | 21 |
| switch2 | peer-bond | 153.720 | 156.720 | 9 | 66 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -1.60917 to 159.201 s, switch2 -1.57664 to 159.242 s | must\_not peer link down | fail | switch1, switch2 logged it<br>2026-12-09T06:11:18.598160+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:11:24.595070+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:11:30.596169+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:11:36.596823+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:11:42.597258+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:11:48.597958+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:11:54.594976+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:12:00.598912+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:12:06.599855+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:12:12.599754+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:12:18.610800+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:12:24.620887+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:11:18.594850+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:11:24.595591+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:11:30.596450+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:11:36.596823+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:11:42.597152+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:11:48.597958+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:11:54.594889+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:12:00.599069+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:12:06.599512+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:12:12.600206+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:12:18.600628+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:12:24.601116+00:00 switch2 bridge,warning "bridge" peer link down |
| Whole test | switch1 -1.60917 to 159.201 s, switch2 -1.57664 to 159.242 s | must\_not heartbeat timeout | fail | switch2 logged it<br>2026-12-09T06:11:18.593140+00:00 switch2 bridge,warning MLAG: remote heartbeat timeout |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.863 | test | peer-member-one-way-loss started in lab small-bonded-peer-link-production |
| -7.052 | state | lab state before the test, try 1: fail |
| -1.640 | state | lab state before the test, try 2: pass |
| -1.609 | switch1 log | script,info networka peer-member-one-way-loss start |
| -1.577 | switch2 log | script,info networka peer-member-one-way-loss start |
| -1.575 | switch log | marker 'networka peer-member-one-way-loss start' written on switch1, switch2 |
| -0.295 | state | check before the steps: pass |
| -0.295 | state | Both peers run RouterOS 7.26rc1. pass |
| -0.295 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.295 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.295 | state | Both peers use the LACP bond as their peer port. pass |
| -0.295 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| -0.295 | state | Both peer bond members forward on both peers. pass |
| -0.295 | state | watching MLAG state on switch1, switch2 |
| -0.294 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.294 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.087 | capture | started at host1:bond0 |
| -0.087 | capture | started at host2:bond0 |
| -0.087 | capture | started at mac-move-host:bond0 |
| -0.033 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.030 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.027 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.022 | quiet window | clean |
| 4.022 | step | Both peer bond members forwarding |
| 8.023 | step | ether6 loses every frame, 0 to 10 s |
| 8.045 | fault | applying the rule for switch1:eth5 on switch1:eth5 |
| 8.055 | fault | read back the rule for switch1:eth5 |
| 8.108 | host1-to-mac-move-host | 767 pings lost at one ping every 100 ms, traffic stopped for 79.664 to 79.872 s, request absent at destination |
| 8.108 | mac-move-host-to-host1 | Diagnostic only: 383 pings recorded lost (configured interval 100 ms), observed outage bounds 70.408 to 79.8942 s, reply absent at source, request absent at destination |
| 18.210 | state | ether6 loses every frame, 0 to 10 s pass |
| 18.210 | step | ether6 loses every frame, 10 to 20 s |
| 22.682 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 22.684 | switch2 log | bridge,warning "bridge" peer link down |
| 22.686 | switch1 log | bridge,warning "bridge" peer disconnected |
| 22.687 | switch1 log | bridge,warning "bridge" peer link down |
| 22.708 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 22.708 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 23.686 | switch2 log | bridge,info "bridge" peer link up |
| 23.686 | switch1 log | bridge,info "bridge" peer link up |
| 28.210 | step | ether6 loses every frame, 20 to 30 s |
| 28.684 | switch1 log | bridge,warning "bridge" peer link down |
| 28.685 | switch2 log | bridge,warning "bridge" peer link down |
| 29.686 | switch2 log | bridge,info "bridge" peer link up |
| 29.689 | switch1 log | bridge,info "bridge" peer link up |
| 34.686 | switch1 log | bridge,warning "bridge" peer link down |
| 34.686 | switch2 log | bridge,warning "bridge" peer link down |
| 35.685 | switch2 log | bridge,info "bridge" peer link up |
| 35.687 | switch1 log | bridge,info "bridge" peer link up |
| 38.210 | step | ether6 loses every frame, 30 to 40 s |
| 40.686 | switch2 log | bridge,warning "bridge" peer link down |
| 40.686 | switch1 log | bridge,warning "bridge" peer link down |
| 41.687 | switch1 log | bridge,info "bridge" peer link up |
| 41.687 | switch2 log | bridge,info "bridge" peer link up |
| 46.686 | switch2 log | bridge,warning "bridge" peer link down |
| 46.687 | switch1 log | bridge,warning "bridge" peer link down |
| 47.687 | switch1 log | bridge,info "bridge" peer link up |
| 47.688 | switch2 log | bridge,info "bridge" peer link up |
| 48.211 | step | ether6 loses every frame, 40 to 50 s |
| 52.687 | switch2 log | bridge,warning "bridge" peer link down |
| 52.687 | switch1 log | bridge,warning "bridge" peer link down |
| 53.689 | switch2 log | bridge,info "bridge" peer link up |
| 53.691 | switch1 log | bridge,info "bridge" peer link up |
| 58.211 | step | ether6 loses every frame, 50 to 60 s |
| 58.684 | switch2 log | bridge,warning "bridge" peer link down |
| 58.684 | switch1 log | bridge,warning "bridge" peer link down |
| 59.685 | switch1 log | bridge,info "bridge" peer link up |
| 59.689 | switch2 log | bridge,info "bridge" peer link up |
| 64.688 | switch1 log | bridge,warning "bridge" peer link down |
| 64.688 | switch2 log | bridge,warning "bridge" peer link down |
| 65.689 | switch2 log | bridge,info "bridge" peer link up |
| 65.690 | switch1 log | bridge,info "bridge" peer link up |
| 68.211 | step | ether6 loses every frame, 60 to 70 s |
| 70.689 | switch2 log | bridge,warning "bridge" peer link down |
| 70.689 | switch1 log | bridge,warning "bridge" peer link down |
| 71.689 | switch2 log | bridge,info "bridge" peer link up |
| 71.690 | switch1 log | bridge,info "bridge" peer link up |
| 76.689 | switch1 log | bridge,warning "bridge" peer link down |
| 76.690 | switch2 log | bridge,warning "bridge" peer link down |
| 77.690 | switch2 log | bridge,info "bridge" peer link up |
| 77.701 | switch1 log | bridge,info "bridge" peer link up |
| 78.211 | step | ether6 loses every frame, 70 to 80 s |
| 82.690 | switch2 log | bridge,warning "bridge" peer link down |
| 82.700 | switch1 log | bridge,warning "bridge" peer link down |
| 83.691 | switch2 log | bridge,info "bridge" peer link up |
| 83.707 | switch1 log | bridge,info "bridge" peer link up |
| 88.212 | step | ether6 loses every frame, 80 to 90 s |
| 88.690 | switch2 log | bridge,warning "bridge" peer link down |
| 88.710 | switch1 log | bridge,warning "bridge" peer link down |
| 89.702 | switch2 log | bridge,info "bridge" peer link up |
| 89.714 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 89.714 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 89.716 | switch1 log | bridge,info "bridge" peer link up |
| 89.716 | switch1 log | bridge,info "bridge" peer connected |
| 89.716 | switch2 log | bridge,info "bridge" peer connected |
| 89.716 | switch2 log | bridge,info "bridge" peer becomes secondary 02:00:00:11:01:01 |
| 89.717 | switch1 log | bridge,info "bridge" peer becomes primary 02:00:00:11:01:01 |
| 89.748 | host1-to-mac-move-host | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.624 s, reply absent at source |
| 89.772 | mac-move-host-to-host1 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.624 s, request absent at destination |
| 98.212 | step | ether6 loses every frame, 90 to 100 s |
| 108.212 | step | ether6 loses every frame, 100 to 110 s |
| 118.212 | step | ether6 loses every frame, 110 to 120 s |
| 128.538 | state | ether6 loses every frame, 110 to 120 s pass |
| 128.538 | step | ether6 loss cleared |
| 128.550 | fault | removed the rule for switch1:eth5, 1377 packets dropped |
| 128.976 | recovery | full lab state after clearing the rule is fail |
| 129.579 | recovery | full lab state after clearing the rule is fail |
| 130.190 | recovery | full lab state after clearing the rule is fail |
| 130.806 | recovery | full lab state after clearing the rule is fail |
| 131.416 | recovery | full lab state after clearing the rule is fail |
| 132.039 | recovery | full lab state after clearing the rule is fail |
| 132.648 | recovery | full lab state after clearing the rule is fail |
| 133.257 | recovery | full lab state after clearing the rule is fail |
| 133.881 | recovery | full lab state after clearing the rule is fail |
| 134.502 | recovery | full lab state after clearing the rule is fail |
| 135.111 | recovery | full lab state after clearing the rule is fail |
| 135.742 | recovery | full lab state after clearing the rule is fail |
| 136.353 | recovery | full lab state after clearing the rule is fail |
| 136.978 | recovery | full lab state after clearing the rule is fail |
| 137.597 | recovery | full lab state after clearing the rule is fail |
| 138.200 | recovery | full lab state after clearing the rule is fail |
| 138.836 | recovery | full lab state after clearing the rule is fail |
| 139.476 | recovery | full lab state after clearing the rule is fail |
| 140.083 | recovery | full lab state after clearing the rule is fail |
| 140.694 | recovery | full lab state after clearing the rule is fail |
| 141.324 | recovery | full lab state after clearing the rule is fail |
| 141.959 | recovery | full lab state after clearing the rule is fail |
| 142.580 | recovery | full lab state after clearing the rule is fail |
| 143.220 | recovery | full lab state after clearing the rule is fail |
| 143.844 | recovery | full lab state after clearing the rule is fail |
| 144.444 | recovery | full lab state after clearing the rule is fail |
| 145.062 | recovery | full lab state after clearing the rule is fail |
| 145.681 | recovery | full lab state after clearing the rule is fail |
| 146.302 | recovery | full lab state after clearing the rule is fail |
| 146.946 | recovery | full lab state after clearing the rule is fail |
| 147.546 | recovery | full lab state after clearing the rule is fail |
| 148.166 | recovery | full lab state after clearing the rule is fail |
| 148.791 | recovery | full lab state after clearing the rule is pass |
| 153.791 | step | Peer bond recovery |
| 156.792 | state | MLAG-state sampling stopped |
| 156.792 | steps | last step ended |
| 158.649 | state | check after the steps: pass |
| 158.649 | state | Both peers run RouterOS 7.26rc1. pass |
| 158.649 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 158.649 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 158.649 | state | Both peers use the LACP bond as their peer port. pass |
| 158.649 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| 158.649 | state | Both peer bond members forward on both peers. pass |
| 158.649 | streams | measurement ended; captures wait for final replies |
| 159.161 | stopped | captures and streams stopped |
| 159.201 | switch1 log | script,info networka peer-member-one-way-loss end |
| 159.242 | switch2 log | script,info networka peer-member-one-way-loss end |
| 159.247 | switch log | marker 'networka peer-member-one-way-loss end' written on switch1, switch2 |
