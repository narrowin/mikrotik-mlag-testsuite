# PASS — site-power-loss

Cut power to the whole dc1 site at once: both cores, both distribution switches, the firewall and both hosts. dc2 must keep forwarding inside its site, and the dc2 firewall must take over the VRRP address. After power returns, dc1 must boot, rejoin the DCI and take the VRRP address back.

## Forwarding and failover during power loss

**dc1 power lost**

Expected: The dc2 cores see both DCI members go down, dc2 keeps forwarding its site VLAN and the dc2 firewall becomes VRRP master.

| Stream | Measured outage | Limit | Lost pings | Verdict |
| --- | --- | --- | --- | --- |
| dc2-traffic-to-dc2-service | 0 s | 0 s | 0 | pass |
| dc2-traffic-to-vrrp | 2.91464 to 3.11899 s | 4 s | 29 | pass |

## Traffic details

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power lost | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 29 at one ping every 100 ms | 2.91464 to 3.11899 s | pass |
| dc1 power restored | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power restored | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 9 at one ping every 100 ms | 0.832006 to 1.04002 s | pass |
| Power recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

## Intentional interruptions

These measured interruptions include deliberate host silence or power loss at a host. The combined interruption limits remain in force; they are not failover limits for a path that should stay available. Recovery is checked separately below.

| Step | Stream | Cause | Combined limit | Total lost pings | Longest measured interruption | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| dc1 power lost | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 93 at one ping every 100 ms | 31.089 to 31.2961 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 94 at one ping every 100 ms | 31.2011 to 31.409 s | pass |
| dc1 power lost | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 300 at one ping every 100 ms | 31.0999 to 31.305 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 185 at one ping every 100 ms | 40.6588 to 40.863 s | pass |
| dc1 power restored | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 95 at one ping every 100 ms | 31.089 to 31.2961 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 156 at one ping every 100 ms | 31.2011 to 31.409 s | pass |
| dc1 power restored | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 361 at one ping every 100 ms | 31.0999 to 31.305 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 194 at one ping every 100 ms | 40.6588 to 40.863 s | pass |

## State checks

**dc1 power lost state** · pass
- The dc2 firewall owns the VRRP address. · pass

## Restart and rejoin after power returns

Boot and rejoin times start at power-on dispatch.

**Power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service** · pass

- Every data cable of these nodes lost carrier for 20.093 s, and their RouterOS guests were paused.
- dc1-core1 showed a new boot at +20.658 s.
- dc1-core2 showed a new boot at +23.254 s.
- dc1-dist1 showed a new boot at +14.753 s.
- dc1-dist2 showed a new boot at +14.962 s.
- dc1-firewall showed a new boot at +15.450 s.
- All lab checks passed at +26.728 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · dc1-core-peer-link-sync

**not captured** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-core1:eth1 · the test stops its switch, so it is not captured.
- dc1-core2:eth1 · the test stops its switch, so it is not captured.

## Frame-rate check · dc1-dist-peer-link-sync

**not captured** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · the test stops its switch, so it is not captured.
- dc1-dist2:eth1 · the test stops its switch, so it is not captured.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 400 frames (200 from 52:54:00:4c:a6:01, 200 from 52:54:00:f1:2c:01), most in 10 s: 72, from 39.8597 s (dc1 power restored), most in 1 s: 28 · pass.
- dc2-core2:eth1 · 400 frames (200 from 52:54:00:4c:a6:01, 200 from 52:54:00:f1:2c:01), most in 10 s: 72, from 39.8597 s (dc1 power restored), most in 1 s: 28 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 352 frames (176 from 52:54:00:15:4d:01, 176 from 52:54:00:99:ba:01), most in 10 s: 54, from 0.052746 s (quiet window), most in 1 s: 12 · pass.
- dc2-dist2:eth1 · 352 frames (176 from 52:54:00:15:4d:01, 176 from 52:54:00:99:ba:01), most in 10 s: 54, from 0.052753 s (quiet window), most in 1 s: 12 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.757332 to 76.947 s, dc1-core2 -0.721053 to 76.9891 s, dc1-dist1 -0.671753 to 77.025 s, dc1-dist2 -0.629296 to 77.0737 s, dc1-firewall -0.604197 to 77.1095 s, dc2-core1 -0.568812 to 77.1423 s, dc2-core2 -0.527434 to 77.1693 s, dc2-dist1 -0.479887 to 77.2043 s, dc2-dist2 -0.437672 to 77.2303 s, dc2-firewall -0.398923 to 77.2582 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.484 | test | site-power-loss started in lab large-mlag |
| -0.781 | state | lab state before the test, try 1: pass |
| -0.757 | dc1-core1 log | script,info networka site-power-loss start |
| -0.721 | dc1-core2 log | script,info networka site-power-loss start |
| -0.672 | dc1-dist1 log | script,info networka site-power-loss start |
| -0.629 | dc1-dist2 log | script,info networka site-power-loss start |
| -0.604 | dc1-firewall log | script,info networka site-power-loss start |
| -0.569 | dc2-core1 log | script,info networka site-power-loss start |
| -0.527 | dc2-core2 log | script,info networka site-power-loss start |
| -0.480 | dc2-dist1 log | script,info networka site-power-loss start |
| -0.438 | dc2-dist2 log | script,info networka site-power-loss start |
| -0.399 | dc2-firewall log | script,info networka site-power-loss start |
| -0.398 | switch log | marker 'networka site-power-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.128 | state | check before the steps: pass |
| -0.128 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.128 | state | Every switch runs with spanning tree off. pass |
| -0.128 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.128 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.128 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.128 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.067 | capture | started at dc1-service:bond0 |
| -0.067 | capture | started at dc1-traffic:bond0 |
| -0.067 | capture | started at dc1-traffic:vlan390 |
| -0.067 | capture | started at dc2-core1:eth1 |
| -0.067 | capture | started at dc2-core2:eth1 |
| -0.067 | capture | started at dc2-dist1:eth1 |
| -0.067 | capture | started at dc2-dist2:eth1 |
| -0.067 | capture | started at dc2-service:bond0 |
| -0.067 | capture | started at dc2-traffic:bond0 |
| -0.067 | capture | started at dc2-traffic:vlan390 |
| -0.013 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.009 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.006 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.003 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.002 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.331 | quiet window | clean |
| 4.331 | step | Baseline |
| 8.331 | step | dc1 power lost |
| 8.853 | power | cutting power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 8.873 | dc1-to-dc2-over-dci | 94 pings lost at one ping every 100 ms, traffic stopped for 31.201 to 31.409 s, request absent at destination |
| 8.910 | dc2-to-dc1-over-dci | 300 pings lost at one ping every 100 ms, traffic stopped for 31.1 to 31.305 s, request absent at destination |
| 8.919 | dc2-core2 log | interface,info dci link down |
| 8.921 | dc2-core1 log | interface,info dci link down |
| 8.921 | dc1-traffic-to-dc1-service | 93 pings lost at one ping every 100 ms, traffic stopped for 31.089 to 31.296 s, request absent at destination |
| 8.934 | dc1-traffic-to-vrrp | 185 pings lost at one ping every 100 ms, traffic stopped for 40.659 to 40.863 s, reply absent at source |
| 8.942 | dc2-traffic-to-vrrp | 29 pings lost at one ping every 100 ms, traffic stopped for 2.915 to 3.119 s, reply absent at source |
| 9.684 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) off and all data cables down |
| 9.701 | dc2-core2 log | interface,info ether4 link down |
| 9.762 | dc2-core1 log | interface,info ether4 link down |
| 11.912 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 29.730 | state | dc1 power lost pass |
| 29.730 | step | dc1 power restored |
| 29.777 | power | restoring power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 30.481 | dc2-core2 log | interface,info dci link up |
| 30.482 | dc2-core1 log | interface,info dci link up |
| 30.708 | dc2-core2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 30.755 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 31.198 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) running and all data cables up |
| 42.033 | dc1-to-dc2-over-dci | 62 pings lost at one ping every 100 ms, traffic stopped for 6.344 to 6.552 s, request absent at destination |
| 42.089 | dc2-to-dc1-over-dci | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.448 s, request absent at destination |
| 42.297 | dc1-traffic-to-dc1-service | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination |
| 42.779 | dc1-core1 log | system,error,critical router was rebooted without proper shutdown |
| 42.779 | dc1-core1 log | interface,info lo link up |
| 42.779 | dc1-core1 log | interface,info mgmt link up |
| 42.779 | dc1-core1 log | interface,info dist link up |
| 42.779 | dc1-core1 log | interface,info firewall link up |
| 42.779 | dc1-core1 log | interface,info dci link up |
| 42.779 | dc1-core1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe53:c300 via rest-api |
| 43.982 | dc1-dist2 log | system,error,critical router was rebooted without proper shutdown |
| 43.982 | dc1-dist2 log | interface,info lo link up |
| 43.982 | dc1-dist2 log | interface,info mgmt link up |
| 43.982 | dc1-dist2 log | interface,info core link up |
| 43.982 | dc1-dist2 log | interface,info traffic link up |
| 43.982 | dc1-dist2 log | interface,info service link up |
| 43.982 | dc1-dist2 log | interface,info core link down |
| 43.982 | dc1-dist2 log | interface,info core link up |
| 43.982 | dc1-dist2 log | interface,info traffic link down |
| 43.982 | dc1-dist2 log | interface,info traffic link up |
| 43.982 | dc1-dist2 log | interface,info service link down |
| 43.982 | dc1-dist2 log | interface,info service link up |
| 43.982 | dc1-dist2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe68:3700 via rest-api |
| 45.469 | dc1-core1 log | bridge,warning "bridge" peer link down |
| 45.793 | dc1-firewall log | system,error,critical login failure for user admin from fe80::5054:1ff:fe60:f700 via rest-api |
| 49.639 | dc1-core1 log | interface,info dist link down |
| 49.640 | dc1-core1 log | interface,info dist link up |
| 49.644 | dc1-core1 log | interface,info firewall link down |
| 49.646 | dc1-core1 log | interface,info firewall link up |
| 49.653 | dc1-core1 log | interface,info dci link down |
| 49.656 | dc1-core1 log | interface,info dci link up |
| 51.238 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 51.241 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 51.257 | dc1-traffic-to-vrrp | 9 pings lost at one ping every 100 ms, traffic stopped for 0.833 to 1.04 s, reply absent at source |
| 51.313 | dc2-traffic-to-vrrp | 9 pings lost at one ping every 100 ms, traffic stopped for 0.832 to 1.04 s, reply absent at source |
| 56.505 | recovery | full lab state after the power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service: pass |
| 72.505 | step | Power recovery |
| 75.506 | steps | last step ended |
| 76.403 | state | check after the steps: pass |
| 76.403 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 76.403 | state | Every switch runs with spanning tree off. pass |
| 76.403 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 76.403 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 76.403 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 76.403 | state | Both cables of every host are eligible in its LACP bond. pass |
| 76.403 | streams | measurement ended; captures wait for final replies |
| 76.916 | stopped | captures and streams stopped |
| 76.947 | dc1-core1 log | script,info networka site-power-loss end |
| 76.989 | dc1-core2 log | script,info networka site-power-loss end |
| 77.025 | dc1-dist1 log | script,info networka site-power-loss end |
| 77.074 | dc1-dist2 log | script,info networka site-power-loss end |
| 77.109 | dc1-firewall log | script,info networka site-power-loss end |
| 77.142 | dc2-core1 log | script,info networka site-power-loss end |
| 77.169 | dc2-core2 log | script,info networka site-power-loss end |
| 77.204 | dc2-dist1 log | script,info networka site-power-loss end |
| 77.230 | dc2-dist2 log | script,info networka site-power-loss end |
| 77.258 | dc2-firewall log | script,info networka site-power-loss end |
| 77.259 | switch log | marker 'networka site-power-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
