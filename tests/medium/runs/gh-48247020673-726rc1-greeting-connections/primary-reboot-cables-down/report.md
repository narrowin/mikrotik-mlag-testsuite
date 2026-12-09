# FAIL — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables down from its first missed SSH greeting, right after the reboot command returns, until the greeting returns. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.312025 to 0.520023 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 4 at one ping every 100 ms | 0.311995 to 0.520023 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.312069 to 0.521004 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 4 at one ping every 100 ms | 0.312025 to 0.521006 s | fail |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 with its cables down · pass

- Uptime before dispatch was 56 s. The switch reported 9 s at +11.6896 s.
- The switch stopped answering at +0.052821 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0973166 s. It answered again at +6.59848 s, and the cables were up by +6.65588 s.
- The connection that got the greeting was made at +6.58976 s and got it at +6.59807 s, 0.00830367 s later.
- Full lab state was pass at +23.4036 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 47 samples, 2 unreachable, longest interval 5.00563 s.
- switch2 · 51 samples, 0 unreachable, longest interval 1.0003 s.
- access-switch · 51 samples, 0 unreachable, longest interval 1.00031 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.816 s; first unreachable sample: switch1 at 8.816 s; traffic back: host1-to-host2 at 23.812 s, host2-to-host1 at 23.812 s, host1-via-switch1-to-host2 at 23.812 s, host1-via-switch2-to-host2 at 23.812 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.185 | 3.816 | 73 | 65 |
| switch1 | ether2 | -0.185 | 3.816 | 33 | 33 |
| switch1 | ether3 | -0.185 | 3.816 | 124 | 51 |
| switch1 | ether4 | -0.185 | 3.816 | 56 | 121 |
| switch1 | access-switch | -0.185 | 3.816 | 124 | 51 |
| switch1 | host2 | -0.185 | 3.816 | 56 | 121 |
| switch1 | lo | -0.185 | 3.816 | 1 | 1 |
| switch1 | mgmt | -0.185 | 3.816 | 77 | 65 |
| switch2 | ether1 | -0.185 | 3.816 | 71 | 62 |
| switch2 | ether2 | -0.185 | 3.816 | 31 | 31 |
| switch2 | ether3 | -0.185 | 3.816 | 55 | 126 |
| switch2 | ether4 | -0.185 | 3.816 | 130 | 48 |
| switch2 | access-switch | -0.185 | 3.816 | 55 | 126 |
| switch2 | host2 | -0.185 | 3.816 | 130 | 48 |
| switch2 | lo | -0.185 | 3.816 | 1 | 1 |
| switch2 | mgmt | -0.185 | 3.816 | 74 | 63 |
| access-switch | ether1 | -0.184 | 3.816 | 69 | 61 |
| access-switch | ether2 | -0.184 | 3.816 | 51 | 123 |
| access-switch | ether3 | -0.184 | 3.816 | 126 | 55 |
| access-switch | ether4 | -0.184 | 3.816 | 165 | 155 |
| access-switch | lo | -0.184 | 3.816 | 1 | 1 |
| access-switch | mgmt | -0.184 | 3.816 | 71 | 62 |
| access-switch | uplink | -0.184 | 3.816 | 177 | 178 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.816 | 7.816 | 36 | 26 |
| switch1 | ether2 | 3.816 | 7.816 | 10 | 10 |
| switch1 | ether3 | 3.816 | 7.816 | 123 | 45 |
| switch1 | ether4 | 3.816 | 7.816 | 44 | 122 |
| switch1 | access-switch | 3.816 | 7.816 | 123 | 45 |
| switch1 | host2 | 3.816 | 7.816 | 44 | 122 |
| switch1 | mgmt | 3.816 | 7.816 | 34 | 26 |
| switch2 | ether1 | 3.816 | 7.816 | 33 | 21 |
| switch2 | ether2 | 3.816 | 7.816 | 10 | 10 |
| switch2 | ether3 | 3.816 | 7.816 | 44 | 124 |
| switch2 | ether4 | 3.816 | 7.816 | 123 | 43 |
| switch2 | access-switch | 3.816 | 7.816 | 44 | 124 |
| switch2 | host2 | 3.816 | 7.816 | 123 | 43 |
| switch2 | mgmt | 3.816 | 7.816 | 32 | 21 |
| access-switch | ether1 | 3.816 | 7.816 | 27 | 27 |
| access-switch | ether2 | 3.816 | 7.816 | 45 | 123 |
| access-switch | ether3 | 3.816 | 7.816 | 124 | 44 |
| access-switch | ether4 | 3.816 | 7.816 | 159 | 161 |
| access-switch | mgmt | 3.816 | 7.816 | 27 | 26 |
| access-switch | uplink | 3.816 | 7.816 | 169 | 167 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.816 | 46.825 | 414 | 354 |
| switch1 | ether2 | 7.816 | 46.825 | 84 | 82 |
| switch1 | ether3 | 7.816 | 46.825 | 638 | 237 |
| switch1 | ether4 | 7.816 | 46.825 | 238 | 630 |
| switch1 | access-switch | 7.816 | 46.825 | 638 | 237 |
| switch1 | bridge | 7.816 | 46.825 | 9 | 0 |
| switch1 | host2 | 7.816 | 46.825 | 238 | 630 |
| switch1 | lo | 7.816 | 46.825 | 2 | 2 |
| switch1 | mgmt | 7.816 | 46.825 | 387 | 334 |
| switch2 | ether1 | 7.816 | 46.820 | 360 | 314 |
| switch2 | ether2 | 7.816 | 46.820 | 87 | 92 |
| switch2 | ether3 | 7.816 | 46.820 | 913 | 1337 |
| switch2 | ether4 | 7.816 | 46.820 | 1331 | 915 |
| switch2 | access-switch | 7.816 | 46.820 | 913 | 1337 |
| switch2 | bridge | 7.816 | 46.820 | 4 | 0 |
| switch2 | host2 | 7.816 | 46.820 | 1331 | 915 |
| switch2 | lo | 7.816 | 46.820 | 1 | 1 |
| switch2 | mgmt | 7.816 | 46.820 | 362 | 312 |
| access-switch | ether1 | 7.816 | 46.820 | 356 | 317 |
| access-switch | ether2 | 7.816 | 46.820 | 243 | 661 |
| access-switch | ether3 | 7.816 | 46.820 | 1337 | 913 |
| access-switch | ether4 | 7.816 | 46.820 | 1507 | 1505 |
| access-switch | lo | 7.816 | 46.820 | 1 | 1 |
| access-switch | mgmt | 7.816 | 46.820 | 357 | 315 |
| access-switch | uplink | 7.816 | 46.820 | 1580 | 1574 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.825 | 49.826 | 23 | 22 |
| switch1 | ether2 | 46.825 | 49.826 | 8 | 8 |
| switch1 | ether3 | 46.825 | 49.826 | 91 | 34 |
| switch1 | ether4 | 46.825 | 49.826 | 33 | 92 |
| switch1 | access-switch | 46.825 | 49.826 | 91 | 34 |
| switch1 | host2 | 46.825 | 49.826 | 33 | 92 |
| switch1 | mgmt | 46.825 | 49.826 | 23 | 22 |
| switch2 | ether1 | 46.820 | 49.820 | 25 | 23 |
| switch2 | ether2 | 46.820 | 49.820 | 8 | 8 |
| switch2 | ether3 | 46.820 | 49.820 | 32 | 91 |
| switch2 | ether4 | 46.820 | 49.820 | 90 | 33 |
| switch2 | access-switch | 46.820 | 49.820 | 32 | 91 |
| switch2 | host2 | 46.820 | 49.820 | 90 | 33 |
| switch2 | mgmt | 46.820 | 49.820 | 25 | 23 |
| access-switch | ether1 | 46.820 | 49.820 | 24 | 22 |
| access-switch | ether2 | 46.820 | 49.820 | 34 | 91 |
| access-switch | ether3 | 46.820 | 49.820 | 91 | 32 |
| access-switch | ether4 | 46.820 | 49.820 | 119 | 119 |
| access-switch | mgmt | 46.820 | 49.820 | 24 | 22 |
| access-switch | uplink | 46.820 | 49.820 | 125 | 123 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00033 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.00067 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.183 | 3.818 | 119 | 52 |
| host2 | eth2 | -0.183 | 3.818 | 45 | 128 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.818 | 7.819 | 119 | 43 |
| host2 | eth2 | 3.818 | 7.819 | 42 | 120 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.819 | 46.822 | 649 | 250 |
| host2 | eth2 | 7.819 | 46.822 | 915 | 1331 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 46.822 | 49.823 | 92 | 34 |
| host2 | eth2 | 46.822 | 49.823 | 33 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.569 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.057 | state | lab state before the test, try 1: fail |
| -0.818 | state | lab state before the test, try 2: pass |
| -0.781 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.752 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.721 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.718 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.186 | state | check before the steps: pass |
| -0.186 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.186 | state | All three switches run with spanning tree off. pass |
| -0.186 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.186 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.185 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.185 | state | watching host bonds on host1, host2 |
| -0.185 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.185 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.184 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.184 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.183 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f8:0c:03 |
| -0.183 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f8:0c:03 |
| -0.068 | capture | started at access-switch:eth1 |
| -0.068 | capture | started at access-switch:eth2 |
| -0.068 | capture | started at host1:eth1 |
| -0.068 | capture | started at host1:via-switch1 |
| -0.068 | capture | started at host1:via-switch2 |
| -0.068 | capture | started at host2:bond0 |
| -0.068 | capture | started at host2:eth1 |
| -0.068 | capture | started at host2:eth2 |
| -0.014 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.111 | quiet window | clean |
| 4.111 | step | Baseline |
| 8.112 | step | Reboot switch1 with its cables down |
| 8.199 | reboot | dispatching the reboot to switch1 |
| 8.237 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.238 | switch2 log | bridge,warning "bridge" peer link down |
| 8.239 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.240 | switch1 log | bridge,warning "bridge" peer link down |
| 8.242 | reboot | switch1 command returned: accepted |
| 8.251 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.287 | cable | switch1:eth3 set down |
| 8.291 | cable | switch1:eth2 set down |
| 8.291 | cable | switch1:eth2 down at both ends |
| 8.293 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 5 ms |
| 8.296 | cable | switch1:eth1 set down |
| 8.296 | cable | switch1:eth1 down at both ends |
| 8.325 | access-switch log | interface,info ether2 link down |
| 8.719 | switch2 log | interface,info ether2 link down |
| 8.816 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.816 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.819 | host2 eth1 | carrier yes → no, eligible yes → no |
| 8.819 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:f8:0c:03 → 52:54:00:8e:f1:03 |
| 14.797 | reboot | switch1 answers again, greeting 0.00830367 s after its connection was made; setting its cables up |
| 14.819 | host2 eth1 | carrier no → yes |
| 14.822 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 14.840 | cable | switch1:eth3 set up |
| 14.844 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 14.852 | cable | switch1:eth2 set up |
| 14.852 | cable | switch1:eth2 up at both ends |
| 14.854 | cable | switch1:eth1 set up |
| 14.854 | cable | switch1:eth1 up at both ends |
| 15.325 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.645 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.726 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.819 | host2 eth1 | partner system 52:54:00:f8:0c:03 → 00:00:00:00:00:00 |
| 15.822 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 20.437 | recovery | full lab state after reboot of switch1: fail |
| 20.640 | switch1 log | bridge,warning "bridge" peer link down |
| 23.246 | switch1 log | interface,info access-switch link up |
| 23.252 | switch1 log | interface,info host2 link up |
| 23.500 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 23.500 | host1-via-switch2-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.521 s, request absent at destination |
| 23.500 | host1-via-switch1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.521 s, request absent at destination |
| 23.500 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 23.645 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.645 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.818 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.820 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:f8:0c:03 |
| 23.820 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:8e:f1:03 → 52:54:00:f8:0c:03 |
| 23.823 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.820 | host2 eth1 | eligible no → yes |
| 26.035 | recovery | full lab state after reboot of switch1: fail |
| 31.602 | recovery | full lab state after reboot of switch1: pass |
| 47.602 | step | Reboot recovery |
| 50.603 | state | MLAG-state sampling stopped |
| 50.603 | state | host-bond sampling stopped |
| 50.604 | steps | last step ended |
| 51.745 | state | check after the steps: pass |
| 51.745 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.745 | state | All three switches run with spanning tree off. pass |
| 51.745 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.745 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.745 | streams | measurement ended; captures wait for final replies |
| 52.261 | stopped | captures and streams stopped |
| 52.285 | access-switch log | script,info networka primary-reboot-cables-down end |
| 52.321 | switch1 log | script,info networka primary-reboot-cables-down end |
| 52.353 | switch2 log | script,info networka primary-reboot-cables-down end |
| 52.357 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
