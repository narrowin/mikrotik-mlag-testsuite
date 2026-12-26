# PASS — site-power-loss

Cut power to the whole dc1 site at once: both cores, both distribution switches, the firewall and both hosts. dc2 must keep forwarding inside its site, and the dc2 firewall must take over the VRRP address. After power returns, dc1 must boot, rejoin the DCI and take the VRRP address back.

## Forwarding and failover during power loss

**dc1 power lost**

Expected: The dc2 cores see both DCI members go down, dc2 keeps forwarding its site VLAN and the dc2 firewall becomes VRRP master.

| Stream | Measured outage | Limit | Lost pings | Verdict |
| --- | --- | --- | --- | --- |
| dc2-traffic-to-dc2-service | 0 s | 0 s | 0 | pass |
| dc2-traffic-to-vrrp | 2.60158 to 2.80664 s | 4 s | 26 | pass |
| dc2-traffic-via-dist1-to-dc2-service | 0 s | 0 s | 0 | pass |
| dc2-traffic-to-dc2-firewall | 0 s | 0 s | 0 | pass |
| dc2-traffic-via-core1-to-dc2-firewall | 0 s | 0 s | 0 | pass |

## Traffic details

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:via-core1 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power lost | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 26 at one ping every 100 ms | 2.60158 to 2.80664 s | pass |
| dc1 power lost | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power lost | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power lost | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power restored | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power restored | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power restored | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power restored | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power restored | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:via-core1 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

## Intentional interruptions

These measured interruptions include deliberate host silence or power loss at a host. The combined interruption limits remain in force; they are not failover limits for a path that should stay available. Recovery is checked separately below.

| Step | Stream | Cause | Combined limit | Total lost pings | Longest measured interruption | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| dc1 power lost | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 0 at one ping every 100 ms | 0 to 22.152 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 172 at one ping every 100 ms | 39.7577 to 39.9581 s | pass |
| dc1 power lost | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 382 at one ping every 100 ms | 39.6327 to 39.838 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 0 at one ping every 100 ms | 0 to 22.159 s | pass |
| dc1 power lost | dc1-traffic:via-dist1 → dc1-service:bond0 | Host power loss | 216 s | 171 at one ping every 100 ms | 39.6612 to 39.8641 s | pass |
| dc1 power lost | dc1-traffic:via-core1 → 198.18.40.1 | Host power loss | 216 s | 0 at one ping every 100 ms | 0 to 22.1519 s | pass |
| dc1 power restored | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 172 at one ping every 100 ms | 17.5097 to 39.762 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 172 at one ping every 100 ms | 39.7577 to 39.9581 s | pass |
| dc1 power restored | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 382 at one ping every 100 ms | 39.6327 to 39.838 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 173 at one ping every 100 ms | 17.8 to 40.0632 s | pass |
| dc1 power restored | dc1-traffic:via-dist1 → dc1-service:bond0 | Host power loss | 216 s | 171 at one ping every 100 ms | 39.6612 to 39.8641 s | pass |
| dc1 power restored | dc1-traffic:via-core1 → 198.18.40.1 | Host power loss | 216 s | 171 at one ping every 100 ms | 17.6024 to 39.8544 s | pass |

## State checks

**dc1 power lost state** · pass
- The dc2 firewall owns the VRRP address. · pass

## Restart and rejoin after power returns

Boot and rejoin times start at power-on dispatch.

**Power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service** · pass

- Every data cable of these nodes lost carrier for 20.130 s, and their RouterOS guests were paused.
- dc1-core1 showed a new boot at +29.252 s.
- dc1-core2 showed a new boot at +29.481 s.
- dc1-dist1 showed a new boot at +29.717 s.
- dc1-dist2 showed a new boot at +29.948 s.
- dc1-firewall showed a new boot at +24.024 s.
- All lab checks passed at +33.536 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:via-dist1 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:via-dist1 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:via-core1 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.3 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:via-core1 → 198.18.40.3 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:via-dist1 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:via-dist1 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:via-core1 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.3 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:via-core1 → 198.18.40.3 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Baseline

**pass**
- dc1-traffic-to-dc1-service requests at dc1-traffic:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-dc1-service requests at dc1-service:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-dc1-service replies at dc1-traffic:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-dc1-service replies at dc1-service:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-service requests at dc2-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-service requests at dc2-service:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-service replies at dc2-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-service replies at dc2-service:eth2 · 39 of 39 delivered pings.
- dc1-to-dc2-over-dci requests at dc1-traffic:eth1 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci requests at dc2-core1:eth3 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci requests at dc2-dist1:eth2 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci requests at dc2-traffic:eth1 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci replies at dc1-traffic:eth1 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci replies at dc2-core1:eth3 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci replies at dc2-dist1:eth2 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci replies at dc2-traffic:eth1 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci requests at dc1-traffic:eth1 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci requests at dc2-core1:eth3 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci requests at dc2-dist1:eth2 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci requests at dc2-traffic:eth1 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci replies at dc1-traffic:eth1 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci replies at dc2-core1:eth3 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci replies at dc2-dist1:eth2 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci replies at dc2-traffic:eth1 · 40 of 40 delivered pings.
- dc1-traffic-to-vrrp requests at dc1-traffic:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-vrrp replies at dc1-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp requests at dc2-traffic:eth2 · 40 of 40 delivered pings.
- dc2-traffic-to-vrrp requests at dc2-dist2:eth2 · 40 of 40 delivered pings.
- dc2-traffic-to-vrrp requests at dc2-core2:eth3 · 40 of 40 delivered pings.
- dc2-traffic-to-vrrp replies at dc2-traffic:eth2 · 40 of 40 delivered pings.
- dc2-traffic-to-vrrp replies at dc2-dist2:eth2 · 40 of 40 delivered pings.
- dc2-traffic-to-vrrp replies at dc2-core2:eth3 · 40 of 40 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service requests at dc1-traffic:eth1 · 39 of 39 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service requests at dc1-service:eth1 · 39 of 39 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service replies at dc1-traffic:eth1 · 39 of 39 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service replies at dc1-service:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service requests at dc2-traffic:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service requests at dc2-service:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service replies at dc2-traffic:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service replies at dc2-service:eth1 · 39 of 39 delivered pings.
- dc1-traffic-via-core1-to-vrrp requests at dc1-traffic:eth1 · 38 of 38 delivered pings.
- dc1-traffic-via-core1-to-vrrp replies at dc1-traffic:eth1 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-firewall requests at dc2-traffic:eth2 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-firewall requests at dc2-dist2:eth2 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-firewall requests at dc2-core2:eth4 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-firewall replies at dc2-traffic:eth2 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-firewall replies at dc2-dist2:eth2 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-firewall replies at dc2-core2:eth4 · 38 of 38 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall requests at dc2-traffic:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall requests at dc2-dist1:eth2 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall requests at dc2-core1:eth4 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall replies at dc2-traffic:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall replies at dc2-dist1:eth2 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall replies at dc2-core1:eth4 · 39 of 39 delivered pings.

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
- dc2-core1:eth1 · 448 frames (224 from 52:54:00:f9:51:01, 224 from 52:54:00:fd:7e:01), most in 10 s: 90, from 43.5699 s (dc1 power restored), most in 1 s: 28 · pass.
- dc2-core2:eth1 · 448 frames (224 from 52:54:00:f9:51:01, 224 from 52:54:00:fd:7e:01), most in 10 s: 90, from 43.5698 s (dc1 power restored), most in 1 s: 28 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 406 frames (203 from 52:54:00:68:b2:01, 203 from 52:54:00:6e:dc:01), most in 10 s: 66, from 3.39252 s (quiet window), most in 1 s: 16 · pass.
- dc2-dist2:eth1 · 406 frames (203 from 52:54:00:68:b2:01, 203 from 52:54:00:6e:dc:01), most in 10 s: 66, from 3.39253 s (quiet window), most in 1 s: 16 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.7617 to 84.8061 s, dc1-core2 -0.733956 to 84.8454 s, dc1-dist1 -0.697683 to 84.8815 s, dc1-dist2 -0.664799 to 84.9163 s, dc1-firewall -0.634724 to 84.9556 s, dc2-core1 -0.606673 to 84.9874 s, dc2-core2 -0.57928 to 85.0265 s, dc2-dist1 -0.550459 to 85.0639 s, dc2-dist2 -0.505501 to 85.1056 s, dc2-firewall -0.471159 to 85.1429 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.715 | test | site-power-loss started in lab large-mlag |
| -0.786 | state | lab state before the test, try 1: pass |
| -0.762 | dc1-core1 log | script,info networka site-power-loss start |
| -0.734 | dc1-core2 log | script,info networka site-power-loss start |
| -0.698 | dc1-dist1 log | script,info networka site-power-loss start |
| -0.665 | dc1-dist2 log | script,info networka site-power-loss start |
| -0.635 | dc1-firewall log | script,info networka site-power-loss start |
| -0.607 | dc2-core1 log | script,info networka site-power-loss start |
| -0.579 | dc2-core2 log | script,info networka site-power-loss start |
| -0.550 | dc2-dist1 log | script,info networka site-power-loss start |
| -0.506 | dc2-dist2 log | script,info networka site-power-loss start |
| -0.471 | dc2-firewall log | script,info networka site-power-loss start |
| -0.470 | switch log | marker 'networka site-power-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.188 | state | check before the steps: pass |
| -0.188 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.188 | state | Every switch runs with spanning tree off. pass |
| -0.188 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.188 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.188 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.188 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.137 | capture | started at dc1-service:bond0 |
| -0.137 | capture | started at dc1-service:eth1 |
| -0.137 | capture | started at dc1-service:eth2 |
| -0.136 | capture | started at dc1-traffic:bond0 |
| -0.136 | capture | started at dc1-traffic:eth1 |
| -0.136 | capture | started at dc1-traffic:eth2 |
| -0.136 | capture | started at dc1-traffic:via-core1 |
| -0.136 | capture | started at dc1-traffic:via-dist1 |
| -0.136 | capture | started at dc1-traffic:vlan390 |
| -0.136 | capture | started at dc2-core1:eth1 |
| -0.135 | capture | started at dc2-core1:eth3 |
| -0.135 | capture | started at dc2-core1:eth4 |
| -0.135 | capture | started at dc2-core2:eth1 |
| -0.135 | capture | started at dc2-core2:eth3 |
| -0.135 | capture | started at dc2-core2:eth4 |
| -0.135 | capture | started at dc2-dist1:eth1 |
| -0.135 | capture | started at dc2-dist1:eth2 |
| -0.135 | capture | started at dc2-dist2:eth1 |
| -0.135 | capture | started at dc2-dist2:eth2 |
| -0.134 | capture | started at dc2-service:eth2 |
| -0.084 | capture | started at dc2-service:bond0 |
| -0.084 | capture | started at dc2-service:eth1 |
| -0.084 | capture | started at dc2-traffic:bond0 |
| -0.084 | capture | started at dc2-traffic:eth1 |
| -0.084 | capture | started at dc2-traffic:eth2 |
| -0.084 | capture | started at dc2-traffic:via-core1 |
| -0.084 | capture | started at dc2-traffic:via-dist1 |
| -0.083 | capture | started at dc2-traffic:vlan390 |
| -0.029 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.025 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.021 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.017 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.016 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.015 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| -0.011 | dc1-traffic-via-dist1-to-dc1-service | started from dc1-traffic:via-dist1 to dc1-service:bond0 at 10.110.0.17 |
| -0.007 | dc2-traffic-via-dist1-to-dc2-service | started from dc2-traffic:via-dist1 to dc2-service:bond0 at 10.120.0.27 |
| -0.006 | dc1-traffic-via-core1-to-vrrp | started from dc1-traffic:via-core1 to 198.18.40.1 |
| -0.005 | dc2-traffic-to-dc2-firewall | started from dc2-traffic:vlan390 to 198.18.40.3 |
| -0.003 | dc2-traffic-via-core1-to-dc2-firewall | started from dc2-traffic:via-core1 to 198.18.40.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 5.051 | quiet window | clean |
| 5.052 | step | Baseline |
| 9.052 | step | dc1 power lost |
| 9.634 | power | cutting power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 9.644 | dc1-to-dc2-over-dci | 172 pings lost at one ping every 100 ms, traffic stopped for 39.758 to 39.958 s, reply absent at source, request absent at destination; lost requests seen at dc1-service:eth1 0 of 172, dc1-service:eth2 0 of 172, dc1-traffic:eth1 1 of 172, dc1-traffic:eth2 147 of 172, dc2-core1:eth3 1 of 172, dc2-core1:eth4 0 of 172, dc2-core2:eth3 0 of 172, dc2-core2:eth4 0 of 172, dc2-dist1:eth2 1 of 172, dc2-dist2:eth2 0 of 172, dc2-service:eth1 0 of 172, dc2-service:eth2 0 of 172, dc2-traffic:eth1 1 of 172, dc2-traffic:eth2 0 of 172; lost replies seen at dc1-service:eth1 0 of 172, dc1-service:eth2 0 of 172, dc1-traffic:eth1 0 of 172, dc1-traffic:eth2 0 of 172, dc2-core1:eth3 0 of 172, dc2-core1:eth4 0 of 172, dc2-core2:eth3 0 of 172, dc2-core2:eth4 0 of 172, dc2-dist1:eth2 1 of 172, dc2-dist2:eth2 0 of 172, dc2-service:eth1 0 of 172, dc2-service:eth2 0 of 172, dc2-traffic:eth1 1 of 172, dc2-traffic:eth2 0 of 172 |
| 9.644 | dc2-traffic-to-vrrp | 26 pings lost at one ping every 100 ms, traffic stopped for 2.602 to 2.807 s, reply absent at source; lost requests seen at dc1-service:eth1 0 of 26, dc1-service:eth2 0 of 26, dc1-traffic:eth1 0 of 26, dc1-traffic:eth2 0 of 26, dc2-core1:eth3 0 of 26, dc2-core1:eth4 0 of 26, dc2-core2:eth3 0 of 26, dc2-core2:eth4 25 of 26, dc2-dist1:eth2 0 of 26, dc2-dist2:eth2 26 of 26, dc2-service:eth1 0 of 26, dc2-service:eth2 0 of 26, dc2-traffic:eth1 0 of 26, dc2-traffic:eth2 26 of 26; lost replies seen at dc1-service:eth1 0 of 26, dc1-service:eth2 0 of 26, dc1-traffic:eth1 0 of 26, dc1-traffic:eth2 0 of 26, dc2-core1:eth3 0 of 26, dc2-core1:eth4 0 of 26, dc2-core2:eth3 0 of 26, dc2-core2:eth4 0 of 26, dc2-dist1:eth2 0 of 26, dc2-dist2:eth2 0 of 26, dc2-service:eth1 0 of 26, dc2-service:eth2 0 of 26, dc2-traffic:eth1 0 of 26, dc2-traffic:eth2 0 of 26 |
| 9.662 | dc1-traffic-via-dist1-to-dc1-service | 171 pings lost at one ping every 100 ms, traffic stopped for 39.661 to 39.864 s, request absent at destination; lost requests seen at dc1-service:eth1 0 of 171, dc1-service:eth2 0 of 171, dc1-traffic:eth1 0 of 171, dc1-traffic:eth2 146 of 171, dc2-core1:eth3 0 of 171, dc2-core1:eth4 0 of 171, dc2-core2:eth3 0 of 171, dc2-core2:eth4 0 of 171, dc2-dist1:eth2 0 of 171, dc2-dist2:eth2 0 of 171, dc2-service:eth1 0 of 171, dc2-service:eth2 0 of 171, dc2-traffic:eth1 0 of 171, dc2-traffic:eth2 0 of 171 |
| 9.731 | dc2-core1 log | interface,info dci link down |
| 9.732 | dc2-core2 log | interface,info dci link down |
| 9.733 | dc2-to-dc1-over-dci | 382 pings lost at one ping every 100 ms, traffic stopped for 39.633 to 39.838 s, request absent at destination; lost requests seen at dc1-service:eth1 0 of 382, dc1-service:eth2 0 of 382, dc1-traffic:eth1 8 of 382, dc1-traffic:eth2 0 of 382, dc2-core1:eth3 170 of 382, dc2-core1:eth4 381 of 382, dc2-core2:eth3 0 of 382, dc2-core2:eth4 0 of 382, dc2-dist1:eth2 382 of 382, dc2-dist2:eth2 0 of 382, dc2-service:eth1 0 of 382, dc2-service:eth2 0 of 382, dc2-traffic:eth1 382 of 382, dc2-traffic:eth2 0 of 382 |
| 9.844 | dc2-core2 log | interface,info ether4 link down |
| 10.128 | dc2-core1 log | interface,info ether4 link down |
| 10.678 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) off and all data cables down |
| 12.248 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 30.724 | state | dc1 power lost pass |
| 30.724 | step | dc1 power restored |
| 30.809 | power | restoring power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 31.731 | dc2-core1 log | interface,info dci link up |
| 31.732 | dc2-core2 log | interface,info dci link up |
| 31.766 | dc1-traffic-via-core1-to-vrrp | 171 pings lost at one ping every 100 ms, traffic stopped for 17.602 to 39.854 s, reply absent at source; lost requests seen at dc1-service:eth1 0 of 171, dc1-service:eth2 0 of 171, dc1-traffic:eth1 0 of 171, dc1-traffic:eth2 147 of 171, dc2-core1:eth3 0 of 171, dc2-core1:eth4 0 of 171, dc2-core2:eth3 0 of 171, dc2-core2:eth4 0 of 171, dc2-dist1:eth2 0 of 171, dc2-dist2:eth2 0 of 171, dc2-service:eth1 0 of 171, dc2-service:eth2 0 of 171, dc2-traffic:eth1 0 of 171, dc2-traffic:eth2 0 of 171; lost replies seen at dc1-service:eth1 0 of 171, dc1-service:eth2 0 of 171, dc1-traffic:eth1 0 of 171, dc1-traffic:eth2 0 of 171, dc2-core1:eth3 0 of 171, dc2-core1:eth4 0 of 171, dc2-core2:eth3 0 of 171, dc2-core2:eth4 0 of 171, dc2-dist1:eth2 0 of 171, dc2-dist2:eth2 0 of 171, dc2-service:eth1 0 of 171, dc2-service:eth2 0 of 171, dc2-traffic:eth1 0 of 171, dc2-traffic:eth2 0 of 171 |
| 31.790 | dc1-traffic-to-vrrp | 173 pings lost at one ping every 100 ms, traffic stopped for 17.8 to 40.063 s, reply absent at source; lost requests seen at dc1-service:eth1 0 of 173, dc1-service:eth2 0 of 173, dc1-traffic:eth1 2 of 173, dc1-traffic:eth2 147 of 173, dc2-core1:eth3 2 of 173, dc2-core1:eth4 2 of 173, dc2-core2:eth3 0 of 173, dc2-core2:eth4 0 of 173, dc2-dist1:eth2 0 of 173, dc2-dist2:eth2 0 of 173, dc2-service:eth1 0 of 173, dc2-service:eth2 0 of 173, dc2-traffic:eth1 0 of 173, dc2-traffic:eth2 0 of 173; lost replies seen at dc1-service:eth1 0 of 173, dc1-service:eth2 0 of 173, dc1-traffic:eth1 0 of 173, dc1-traffic:eth2 0 of 173, dc2-core1:eth3 0 of 173, dc2-core1:eth4 0 of 173, dc2-core2:eth3 2 of 173, dc2-core2:eth4 2 of 173, dc2-dist1:eth2 0 of 173, dc2-dist2:eth2 0 of 173, dc2-service:eth1 0 of 173, dc2-service:eth2 0 of 173, dc2-traffic:eth1 0 of 173, dc2-traffic:eth2 0 of 173 |
| 31.799 | dc1-traffic-to-dc1-service | 170 pings lost at one ping every 100 ms, traffic stopped for 17.51 to 39.762 s, request absent at destination; lost requests seen at dc1-service:eth1 0 of 170, dc1-service:eth2 0 of 170, dc1-traffic:eth1 0 of 170, dc1-traffic:eth2 147 of 170, dc2-core1:eth3 0 of 170, dc2-core1:eth4 0 of 170, dc2-core2:eth3 0 of 170, dc2-core2:eth4 0 of 170, dc2-dist1:eth2 0 of 170, dc2-dist2:eth2 0 of 170, dc2-service:eth1 0 of 170, dc2-service:eth2 0 of 170, dc2-traffic:eth1 0 of 170, dc2-traffic:eth2 0 of 170 |
| 31.844 | dc2-core2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 32.160 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 32.523 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) running and all data cables up |
| 49.510 | dc1-traffic-to-dc1-service | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.309 s, reply absent at source; lost requests seen at dc1-service:eth1 2 of 2, dc1-service:eth2 0 of 2, dc1-traffic:eth1 2 of 2, dc1-traffic:eth2 0 of 2, dc2-core1:eth3 0 of 2, dc2-core1:eth4 0 of 2, dc2-core2:eth3 0 of 2, dc2-core2:eth4 0 of 2, dc2-dist1:eth2 0 of 2, dc2-dist2:eth2 0 of 2, dc2-service:eth1 0 of 2, dc2-service:eth2 0 of 2, dc2-traffic:eth1 0 of 2, dc2-traffic:eth2 0 of 2; lost replies seen at dc1-service:eth1 0 of 2, dc1-service:eth2 2 of 2, dc1-traffic:eth1 0 of 2, dc1-traffic:eth2 2 of 2, dc2-core1:eth3 0 of 2, dc2-core1:eth4 0 of 2, dc2-core2:eth3 0 of 2, dc2-core2:eth4 0 of 2, dc2-dist1:eth2 0 of 2, dc2-dist2:eth2 0 of 2, dc2-service:eth1 0 of 2, dc2-service:eth2 0 of 2, dc2-traffic:eth1 0 of 2, dc2-traffic:eth2 0 of 2 |
| 54.819 | dc1-core2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe0a:cf00 via rest-api |
| 54.823 | dc1-dist1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fefb:ff00 via rest-api |
| 54.842 | dc1-core1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe2c:5200 via rest-api |
| 55.329 | dc1-dist2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe38:9d00 via rest-api |
| 55.329 | dc1-firewall log | system,error,critical login failure for user admin from fe80::5054:1ff:fe5f:9f00 via rest-api |
| 57.009 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 57.016 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 64.344 | recovery | full lab state after the power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service: pass |
| 80.345 | step | Power recovery |
| 83.345 | steps | last step ended |
| 84.258 | state | check after the steps: pass |
| 84.258 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 84.258 | state | Every switch runs with spanning tree off. pass |
| 84.258 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 84.258 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 84.258 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 84.258 | state | Both cables of every host are eligible in its LACP bond. pass |
| 84.259 | streams | measurement ended; captures wait for final replies |
| 84.780 | stopped | captures and streams stopped |
| 84.806 | dc1-core1 log | script,info networka site-power-loss end |
| 84.845 | dc1-core2 log | script,info networka site-power-loss end |
| 84.881 | dc1-dist1 log | script,info networka site-power-loss end |
| 84.916 | dc1-dist2 log | script,info networka site-power-loss end |
| 84.956 | dc1-firewall log | script,info networka site-power-loss end |
| 84.987 | dc2-core1 log | script,info networka site-power-loss end |
| 85.027 | dc2-core2 log | script,info networka site-power-loss end |
| 85.064 | dc2-dist1 log | script,info networka site-power-loss end |
| 85.106 | dc2-dist2 log | script,info networka site-power-loss end |
| 85.143 | dc2-firewall log | script,info networka site-power-loss end |
| 85.152 | switch log | marker 'networka site-power-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
