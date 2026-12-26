# PASS — baseline

Check forwarding inside each site, and across the DCI in both directions, with all four MLAG pairs connected and the dc1 firewall owning the VRRP address.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc1-traffic:via-core1 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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

## Path check · Steady traffic

**pass**
- dc1-traffic-to-dc1-service requests at dc1-traffic:eth2 · 38 of 38 delivered pings.
- dc1-traffic-to-dc1-service requests at dc1-service:eth2 · 38 of 38 delivered pings.
- dc1-traffic-to-dc1-service replies at dc1-traffic:eth2 · 38 of 38 delivered pings.
- dc1-traffic-to-dc1-service replies at dc1-service:eth2 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-service requests at dc2-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-service requests at dc2-service:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-service replies at dc2-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-service replies at dc2-service:eth2 · 39 of 39 delivered pings.
- dc1-to-dc2-over-dci requests at dc1-traffic:eth1 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci requests at dc1-dist1:eth2 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci requests at dc1-core1:eth3 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci requests at dc2-dist1:eth2 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci requests at dc2-traffic:eth1 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci replies at dc1-traffic:eth1 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci replies at dc1-dist1:eth2 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci replies at dc1-core1:eth3 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci replies at dc2-dist1:eth2 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci replies at dc2-traffic:eth1 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci requests at dc1-traffic:eth1 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci requests at dc1-dist1:eth2 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci requests at dc1-core1:eth3 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci requests at dc2-dist1:eth2 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci requests at dc2-traffic:eth1 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci replies at dc1-traffic:eth1 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci replies at dc1-dist1:eth2 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci replies at dc1-core1:eth3 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci replies at dc2-dist1:eth2 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci replies at dc2-traffic:eth1 · 40 of 40 delivered pings.
- dc1-traffic-to-vrrp requests at dc1-traffic:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-vrrp requests at dc1-dist2:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-vrrp requests at dc1-core2:eth4 · 39 of 39 delivered pings.
- dc1-traffic-to-vrrp replies at dc1-traffic:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-vrrp replies at dc1-dist2:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-vrrp replies at dc1-core2:eth4 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp requests at dc2-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp requests at dc2-dist2:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp requests at dc1-core2:eth3 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp requests at dc1-core2:eth4 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp replies at dc2-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp replies at dc2-dist2:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp replies at dc1-core2:eth3 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp replies at dc1-core2:eth4 · 39 of 39 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service requests at dc1-traffic:eth1 · 39 of 39 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service requests at dc1-service:eth1 · 39 of 39 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service replies at dc1-traffic:eth1 · 39 of 39 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service replies at dc1-service:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service requests at dc2-traffic:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service requests at dc2-service:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service replies at dc2-traffic:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service replies at dc2-service:eth1 · 39 of 39 delivered pings.
- dc1-traffic-via-core1-to-vrrp requests at dc1-traffic:eth1 · 39 of 39 delivered pings.
- dc1-traffic-via-core1-to-vrrp requests at dc1-dist1:eth2 · 39 of 39 delivered pings.
- dc1-traffic-via-core1-to-vrrp requests at dc1-core1:eth4 · 39 of 39 delivered pings.
- dc1-traffic-via-core1-to-vrrp replies at dc1-traffic:eth1 · 39 of 39 delivered pings.
- dc1-traffic-via-core1-to-vrrp replies at dc1-dist1:eth2 · 39 of 39 delivered pings.
- dc1-traffic-via-core1-to-vrrp replies at dc1-core1:eth4 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-firewall requests at dc2-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-firewall requests at dc2-dist2:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-firewall requests at dc2-core2:eth4 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-firewall replies at dc2-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-firewall replies at dc2-dist2:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-firewall replies at dc2-core2:eth4 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall requests at dc2-traffic:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall requests at dc2-dist1:eth2 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall requests at dc2-core1:eth4 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall replies at dc2-traffic:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall replies at dc2-dist1:eth2 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall replies at dc2-core1:eth4 · 39 of 39 delivered pings.

## Frame-rate check · dc1-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-core1:eth1 · 48 frames (24 from 52:54:00:0a:cf:01, 24 from 52:54:00:2c:52:01), most in 10 s: 48, from 0.807353 s (quiet window), most in 1 s: 12 · pass.
- dc1-core2:eth1 · 48 frames (24 from 52:54:00:0a:cf:01, 24 from 52:54:00:2c:52:01), most in 10 s: 48, from 0.807342 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 48 frames (24 from 52:54:00:38:9d:01, 24 from 52:54:00:fb:ff:01), most in 10 s: 46, from 0.162461 s (quiet window), most in 1 s: 10 · pass.
- dc1-dist2:eth1 · 48 frames (24 from 52:54:00:38:9d:01, 24 from 52:54:00:fb:ff:01), most in 10 s: 46, from 0.162468 s (quiet window), most in 1 s: 10 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 52 frames (26 from 52:54:00:f9:51:01, 26 from 52:54:00:fd:7e:01), most in 10 s: 48, from -0.014443 s (before the quiet window), most in 1 s: 8 · pass.
- dc2-core2:eth1 · 52 frames (26 from 52:54:00:f9:51:01, 26 from 52:54:00:fd:7e:01), most in 10 s: 48, from -0.01445 s (before the quiet window), most in 1 s: 8 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 48 frames (24 from 52:54:00:68:b2:01, 24 from 52:54:00:6e:dc:01), most in 10 s: 48, from 0.830482 s (quiet window), most in 1 s: 12 · pass.
- dc2-dist2:eth1 · 48 frames (24 from 52:54:00:68:b2:01, 24 from 52:54:00:6e:dc:01), most in 10 s: 48, from 0.830472 s (quiet window), most in 1 s: 12 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.798 | test | baseline started in lab large-mlag |
| -0.892 | state | lab state before the test, try 1: pass |
| -0.857 | dc1-core1 log | script,info networka baseline start |
| -0.827 | dc1-core2 log | script,info networka baseline start |
| -0.803 | dc1-dist1 log | script,info networka baseline start |
| -0.776 | dc1-dist2 log | script,info networka baseline start |
| -0.752 | dc1-firewall log | script,info networka baseline start |
| -0.713 | dc2-core1 log | script,info networka baseline start |
| -0.667 | dc2-core2 log | script,info networka baseline start |
| -0.636 | dc2-dist1 log | script,info networka baseline start |
| -0.600 | dc2-dist2 log | script,info networka baseline start |
| -0.564 | dc2-firewall log | script,info networka baseline start |
| -0.556 | switch log | marker 'networka baseline start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.286 | state | check before the steps: pass |
| -0.286 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.286 | state | Every switch runs with spanning tree off. pass |
| -0.286 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.286 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.286 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.286 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.139 | capture | started at dc1-core1:eth4 |
| -0.139 | capture | started at dc1-dist1:eth1 |
| -0.139 | capture | started at dc1-service:bond0 |
| -0.139 | capture | started at dc1-traffic:bond0 |
| -0.138 | capture | started at dc1-traffic:eth1 |
| -0.138 | capture | started at dc1-traffic:via-core1 |
| -0.087 | capture | started at dc1-core1:eth1 |
| -0.087 | capture | started at dc1-core1:eth3 |
| -0.087 | capture | started at dc1-core2:eth1 |
| -0.087 | capture | started at dc1-core2:eth3 |
| -0.087 | capture | started at dc1-core2:eth4 |
| -0.087 | capture | started at dc1-dist1:eth2 |
| -0.087 | capture | started at dc1-dist2:eth1 |
| -0.087 | capture | started at dc1-dist2:eth2 |
| -0.087 | capture | started at dc1-service:eth1 |
| -0.087 | capture | started at dc1-service:eth2 |
| -0.087 | capture | started at dc1-traffic:eth2 |
| -0.087 | capture | started at dc1-traffic:via-dist1 |
| -0.087 | capture | started at dc1-traffic:vlan390 |
| -0.087 | capture | started at dc2-core1:eth1 |
| -0.087 | capture | started at dc2-core1:eth4 |
| -0.086 | capture | started at dc2-core2:eth1 |
| -0.086 | capture | started at dc2-core2:eth4 |
| -0.086 | capture | started at dc2-dist1:eth1 |
| -0.086 | capture | started at dc2-dist1:eth2 |
| -0.086 | capture | started at dc2-dist2:eth1 |
| -0.086 | capture | started at dc2-dist2:eth2 |
| -0.086 | capture | started at dc2-service:bond0 |
| -0.086 | capture | started at dc2-service:eth1 |
| -0.086 | capture | started at dc2-service:eth2 |
| -0.086 | capture | started at dc2-traffic:bond0 |
| -0.086 | capture | started at dc2-traffic:eth1 |
| -0.086 | capture | started at dc2-traffic:eth2 |
| -0.086 | capture | started at dc2-traffic:via-core1 |
| -0.086 | capture | started at dc2-traffic:via-dist1 |
| -0.086 | capture | started at dc2-traffic:vlan390 |
| -0.031 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.027 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.024 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.020 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.019 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.018 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| -0.012 | dc1-traffic-via-dist1-to-dc1-service | started from dc1-traffic:via-dist1 to dc1-service:bond0 at 10.110.0.17 |
| -0.008 | dc2-traffic-via-dist1-to-dc2-service | started from dc2-traffic:via-dist1 to dc2-service:bond0 at 10.120.0.27 |
| -0.007 | dc1-traffic-via-core1-to-vrrp | started from dc1-traffic:via-core1 to 198.18.40.1 |
| -0.006 | dc2-traffic-to-dc2-firewall | started from dc2-traffic:vlan390 to 198.18.40.3 |
| -0.005 | dc2-traffic-via-core1-to-dc2-firewall | started from dc2-traffic:via-core1 to 198.18.40.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.969 | quiet window | clean |
| 4.969 | step | Steady traffic |
| 8.970 | steps | last step ended |
| 9.871 | state | check after the steps: pass |
| 9.871 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 9.871 | state | Every switch runs with spanning tree off. pass |
| 9.871 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 9.871 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 9.871 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 9.871 | state | Both cables of every host are eligible in its LACP bond. pass |
| 9.871 | streams | measurement ended; captures wait for final replies |
| 10.394 | stopped | captures and streams stopped |
| 10.432 | dc1-core1 log | script,info networka baseline end |
| 10.462 | dc1-core2 log | script,info networka baseline end |
| 10.493 | dc1-dist1 log | script,info networka baseline end |
| 10.537 | dc1-dist2 log | script,info networka baseline end |
| 10.575 | dc1-firewall log | script,info networka baseline end |
| 10.607 | dc2-core1 log | script,info networka baseline end |
| 10.640 | dc2-core2 log | script,info networka baseline end |
| 10.667 | dc2-dist1 log | script,info networka baseline end |
| 10.704 | dc2-dist2 log | script,info networka baseline end |
| 10.733 | dc2-firewall log | script,info networka baseline end |
| 10.738 | switch log | marker 'networka baseline end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
