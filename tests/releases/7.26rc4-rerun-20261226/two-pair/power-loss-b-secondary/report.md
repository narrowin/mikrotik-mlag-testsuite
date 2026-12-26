# PASS — power-loss-b-secondary

Withdraw all data cables of switch-b2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b2** · pass

- Data cables lost carrier and the guest was paused for 20.051 s.
- The new boot was detected at +9.999 s, with all lab checks passing at +11.758 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 286 frames (143 from 52:54:00:28:ee:01, 143 from 52:54:00:5e:fa:01), most in 10 s: 56, from 4.85342 s (Baseline), most in 1 s: 12 · pass.
- switch-a2:eth1 · 286 frames (143 from 52:54:00:28:ee:01, 143 from 52:54:00:5e:fa:01), most in 10 s: 56, from 4.85342 s (Baseline), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 185 frames (95 from 52:54:00:0b:75:01, 90 from 52:54:00:31:19:01), most in 10 s: 75, from 36.3224 s (switch-b2 power restored), most in 1 s: 36 · pass.
- switch-b2:eth1 · the test stops its switch, so it is not captured.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.460875 to 60.9714 s, switch-a2 -0.428596 to 61.0064 s, switch-b1 -0.398582 to 61.033 s, switch-b2 -0.363521 to 61.0786 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.144 | test | power-loss-b-secondary started in lab two-pair |
| -0.495 | state | lab state before the test, try 1: pass |
| -0.461 | switch-a1 log | script,info networka power-loss-b-secondary start |
| -0.429 | switch-a2 log | script,info networka power-loss-b-secondary start |
| -0.399 | switch-b1 log | script,info networka power-loss-b-secondary start |
| -0.364 | switch-b2 log | script,info networka power-loss-b-secondary start |
| -0.362 | switch log | marker 'networka power-loss-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.058 | capture | started at switch-a2:eth1 |
| -0.058 | capture | started at switch-b1:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.851 | quiet window | clean |
| 3.851 | step | Baseline |
| 7.851 | step | switch-b2 power lost |
| 8.146 | power | cutting power to switch-b2 |
| 8.192 | switch-b1 log | interface,info ether2 link down |
| 8.196 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.220 | switch-a2 log | interface,info inter-pair link down |
| 8.737 | power | switch-b2 off and all data cables down |
| 9.078 | switch-a2 log | interface,info ether3 link down |
| 28.737 | step | switch-b2 power restored |
| 28.788 | power | restoring power to switch-b2 |
| 29.121 | switch-a2 log | interface,info inter-pair link up |
| 29.195 | switch-b1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.740 | power | switch-b2 running and all data cables up |
| 30.089 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.195 | switch-b1 log | bridge,warning "bridge" peer link down |
| 39.361 | switch-b2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe31:1900 via rest-api |
| 40.546 | recovery | full lab state after the power loss of switch-b2: pass |
| 56.546 | step | Power recovery |
| 59.547 | steps | last step ended |
| 60.431 | state | check after the steps: pass |
| 60.431 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 60.431 | state | All four switches run with spanning tree off. pass |
| 60.431 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 60.431 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 60.431 | state | Both cables of every host are eligible in its LACP bond. pass |
| 60.431 | streams | measurement ended; captures wait for final replies |
| 60.946 | stopped | captures and streams stopped |
| 60.971 | switch-a1 log | script,info networka power-loss-b-secondary end |
| 61.006 | switch-a2 log | script,info networka power-loss-b-secondary end |
| 61.033 | switch-b1 log | script,info networka power-loss-b-secondary end |
| 61.079 | switch-b2 log | script,info networka power-loss-b-secondary end |
| 61.082 | switch log | marker 'networka power-loss-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
