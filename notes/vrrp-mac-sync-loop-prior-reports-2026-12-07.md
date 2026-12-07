# Prior reports of the VRRP MAC sync loop (SUP-229730)

Checked on 7 December 2026: is the fault in [the bug report](mikrotik-bug-report-vrrp-mac-mlag-sync-loop.md) already reported, by us or by others?

## Answer

No. No public report has the same fault, and we never described it before 7 December 2026. SUP-229730 is not a duplicate. Several reports share parts of it and may share a root cause; the ticket and the forum post cross-reference them.

The fault, for comparison: after a fresh boot an MLAG pair continuously sends MLAG host sync frames (EtherType 0x88B5) for one MAC, the VRRP virtual MAC of an LACP client. One peer drops 5–16% of frames to that MAC while the host table looks normal and stable. Bouncing the bridge port toward the client clears it.

## Closest reports by others

| Post | Version, hardware | What it reports | How it differs |
| --- | --- | --- | --- |
| [sirbryan, 274744 #32](https://forum.mikrotik.com/t/ros-mlag-use-cases-known-issues-and-fixes/274744/32) | Before 7.25.2, CRS317 and CRS310 | "Sync storm": about 1,900 pkt/s from the peer link to the CPU, 60–90% CPU, packet loss, on pairs "fresh after the restart". Gone on 7.25.2. | No MAC, VID, frame type or VRRP named; no way to clear it given. Closest symptom. |
| [henri, 274744 #31](https://forum.mikrotik.com/t/ros-mlag-use-cases-known-issues-and-fixes/274744/31) | 7.25.2, CRS520 | VRRP MAC `00:00:5E:00:01:01` moves "forever" between a client bond and the uplink after a VRRP backup router reboots. | The MAC visibly moves between two ports; ours stays put. Triggered by the router, not a switch boot. No rate, CPU or loss. |
| [henri, 167137 #129](https://forum.mikrotik.com/t/mlag-hopelessly-broken/167137/129) | 7.25.1 | SUP-228515 VRRP MAC moving between bond and uplink, SUP-228131 stale peer entry with "peer failed to sync fdb", SUP-228588 heartbeat timeout. | Case numbers only; no symptom detail, no MikroTik reply. |
| [sidelex, 274744 #49](https://forum.mikrotik.com/t/ros-mlag-use-cases-known-issues-and-fixes/274744/49) | 7.25.1 and 7.25.2, CRS326, CRS520 | bridge2 at 100% CPU, FDB request rate up to about 440/s, "peer failed to sync fdb" after every reconnect, VID 4095 entries, memory growth, a stuck EXTERNAL entry cleared by flapping the peer link. SUP-229605. | Many MACs, no VRRP, only a peer reboot clears the CPU problem. Same warning text as ours. |
| [Ullinator, 274744 #17](https://forum.mikrotik.com/t/ros-mlag-use-cases-known-issues-and-fixes/274744/17) | 7.26beta8, CRS326, VRRP on CHR VMs behind the pair | VRRP address unreachable. Support (SUP-224104): FDB correct, "known MLAG VRRP issue", no ETA. | Total outage, not partial; no sync storm described. Same topology class as ours. |
| [DariuszWr, 274744 #45](https://forum.mikrotik.com/t/ros-mlag-use-cases-known-issues-and-fixes/274744/45) | 7.25.2, CRS326 | After a reboot in one pair, the other pair's CPU saturates; only a peer reboot clears it. | No MAC, no VRRP, no loss; a bond flap did not clear it. |
| 7.25 release thread [#36, #90, #162](https://forum.mikrotik.com/t/7-25-stable-is-released/273987), SUP-226923 | 7.25 | Logs flooded with "peer failed to sync one or more fdb entries". | Network keeps working. |

No MikroTik staff member has answered any of these in the forum. The only staff post in 274744 (sergejs, #6) is a general thank-you.

## Changelogs

[Larsa's per-release list](https://forum.mikrotik.com/t/ros-mlag-changes-per-release/274879) collects every MLAG changelog line from 7.17beta2 to 7.26beta8. VRRP-related lines: 7.22beta3 "improved VRRP MAC address handling", 7.24.1 "fix stability issue when using VRRP on bridge", 7.25 "fix VRRP MAC behavior in MLAG setups". All are in the tested builds. 7.26beta8 has no MLAG, FDB or VRRP entry. The [MLAG manual](https://manual.mikrotik.com/docs/high-availability-solutions/multi-chassis-link-aggregation-group/) has no known-issue entry for sync loops.

## Our own history

- Before 7 December nothing from us describes this fault, in this repo or in our forum posts (threads 274744, 167137, 274679, 273582).
- First write-ups: `tests/large/README.md` section "Site power loss is unreliable" (commit `2de4f5a`) and the bug report (commits `c2d3c22`, `c4aef20`).
- Related earlier notes: [mlag-forum-coverage-2026-12-06.md](mlag-forum-coverage-2026-12-06.md) lines 25, 28, 57, 58 and 71 cover VLAN/PVID sync errors and VRRP placement, but not a sync loop. `results/README.md` says the 24 November Small and Medium runs logged no sync warning.
- Our MikroTik tickets: SUP-217550 (tc and startup hooks in the CHR image), SUP-228968 (surviving peer sends no BPDUs during a primary reboot, 7.26beta7), SUP-228996 (host stuck on the peer port with the access switch as root), SUP-229730 (this fault). SUP-228968 and SUP-229730 are not recorded elsewhere in this repo.

## Text in this repo that is now out of date

`tests/large/README.md`, section "Site power loss is unreliable": still says "without end", "several hundred times a second" and "10 to 15%". The measured values are hundreds to thousands per second and 5–16%, and the fault also occurs on 7.26beta8 (2 of 8 fresh boots).
