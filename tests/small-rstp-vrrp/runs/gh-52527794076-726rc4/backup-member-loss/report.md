# FAIL — backup-member-loss

Withdraw and restore the VRRP backup's member to switch1 while comparing the virtual address and independent host traffic.

- Step Restore the backup's cable to switch1 is fail.
- Bridge host entries: switch1 learned 00:00:5e:00:01:14 away from bond-vrrp-primary. switch2 learned 00:00:5e:00:01:14 away from bond-vrrp-primary

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Withdraw the backup's cable to switch1 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Withdraw the backup's cable to switch1 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Withdraw the backup's cable to switch1 | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore the backup's cable to switch1 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore the backup's cable to switch1 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore the backup's cable to switch1 | host3:bond0 → 10.0.20.254 | 0 s | 3 at one ping every 100 ms | 0.208022 to 0.416995 s | fail |
| After the cable returns | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the cable returns | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the cable returns | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Withdraw the backup's cable to switch1 state** · pass
- The backup still has a working member and both VRRP roles remain the same. · pass

**Restore the backup's cable to switch1 state** · pass
- Both of the backup's bond members collect and distribute again. · pass

**quiet window** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Steady traffic

**pass**
- host4-to-host5-via-switch1 requests at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 96 of 96 delivered pings.

## Frame counts · Steady traffic

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.052451 | 13.054143 | 13.054143 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.052437 | 13.05415 | 13.05415 | pass |

## Frame counts · After the cable returns

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 572 | 35.048268 | 154.049102 | 154.049102 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 572 | 35.048282 | 154.049095 | 154.049095 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 155.049174 | 184.054313 | 184.054313 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 155.049191 | 184.054308 | 184.054308 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 890 frames (445 from 52:54:00:64:57:01, 445 from 52:54:00:c1:2e:01), most in 10 s: 56, from 9.05348 s (Steady traffic), most in 1 s: 12 · pass.
- switch2:eth1 · 890 frames (445 from 52:54:00:64:57:01, 445 from 52:54:00:c1:2e:01), most in 10 s: 56, from 9.0535 s (Steady traffic), most in 1 s: 12 · pass.

## Bridge host entries

**fail**
- switch1 · 359 samples across 5 steps, longest interval 0.500237 s.
- switch2 · 359 samples across 5 steps, longest interval 0.500383 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Withdraw the backup's cable to switch1 | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Restore the backup's cable to switch1 | bond-vrrp-primary | bond-vrrp-primary | 4 | 0 | 2 |
| switch1 | 00:00:5e:00:01:14 | After the cable returns | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Final observation | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Withdraw the backup's cable to switch1 | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Restore the backup's cable to switch1 | bond-vrrp-primary | bond-vrrp-primary | 4 | 0 | 2 |
| switch2 | 00:00:5e:00:01:14 | After the cable returns | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Final observation | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | ARP 2, MNDP 14, VRRP 1 |
| switch1:eth2 | 00:00:5e:00:01:14 | CDP 6, LLDP 6, VRRP 180 |
| switch1:eth3 | 00:00:5e:00:01:14 | CDP 2, ICMPv6 2, LLDP 1 |
| switch1:eth4 | 00:00:5e:00:01:14 | 0 |
| switch2:eth1 | 00:00:5e:00:01:14 | CDP 8, ICMPv6 2, VRRP 180 |
| switch2:eth2 | 00:00:5e:00:01:14 | ARP 7, MNDP 12 |
| switch2:eth3 | 00:00:5e:00:01:14 | ARP 2, MNDP 2, VRRP 1 |
| switch2:eth4 | 00:00:5e:00:01:14 | 0 |

Each interval spans the start of the last read on the old port through the end of the first read on the new port. Candidates entered the new port on either peer. A read can overlap a frame. Timing alone cannot establish what the bridge learned.

| Device | MAC | From | To | Interval (s) | Candidates at the new port |
| --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | bond-vrrp-primary | bond-vrrp-backup | 26.513239 to 27.018701 | switch1:eth3 #1 (local, between reads), switch1:eth3 #2 (local, between reads), switch1:eth3 #3 (local, overlaps read), switch1:eth3 #4 (local, overlaps read), switch1:eth3 #5 (local, overlaps read), switch2:eth3 #1 (other switch, between reads), switch2:eth3 #2 (other switch, between reads), switch2:eth3 #3 (other switch, overlaps read), switch2:eth3 #4 (other switch, overlaps read) |
| switch2 | 00:00:5e:00:01:14 | bond-vrrp-primary | bond-vrrp-backup | 26.513525 to 27.017505 | switch1:eth3 #1 (other switch, between reads), switch1:eth3 #2 (other switch, between reads), switch1:eth3 #3 (other switch, overlaps read), switch1:eth3 #4 (other switch, overlaps read), switch2:eth3 #1 (local, between reads), switch2:eth3 #2 (local, between reads), switch2:eth3 #3 (local, overlaps read), switch2:eth3 #4 (local, overlaps read) |
| switch1 | 00:00:5e:00:01:14 | bond-vrrp-backup | bond-vrrp-primary | 27.013329 to 27.517279 | switch1:eth2 #28 (local, between reads) |
| switch2 | 00:00:5e:00:01:14 | bond-vrrp-backup | bond-vrrp-primary | 27.013599 to 27.517776 | switch1:eth2 #28 (other switch, between reads) |
| switch1 | 00:00:5e:00:01:14 | bond-vrrp-primary | bond-vrrp-backup | 31.514180 to 32.018325 | switch2:eth3 #5 (other switch, between reads) |
| switch2 | 00:00:5e:00:01:14 | bond-vrrp-primary | bond-vrrp-backup | 31.514431 to 32.018894 | switch2:eth3 #5 (local, between reads) |
| switch1 | 00:00:5e:00:01:14 | bond-vrrp-backup | bond-vrrp-primary | 32.014267 to 32.518916 | switch1:eth2 #35 (local, between reads) |
| switch2 | 00:00:5e:00:01:14 | bond-vrrp-backup | bond-vrrp-primary | 32.014522 to 32.519091 | switch1:eth2 #35 (other switch, between reads) |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.184251 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 4.184703 | switch2:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 5.185380 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.185658 | switch2:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 6.186511 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.186820 | switch2:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 7.187628 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.187925 | switch2:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 8.188794 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.189085 | switch2:eth1 | 29 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 9.189931 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.190265 | switch2:eth1 | 34 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 10.191029 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.191278 | switch2:eth1 | 37 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 11.192182 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.192486 | switch2:eth1 | 40 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 12.193303 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.193616 | switch2:eth1 | 43 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 13.194443 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.194714 | switch2:eth1 | 46 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 14.195595 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.195835 | switch2:eth1 | 53 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 15.196690 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.196913 | switch2:eth1 | 56 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 16.197850 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.198096 | switch2:eth1 | 59 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 17.198949 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.199210 | switch2:eth1 | 62 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 18.200074 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.200254 | switch2:eth1 | 65 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 19.200272 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.200494 | switch2:eth1 | 68 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 20.201289 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.201490 | switch2:eth1 | 71 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 21.202425 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.202651 | switch2:eth1 | 74 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 22.203557 | switch1:eth2 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.203791 | switch2:eth1 | 77 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 23.204678 | switch1:eth2 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.204890 | switch2:eth1 | 80 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | 8984138c4b3a5329 |
| 25.273042 | switch2:eth2 | 2 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 26.810429 | switch2:eth3 | 1 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | 329f0be1e2074880 |
| 26.810471 | switch2:eth3 | 2 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 26.810782 | switch1:eth1 | 66 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 50 | VRRP | src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 | eb60f766785cb5e2 |
| 26.811019 | switch1:eth1 | 67 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 46 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | 07fc4c4946010f0d |
| 26.811080 | switch1:eth1 | 68 | 52:54:00:64:57:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 2, MAC 00:00:5e:00:01:14 | 7da0161c53449f7d |
| 26.811303 | switch2:eth1 | 94 | 52:54:00:c1:2e:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 2, MAC 00:00:5e:00:01:14 | 4c1f47afb1f21781 |
| 26.833898 | switch1:eth3 | 1 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 26.834313 | switch2:eth1 | 95 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 114 | ICMPv6 | src=:: dst=ff02::16 type=143 | 833ac8f6f9525edd |
| 26.893901 | switch1:eth3 | 2 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 110 | ICMPv6 | src=:: dst=ff02::16 type=143 | bae173997d490449 |
| 26.894170 | switch2:eth1 | 96 | 00:00:5e:00:01:14 | 33:33:00:00:00:16 | 114 | ICMPv6 | src=:: dst=ff02::16 type=143 | 833ac8f6f9525edd |
| 27.017401 | switch2:eth3 | 3 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 199 | MNDP | src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | c08fa10e28c85d56 |
| 27.017435 | switch2:eth3 | 4 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 179 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | c227688dbf6e1957 |
| 27.017470 | switch1:eth3 | 3 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 161 | CDP | device=vrrp-backup port=vrrp-lan | c1622e65f5f481c4 |
| 27.017501 | switch1:eth3 | 4 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 121 | CDP | device=vrrp-backup port=vrrp-lan | 79cdaf15e860eb7f |
| 27.017515 | switch1:eth3 | 5 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 143 | LLDP | system=vrrp-backup chassis=52:54:00:59:f1:00 | 4642a8340f6d606a |
| 27.017872 | switch1:eth1 | 70 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 203 | MNDP | src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 | 5bfc1d97f41ac9ea |
| 27.017948 | switch2:eth1 | 97 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 165 | CDP | device=vrrp-backup port=vrrp-lan | 42d3d6ef3ae79142 |
| 27.017949 | switch1:eth1 | 71 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 183 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 | 602f4b16b57220f7 |
| 27.018035 | switch2:eth1 | 98 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 125 | CDP | device=vrrp-backup port=vrrp-lan | 356b4fe32f386893 |
| 27.211458 | switch1:eth2 | 28 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 27.211780 | switch2:eth1 | 100 | 52:54:00:c1:2e:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 | 56b5bf96ccc8759c |
| 27.212038 | switch1:eth1 | 73 | 52:54:00:64:57:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 | 4ff09956fe3b8b41 |
| 28.206814 | switch1:eth1 | 74 | 52:54:00:64:57:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 | 4ff09956fe3b8b41 |
| 28.207000 | switch2:eth1 | 102 | 52:54:00:c1:2e:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 | 56b5bf96ccc8759c |
| 28.443060 | switch1:eth2 | 30 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 28.443082 | switch1:eth2 | 31 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:1c:e5:00 | 7f7b69834955811b |
| 28.443152 | switch2:eth2 | 3 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 967b2d02abdc59c2 |
| 28.443229 | switch2:eth2 | 4 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 00ae47d1f5684231 |
| 28.443437 | switch2:eth1 | 105 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 28.443772 | switch1:eth1 | 76 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 16505edf80bb9a8b |
| 28.443795 | switch1:eth1 | 77 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | cf59f9619b54ed9e |
| 31.817074 | switch2:eth3 | 5 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 42 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | fad67ed17e474b70 |
| 31.817453 | switch1:eth1 | 84 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 46 | ARP | op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 | 07fc4c4946010f0d |
| 31.817492 | switch1:eth1 | 85 | 52:54:00:64:57:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 2, MAC 00:00:5e:00:01:14 | e1d7194f25f82427 |
| 31.817795 | switch2:eth1 | 116 | 52:54:00:c1:2e:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 2, MAC 00:00:5e:00:01:14 | 751f101490188f28 |
| 32.217131 | switch1:eth2 | 35 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 32.217457 | switch2:eth1 | 118 | 52:54:00:c1:2e:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 | e2d68d626acb9ef2 |
| 32.217708 | switch1:eth1 | 88 | 52:54:00:64:57:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 | c4dd5d6c50b54593 |
| 33.217697 | switch1:eth1 | 89 | 52:54:00:64:57:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 | c4dd5d6c50b54593 |
| 33.217716 | switch2:eth1 | 120 | 52:54:00:c1:2e:01 | 01:80:c2:00:00:0e | 71 | MLAG sync | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 | e2d68d626acb9ef2 |
| 50.361044 | switch2:eth2 | 5 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 58.451292 | switch2:eth2 | 6 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | ea2b0746421808dd |
| 58.451316 | switch2:eth2 | 7 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 1f82bf20a974884c |
| 58.451348 | switch1:eth2 | 62 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 58.451436 | switch1:eth2 | 63 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:1c:e5:00 | 7f7b69834955811b |
| 58.451805 | switch2:eth1 | 206 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 58.451860 | switch1:eth1 | 149 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 56b42877b2028818 |
| 58.451881 | switch1:eth1 | 150 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | fba18c9c1b333d09 |
| 75.449071 | switch2:eth2 | 8 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 88.443598 | switch2:eth2 | 9 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5aa19372fc59f93d |
| 88.443614 | switch2:eth2 | 10 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | ff8404c03fb66c12 |
| 88.443710 | switch1:eth2 | 94 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 88.443816 | switch1:eth2 | 95 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:1c:e5:00 | 7f7b69834955811b |
| 88.443956 | switch2:eth1 | 309 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 88.444150 | switch1:eth1 | 223 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 92de6ecd6d4a5d5c |
| 88.444165 | switch1:eth1 | 224 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | badf0dc56ac37b4b |
| 100.536998 | switch2:eth2 | 11 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 118.453699 | switch2:eth2 | 12 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | ccc052a49bd3061a |
| 118.453729 | switch2:eth2 | 13 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | e7626df35254fac4 |
| 118.453776 | switch1:eth2 | 126 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 118.453922 | switch1:eth2 | 127 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:1c:e5:00 | 7f7b69834955811b |
| 118.454144 | switch2:eth1 | 410 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 118.454581 | switch1:eth1 | 295 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 1bdd7a3e1e0c04cc |
| 118.454626 | switch1:eth1 | 296 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | df61c72bfda9d567 |
| 125.625111 | switch2:eth2 | 14 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 148.456090 | switch2:eth2 | 15 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 577c782e20771c2e |
| 148.456107 | switch2:eth2 | 16 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 509793ea246343fa |
| 148.456137 | switch1:eth2 | 158 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 148.456154 | switch1:eth2 | 159 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:1c:e5:00 | 7f7b69834955811b |
| 148.456583 | switch1:eth1 | 369 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 827621ef7226691f |
| 148.456604 | switch1:eth1 | 370 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | ef376b03242e7f96 |
| 148.456882 | switch2:eth1 | 513 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |
| 150.713017 | switch2:eth2 | 17 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 175.800997 | switch2:eth2 | 18 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 178.459711 | switch2:eth2 | 19 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 314425e91337f735 |
| 178.459784 | switch2:eth2 | 20 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | eafbbb00eb53f28a |
| 178.459831 | switch1:eth2 | 190 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 178.459876 | switch1:eth2 | 191 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:1c:e5:00 | 7f7b69834955811b |
| 178.460244 | switch1:eth1 | 443 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 224 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 4b1d3345b8d31db8 |
| 178.460263 | switch1:eth1 | 444 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 204 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | aa9b57d26481ffba |
| 178.460283 | switch2:eth1 | 616 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 195 | CDP | device=vrrp-primary port=vrrp-lan | b15fc59974f00b89 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 369 samples, 0 unreachable, longest interval 0.501502 s.
- vrrp-backup · 369 samples, 0 unreachable, longest interval 0.502341 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 369 samples, 0 unreachable, longest interval 0.500182 s.
- switch2 · 369 samples, 0 unreachable, longest interval 0.500444 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.234 | 3.767 | 211 | 141 |
| switch1 | ether2 | -0.234 | 3.767 | 55 | 38 |
| switch1 | ether3 | -0.234 | 3.767 | 28 | 61 |
| switch1 | ether4 | -0.234 | 3.767 | 33 | 12 |
| switch1 | ether5 | -0.234 | 3.767 | 67 | 16 |
| switch1 | ether6 | -0.234 | 3.767 | 54 | 48 |
| switch1 | ether7 | -0.234 | 3.767 | 51 | 51 |
| switch1 | bond-vrrp-backup | -0.234 | 3.767 | 33 | 12 |
| switch1 | bond-vrrp-primary | -0.234 | 3.767 | 28 | 61 |
| switch1 | bridge | -0.234 | 3.767 | 0 | 3 |
| switch1 | host3 | -0.234 | 3.767 | 67 | 16 |
| switch1 | host4 | -0.234 | 3.767 | 54 | 48 |
| switch1 | host5 | -0.234 | 3.767 | 51 | 51 |
| switch1 | lo | -0.234 | 3.767 | 1 | 1 |
| switch1 | mgmt | -0.234 | 3.767 | 213 | 137 |
| switch2 | ether1 | -0.233 | 3.767 | 195 | 145 |
| switch2 | ether2 | -0.233 | 3.767 | 38 | 59 |
| switch2 | ether3 | -0.233 | 3.767 | 57 | 17 |
| switch2 | ether4 | -0.233 | 3.767 | 22 | 13 |
| switch2 | ether5 | -0.233 | 3.767 | 25 | 47 |
| switch2 | ether6 | -0.233 | 3.767 | 51 | 47 |
| switch2 | ether7 | -0.233 | 3.767 | 51 | 47 |
| switch2 | bond-vrrp-backup | -0.233 | 3.767 | 22 | 13 |
| switch2 | bond-vrrp-primary | -0.233 | 3.767 | 57 | 17 |
| switch2 | bridge | -0.233 | 3.767 | 0 | 3 |
| switch2 | host3 | -0.233 | 3.767 | 25 | 47 |
| switch2 | host4 | -0.233 | 3.767 | 51 | 47 |
| switch2 | host5 | -0.233 | 3.767 | 51 | 47 |
| switch2 | lo | -0.233 | 3.767 | 1 | 1 |
| switch2 | mgmt | -0.233 | 3.767 | 197 | 141 |

**Steady traffic**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.767 | 13.767 | 294 | 220 |
| switch1 | ether2 | 3.767 | 13.767 | 37 | 24 |
| switch1 | ether3 | 3.767 | 13.767 | 10 | 115 |
| switch1 | ether4 | 3.767 | 13.767 | 20 | 9 |
| switch1 | ether5 | 3.767 | 13.767 | 115 | 10 |
| switch1 | ether6 | 3.767 | 13.767 | 106 | 106 |
| switch1 | ether7 | 3.767 | 13.767 | 106 | 106 |
| switch1 | bond-vrrp-backup | 3.767 | 13.767 | 20 | 9 |
| switch1 | bond-vrrp-primary | 3.767 | 13.767 | 10 | 115 |
| switch1 | host3 | 3.767 | 13.767 | 115 | 10 |
| switch1 | host4 | 3.767 | 13.767 | 106 | 106 |
| switch1 | host5 | 3.767 | 13.767 | 106 | 106 |
| switch1 | mgmt | 3.767 | 13.767 | 294 | 219 |
| switch2 | ether1 | 3.767 | 13.767 | 290 | 225 |
| switch2 | ether2 | 3.767 | 13.767 | 24 | 37 |
| switch2 | ether3 | 3.767 | 13.767 | 105 | 9 |
| switch2 | ether4 | 3.767 | 13.767 | 9 | 9 |
| switch2 | ether5 | 3.767 | 13.767 | 9 | 105 |
| switch2 | ether6 | 3.767 | 13.767 | 105 | 105 |
| switch2 | ether7 | 3.767 | 13.767 | 105 | 105 |
| switch2 | bond-vrrp-backup | 3.767 | 13.767 | 9 | 9 |
| switch2 | bond-vrrp-primary | 3.767 | 13.767 | 105 | 9 |
| switch2 | host3 | 3.767 | 13.767 | 9 | 105 |
| switch2 | host4 | 3.767 | 13.767 | 105 | 105 |
| switch2 | host5 | 3.767 | 13.767 | 105 | 105 |
| switch2 | mgmt | 3.767 | 13.767 | 290 | 224 |

**Withdraw the backup's cable to switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.767 | 23.767 | 298 | 216 |
| switch1 | ether2 | 13.767 | 23.767 | 35 | 24 |
| switch1 | ether3 | 13.767 | 23.767 | 10 | 115 |
| switch1 | ether4 | 13.767 | 23.767 | 1 | 0 |
| switch1 | ether5 | 13.767 | 23.767 | 115 | 10 |
| switch1 | ether6 | 13.767 | 23.767 | 105 | 107 |
| switch1 | ether7 | 13.767 | 23.767 | 106 | 106 |
| switch1 | bond-vrrp-backup | 13.767 | 23.767 | 1 | 0 |
| switch1 | bond-vrrp-primary | 13.767 | 23.767 | 10 | 115 |
| switch1 | host3 | 13.767 | 23.767 | 115 | 10 |
| switch1 | host4 | 13.767 | 23.767 | 105 | 107 |
| switch1 | host5 | 13.767 | 23.767 | 106 | 106 |
| switch1 | mgmt | 13.767 | 23.767 | 297 | 215 |
| switch2 | ether1 | 13.767 | 23.767 | 296 | 228 |
| switch2 | ether2 | 13.767 | 23.767 | 24 | 35 |
| switch2 | ether3 | 13.767 | 23.767 | 105 | 9 |
| switch2 | ether4 | 13.767 | 23.767 | 19 | 9 |
| switch2 | ether5 | 13.767 | 23.767 | 9 | 106 |
| switch2 | ether6 | 13.767 | 23.767 | 105 | 106 |
| switch2 | ether7 | 13.767 | 23.767 | 105 | 106 |
| switch2 | bond-vrrp-backup | 13.767 | 23.767 | 19 | 9 |
| switch2 | bond-vrrp-primary | 13.767 | 23.767 | 105 | 9 |
| switch2 | host3 | 13.767 | 23.767 | 9 | 106 |
| switch2 | host4 | 13.767 | 23.767 | 105 | 106 |
| switch2 | host5 | 13.767 | 23.767 | 105 | 106 |
| switch2 | mgmt | 13.767 | 23.767 | 296 | 228 |

**Restore the backup's cable to switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 23.767 | 33.767 | 299 | 215 |
| switch1 | ether2 | 23.767 | 33.767 | 52 | 44 |
| switch1 | ether3 | 23.767 | 33.767 | 20 | 114 |
| switch1 | ether4 | 23.767 | 33.767 | 37 | 23 |
| switch1 | ether5 | 23.767 | 33.767 | 126 | 12 |
| switch1 | ether6 | 23.767 | 33.767 | 111 | 106 |
| switch1 | ether7 | 23.767 | 33.767 | 110 | 107 |
| switch1 | bond-vrrp-backup | 23.767 | 33.767 | 37 | 23 |
| switch1 | bond-vrrp-primary | 23.767 | 33.767 | 20 | 114 |
| switch1 | bridge | 23.767 | 33.767 | 0 | 3 |
| switch1 | host3 | 23.767 | 33.767 | 126 | 12 |
| switch1 | host4 | 23.767 | 33.767 | 111 | 106 |
| switch1 | host5 | 23.767 | 33.767 | 110 | 107 |
| switch1 | lo | 23.767 | 33.767 | 1 | 1 |
| switch1 | mgmt | 23.767 | 33.767 | 302 | 217 |
| switch2 | ether1 | 23.767 | 33.767 | 293 | 228 |
| switch2 | ether2 | 23.767 | 33.767 | 44 | 52 |
| switch2 | ether3 | 23.767 | 33.767 | 113 | 16 |
| switch2 | ether4 | 23.767 | 33.767 | 26 | 18 |
| switch2 | ether5 | 23.767 | 33.767 | 28 | 107 |
| switch2 | ether6 | 23.767 | 33.767 | 110 | 106 |
| switch2 | ether7 | 23.767 | 33.767 | 110 | 106 |
| switch2 | bond-vrrp-backup | 23.767 | 33.767 | 26 | 18 |
| switch2 | bond-vrrp-primary | 23.767 | 33.767 | 113 | 16 |
| switch2 | bridge | 23.767 | 33.767 | 0 | 3 |
| switch2 | host3 | 23.767 | 33.767 | 28 | 107 |
| switch2 | host4 | 23.767 | 33.767 | 110 | 106 |
| switch2 | host5 | 23.767 | 33.767 | 110 | 106 |
| switch2 | lo | 23.767 | 33.767 | 1 | 1 |
| switch2 | mgmt | 23.767 | 33.767 | 295 | 230 |

**After the cable returns**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 33.767 | 153.767 | 3549 | 2630 |
| switch1 | ether2 | 33.767 | 153.767 | 458 | 332 |
| switch1 | ether3 | 33.767 | 153.767 | 148 | 1412 |
| switch1 | ether4 | 33.767 | 153.767 | 269 | 127 |
| switch1 | ether5 | 33.767 | 153.767 | 1438 | 120 |
| switch1 | ether6 | 33.767 | 153.767 | 1285 | 1271 |
| switch1 | ether7 | 33.767 | 153.767 | 1285 | 1271 |
| switch1 | bond-vrrp-backup | 33.767 | 153.767 | 269 | 127 |
| switch1 | bond-vrrp-primary | 33.767 | 153.767 | 148 | 1412 |
| switch1 | bridge | 33.767 | 153.767 | 0 | 12 |
| switch1 | host3 | 33.767 | 153.767 | 1438 | 120 |
| switch1 | host4 | 33.767 | 153.767 | 1285 | 1271 |
| switch1 | host5 | 33.767 | 153.767 | 1285 | 1271 |
| switch1 | lo | 33.767 | 153.767 | 4 | 4 |
| switch1 | mgmt | 33.767 | 153.767 | 3556 | 2637 |
| switch2 | ether1 | 33.767 | 153.767 | 3525 | 2636 |
| switch2 | ether2 | 33.767 | 153.767 | 332 | 458 |
| switch2 | ether3 | 33.767 | 153.767 | 1300 | 138 |
| switch2 | ether4 | 33.767 | 153.767 | 150 | 125 |
| switch2 | ether5 | 33.767 | 153.767 | 166 | 1274 |
| switch2 | ether6 | 33.767 | 153.767 | 1283 | 1269 |
| switch2 | ether7 | 33.767 | 153.767 | 1283 | 1269 |
| switch2 | bond-vrrp-backup | 33.767 | 153.767 | 150 | 125 |
| switch2 | bond-vrrp-primary | 33.767 | 153.767 | 1300 | 138 |
| switch2 | bridge | 33.767 | 153.767 | 0 | 12 |
| switch2 | host3 | 33.767 | 153.767 | 166 | 1274 |
| switch2 | host4 | 33.767 | 153.767 | 1283 | 1269 |
| switch2 | host5 | 33.767 | 153.767 | 1283 | 1269 |
| switch2 | lo | 33.767 | 153.767 | 4 | 4 |
| switch2 | mgmt | 33.767 | 153.767 | 3533 | 2643 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 153.767 | 183.767 | 862 | 620 |
| switch1 | ether2 | 153.767 | 183.767 | 110 | 82 |
| switch1 | ether3 | 153.767 | 183.767 | 34 | 341 |
| switch1 | ether4 | 153.767 | 183.767 | 64 | 31 |
| switch1 | ether5 | 153.767 | 183.767 | 347 | 28 |
| switch1 | ether6 | 153.767 | 183.767 | 311 | 307 |
| switch1 | ether7 | 153.767 | 183.767 | 311 | 307 |
| switch1 | bond-vrrp-backup | 153.767 | 183.767 | 64 | 31 |
| switch1 | bond-vrrp-primary | 153.767 | 183.767 | 34 | 341 |
| switch1 | bridge | 153.767 | 183.767 | 0 | 3 |
| switch1 | host3 | 153.767 | 183.767 | 358 | 29 |
| switch1 | host4 | 153.767 | 183.767 | 321 | 318 |
| switch1 | host5 | 153.767 | 183.767 | 321 | 318 |
| switch1 | lo | 153.767 | 183.767 | 1 | 1 |
| switch1 | mgmt | 153.767 | 183.767 | 892 | 642 |
| switch2 | ether1 | 153.767 | 183.767 | 895 | 661 |
| switch2 | ether2 | 153.767 | 183.767 | 84 | 113 |
| switch2 | ether3 | 153.767 | 183.767 | 325 | 34 |
| switch2 | ether4 | 153.767 | 183.767 | 37 | 32 |
| switch2 | ether5 | 153.767 | 183.767 | 42 | 319 |
| switch2 | ether6 | 153.767 | 183.767 | 321 | 317 |
| switch2 | ether7 | 153.767 | 183.767 | 321 | 317 |
| switch2 | bond-vrrp-backup | 153.767 | 183.767 | 37 | 32 |
| switch2 | bond-vrrp-primary | 153.767 | 183.767 | 325 | 34 |
| switch2 | bridge | 153.767 | 183.767 | 0 | 3 |
| switch2 | host3 | 153.767 | 183.767 | 42 | 319 |
| switch2 | host4 | 153.767 | 183.767 | 321 | 317 |
| switch2 | host5 | 153.767 | 183.767 | 321 | 317 |
| switch2 | lo | 153.767 | 183.767 | 1 | 1 |
| switch2 | mgmt | 153.767 | 183.767 | 897 | 663 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 922 samples, 0 unreachable, longest interval 0.200895 s.
- host5 · 922 samples, 0 unreachable, longest interval 0.200636 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.032 | 3.969 | 42 | 41 |
| host4 | eth2 | -0.032 | 3.969 | 42 | 42 |
| host5 | eth1 | -0.031 | 3.970 | 42 | 42 |
| host5 | eth2 | -0.031 | 3.970 | 42 | 42 |

**Steady traffic**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.969 | 13.974 | 107 | 106 |
| host4 | eth2 | 3.969 | 13.974 | 106 | 105 |
| host5 | eth1 | 3.970 | 13.975 | 107 | 106 |
| host5 | eth2 | 3.970 | 13.975 | 106 | 105 |

**Withdraw the backup's cable to switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.974 | 23.979 | 107 | 106 |
| host4 | eth2 | 13.974 | 23.979 | 106 | 106 |
| host5 | eth1 | 13.975 | 23.979 | 106 | 107 |
| host5 | eth2 | 13.975 | 23.979 | 106 | 106 |

**Restore the backup's cable to switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 23.979 | 34.184 | 108 | 114 |
| host4 | eth2 | 23.979 | 34.184 | 108 | 113 |
| host5 | eth1 | 23.979 | 34.184 | 109 | 113 |
| host5 | eth2 | 23.979 | 34.184 | 108 | 113 |

**After the cable returns**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 34.184 | 154.041 | 1269 | 1282 |
| host4 | eth2 | 34.184 | 154.041 | 1267 | 1281 |
| host5 | eth1 | 34.184 | 154.041 | 1269 | 1282 |
| host5 | eth2 | 34.184 | 154.041 | 1267 | 1281 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 154.041 | 184.054 | 318 | 322 |
| host4 | eth2 | 154.041 | 184.054 | 318 | 321 |
| host5 | eth1 | 154.041 | 184.054 | 318 | 322 |
| host5 | eth2 | 154.041 | 184.054 | 318 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.233 | test | backup-member-loss started in lab small-rstp-vrrp |
| -0.599 | state | lab state before the test, try 1: pass |
| -0.564 | switch1 log | script,info networka backup-member-loss start |
| -0.533 | switch2 log | script,info networka backup-member-loss start |
| -0.508 | vrrp-backup log | script,info networka backup-member-loss start |
| -0.485 | vrrp-primary log | script,info networka backup-member-loss start |
| -0.483 | switch log | marker 'networka backup-member-loss start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.234 | state | check before the steps: pass |
| -0.234 | state | All four CHRs run the selected RouterOS build. pass |
| -0.234 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.234 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.234 | state | Both peers use the selected fallback setting. pass |
| -0.234 | state | The two router bonds can collect and distribute on both members. pass |
| -0.234 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.234 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.234 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.234 | state | watching MLAG state on switch1, switch2 |
| -0.234 | state | watching host bonds on host4, host5 |
| -0.234 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.234 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.233 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.233 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c1:2e:05 |
| -0.233 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c1:2e:05 |
| -0.232 | vrrp-primary VRRP | master (read ended at -0.186 s) |
| -0.232 | vrrp-backup VRRP | backup (read ended at -0.186 s) |
| -0.231 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c1:2e:06 |
| -0.231 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c1:2e:06 |
| -0.112 | capture | started at host3:bond0 |
| -0.112 | capture | started at host4:bond0 |
| -0.112 | capture | started at host4:eth1 |
| -0.112 | capture | started at host4:eth2 |
| -0.112 | capture | started at host5:bond0 |
| -0.112 | capture | started at host5:eth1 |
| -0.111 | capture | started at host5:eth2 |
| -0.111 | capture | started at switch1:eth1 |
| -0.111 | capture | started at switch1:eth3 |
| -0.111 | capture | started at switch2:eth1 |
| -0.111 | capture | started at vrrp-backup:eth1 |
| -0.007 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.009 | quiet window | clean |
| 4.009 | state | watching bridge host entries on switch1, switch2 |
| 4.010 | step | Steady traffic |
| 4.509 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.514 s) |
| 4.510 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.513 s) |
| 14.010 | step | Withdraw the backup's cable to switch1 |
| 14.047 | cable | vrrp-backup:eth1 set down |
| 14.047 | cable | vrrp-backup:eth1 down at both ends |
| 14.079 | switch1 log | interface,info bond-vrrp-backup link down |
| 14.210 | switch1 log | interface,info ether4 link down |
| 14.318 | vrrp-backup log | interface,info ether2 link down |
| 24.126 | state | Withdraw the backup's cable to switch1 pass |
| 24.126 | step | Restore the backup's cable to switch1 |
| 24.147 | cable | vrrp-backup:eth1 set up |
| 24.147 | cable | vrrp-backup:eth1 up at both ends |
| 24.199 | switch1 log | interface,info bond-vrrp-backup link up |
| 24.202 | switch1 log | bridge,stp bond-vrrp-backup:0  becomes Designated |
| 24.202 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_SYNCED |
| 24.202 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_LEARN |
| 24.202 | switch1 log | bridge,stp bond-vrrp-backup:0  learning |
| 24.202 | switch1 log | bridge,stp,debug bond-vrrp-backup:0  role transition DESIGNATED\_FORWARD |
| 24.202 | switch1 log | bridge,stp bond-vrrp-backup:0  forwarding |
| 24.222 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.317 | vrrp-backup log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.273 | switch2:eth2 ingress #2 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 26.809 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 26.810 | switch2:eth3 ingress #1 | VRRP · src=10.0.20.102 dst=224.0.0.18 version=3 vrid=20 priority=100 |
| 26.810 | switch2:eth3 ingress #2 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 26.811 | switch1:eth1 ingress #67 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 26.811 | switch1:eth1 ingress #68 | VLAN 20, mlag-id 2, MAC 00:00:5e:00:01:14 |
| 26.811 | switch2:eth1 ingress #94 | VLAN 20, mlag-id 2, MAC 00:00:5e:00:01:14 |
| 26.834 | switch1:eth3 ingress #1 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 26.894 | switch1:eth3 ingress #2 | ICMPv6 · src=:: dst=ff02::16 type=143 |
| 27.013 | switch1 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 27.019 s) |
| 27.014 | switch2 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 27.018 s) |
| 27.017 | switch2:eth3 ingress #3 | MNDP · src=:: dst=ff02::1 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 27.017 | switch2:eth3 ingress #4 | MNDP · src=10.0.20.254 dst=255.255.255.255 identity=vrrp-backup mac=00:00:5e:00:01:14 |
| 27.017 | switch1:eth3 ingress #3 | CDP · device=vrrp-backup port=vrrp-lan |
| 27.018 | switch1:eth3 ingress #4 | CDP · device=vrrp-backup port=vrrp-lan |
| 27.018 | switch1:eth3 ingress #5 | LLDP · system=vrrp-backup chassis=52:54:00:59:f1:00 |
| 27.211 | switch1:eth2 ingress #28 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 27.212 | switch2:eth1 ingress #100 | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 |
| 27.212 | switch1:eth1 ingress #73 | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 |
| 27.212 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 27.513 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 27.517 s) |
| 27.514 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 27.518 s) |
| 28.051 | vrrp-primary log | interface,warning uplink: bridge RX looped packet - MAC 00:00:5e:00:01:14 -&gt; ff:ff:ff:ff:ff:ff ETHERTYPE 0x0800 IP UDP 10.0.20.254:5678 -&gt; 255.255.255.255:5678 |
| 28.207 | switch1:eth1 ingress #74 | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 |
| 28.207 | switch2:eth1 ingress #102 | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 |
| 31.817 | switch2:eth3 ingress #5 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 31.817 | switch1:eth1 ingress #84 | ARP · op=request spa=10.0.20.254 tpa=10.0.20.254 sha=00:00:5e:00:01:14 tha=00:00:00:00:00:00 |
| 31.817 | switch1:eth1 ingress #85 | VLAN 20, mlag-id 2, MAC 00:00:5e:00:01:14 |
| 31.818 | switch2:eth1 ingress #116 | VLAN 20, mlag-id 2, MAC 00:00:5e:00:01:14 |
| 31.921 | virtual-address | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.417 s, reply absent at source; lost requests seen at host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3; lost replies seen at host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3 |
| 32.014 | switch1 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 32.018 s) |
| 32.015 | switch2 00:00:5e:00:01:14 | bond-vrrp-backup (read ended at 32.019 s) |
| 32.217 | switch1:eth2 ingress #35 | VRRP · src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 |
| 32.217 | switch2:eth1 ingress #118 | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 |
| 32.218 | switch1:eth1 ingress #88 | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 |
| 32.514 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 32.519 s) |
| 32.515 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 32.519 s) |
| 33.218 | switch1:eth1 ingress #89 | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 |
| 33.218 | switch2:eth1 ingress #120 | VLAN 20, mlag-id 1, MAC 00:00:5e:00:01:14 |
| 34.225 | state | Restore the backup's cable to switch1 pass |
| 34.225 | step | After the cable returns |
| 50.361 | switch2:eth2 ingress #5 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 75.449 | switch2:eth2 ingress #8 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 100.537 | switch2:eth2 ingress #11 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 125.625 | switch2:eth2 ingress #14 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 150.713 | switch2:eth2 ingress #17 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 154.225 | step | Final observation |
| 175.801 | switch2:eth2 ingress #18 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 184.226 | state | bridge host-entry sampling stopped |
| 184.226 | state | MLAG-state sampling stopped |
| 184.226 | state | host-bond sampling stopped |
| 184.226 | state | VRRP sampling stopped |
| 184.227 | steps | last step ended |
| 185.112 | state | check after the steps: pass |
| 185.112 | state | All four CHRs run the selected RouterOS build. pass |
| 185.112 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 185.112 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 185.112 | state | Both peers use the selected fallback setting. pass |
| 185.112 | state | The two router bonds can collect and distribute on both members. pass |
| 185.112 | state | Both bond members of all three hosts can collect and distribute. pass |
| 185.112 | state | The primary owns the VRRP address and the backup is ready. pass |
| 185.112 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 185.112 | streams | measurement ended; captures wait for final replies |
| 185.638 | stopped | captures and streams stopped |
| 185.674 | switch1 log | script,info networka backup-member-loss end |
| 185.705 | switch2 log | script,info networka backup-member-loss end |
| 185.735 | vrrp-backup log | script,info networka backup-member-loss end |
| 185.774 | vrrp-primary log | script,info networka backup-member-loss end |
| 185.781 | switch log | marker 'networka backup-member-loss end' written on switch1, switch2, vrrp-backup, vrrp-primary |
