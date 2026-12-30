# PASS — baseline

Verify VRRP ownership, virtual address reachability, and independent traffic through both MLAG peers before applying a fault.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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
- host4-to-host5-via-switch1 requests at host4:eth1 · 288 of 288 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 288 of 288 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 288 of 288 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 288 of 288 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 288 of 288 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 288 of 288 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 288 of 288 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 288 of 288 delivered pings.

## Frame counts · Steady traffic

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 4.155803 | 33.161021 | 33.161021 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 4.15581 | 33.161027 | 33.161027 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 172 frames (86 from 52:54:00:58:c6:01, 86 from 52:54:00:6c:9b:01), most in 10 s: 52, from 1.15809 s (quiet window), most in 1 s: 12 · pass.
- switch2:eth1 · 172 frames (86 from 52:54:00:58:c6:01, 86 from 52:54:00:6c:9b:01), most in 10 s: 52, from 1.15808 s (quiet window), most in 1 s: 12 · pass.

## Bridge host entries

**pass**
- switch1 · 59 samples across 1 steps, longest interval 0.500139 s.
- switch2 · 60 samples across 1 steps, longest interval 0.500121 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch2 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 69 samples, 0 unreachable, longest interval 0.50009 s.
- vrrp-backup · 69 samples, 0 unreachable, longest interval 0.500128 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.204 | test | baseline started in lab small-rstp-vrrp |
| -0.537 | state | lab state before the test, try 1: pass |
| -0.514 | switch1 log | script,info networka baseline start |
| -0.489 | switch2 log | script,info networka baseline start |
| -0.458 | vrrp-backup log | script,info networka baseline start |
| -0.430 | vrrp-primary log | script,info networka baseline start |
| -0.427 | switch log | marker 'networka baseline start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.170 | state | check before the steps: pass |
| -0.170 | state | All four CHRs run the selected RouterOS build. pass |
| -0.170 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.170 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.170 | state | Both peers use the selected fallback setting. pass |
| -0.170 | state | The two router bonds can collect and distribute on both members. pass |
| -0.170 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.170 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.170 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.170 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.170 | vrrp-primary VRRP | master (read ended at -0.137 s) |
| -0.169 | vrrp-backup VRRP | backup (read ended at -0.142 s) |
| -0.062 | capture | started at host3:bond0 |
| -0.062 | capture | started at host4:bond0 |
| -0.062 | capture | started at host4:eth1 |
| -0.062 | capture | started at host4:eth2 |
| -0.062 | capture | started at host5:bond0 |
| -0.062 | capture | started at host5:eth1 |
| -0.062 | capture | started at host5:eth2 |
| -0.062 | capture | started at switch1:eth1 |
| -0.062 | capture | started at switch2:eth1 |
| -0.008 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.004 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.982 | quiet window | clean |
| 3.982 | state | watching bridge host entries on switch1, switch2 |
| 3.983 | step | Steady traffic |
| 3.983 | switch2 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 3.988 s) |
| 4.483 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 4.487 s) |
| 33.983 | state | bridge host-entry sampling stopped |
| 33.984 | state | VRRP sampling stopped |
| 33.984 | steps | last step ended |
| 34.853 | state | check after the steps: pass |
| 34.853 | state | All four CHRs run the selected RouterOS build. pass |
| 34.853 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 34.853 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 34.853 | state | Both peers use the selected fallback setting. pass |
| 34.853 | state | The two router bonds can collect and distribute on both members. pass |
| 34.853 | state | Both bond members of all three hosts can collect and distribute. pass |
| 34.853 | state | The primary owns the VRRP address and the backup is ready. pass |
| 34.853 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 34.853 | streams | measurement ended; captures wait for final replies |
| 35.368 | stopped | captures and streams stopped |
| 35.406 | switch1 log | script,info networka baseline end |
| 35.447 | switch2 log | script,info networka baseline end |
| 35.492 | vrrp-backup log | script,info networka baseline end |
| 35.537 | vrrp-primary log | script,info networka baseline end |
| 35.540 | switch log | marker 'networka baseline end' written on switch1, switch2, vrrp-backup, vrrp-primary |
