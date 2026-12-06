# Medium lab on RouterOS 7.26beta8

With RSTP and the access switch as root, both reboots with `mlag-lacp-fallback=no` passed and stayed within 2.81 s. The previous 7.26beta7 access-root timer run reached 9.19 s. Its [report](../live-20261206-rstp-root-placement/rstp-timer-access/primary-reboot/report.md) used the same root placement, fast LACP, `lacp-strict=yes`, `min-links=1` and `point-to-point=no`. RouterOS builds, Networka revisions and fallback settings differed.

In the beta8 lab, primary power cut, power return and access uplink member loss each stayed below 1 s with RSTP enabled. Restoring an uplink member still interrupted traffic for about 17–18 s. The pair-root reboot and the forced-edge test did not show comparable improvements.

## Root placement

The Medium lab ran the official arm64 CHR image for 7.26beta8 on Containerlab `b58232c`, with Networka `25c51c767902`. The CHR manifest digest was `sha256:b1ce3eb408b2b42023a7380076c3fd97bdb3a502a1f52166dbdcb4bf5781db5c`. The wiring, host addresses and fast LACP settings stayed fixed. Every RouterOS LACP bond used `lacp-strict=yes` and `min-links=1`. Inter-switch bridge ports were non-edge in the root sweep. MSTP used one region with VLAN 110 on the common instance. The timer controls set `point-to-point=no` on the access switch's uplink bond.

The numbers are the longest Networka outage bounds across both traffic streams. The reboot limit was 5 s.

| Mode | Access uplink | MLAG pair as root | Access switch as root |
| --- | --- | --- | --- |
| RSTP | Default rapid negotiation | [21.60–21.81 s, FAIL](rstp-pair/primary-reboot/report.md) | [Baseline blocked, ERROR](rstp-access/primary-reboot/report.md) |
| RSTP | `point-to-point=no` | [19.67–19.87 s, FAIL](rstp-timer-pair/primary-reboot/report.md) | [2.92–3.12 s, PASS](rstp-timer-access/primary-reboot/report.md) |
| MSTP | Default rapid negotiation | [12.91–13.11 s, FAIL](mstp-pair/primary-reboot/report.md) | [Baseline blocked, ERROR](mstp-access/primary-reboot/report.md) |
| MSTP | `point-to-point=no` | [15.00–15.20 s, FAIL](mstp-timer-pair/primary-reboot/report.md) | [21.52–21.73 s, FAIL](mstp-timer-access/primary-reboot/report.md) |

The default access-root uplink stayed non-forwarding in both STP modes through the 120 s starting-state deadline, even though LACP marked both members eligible. Neither profile dispatched a reboot. The pair-root captures showed the access switch advertising itself as root before the surviving peer's BPDUs resumed. Before each measured reboot, the captures matched both traffic streams across the primary's access bond member and showed the complementary packets on the secondary.

## Access-root faults

These tests kept RSTP with the access switch as root and `edge=no point-to-point=no` on its uplink. Timings are the worst upper bounds across the two streams.

| Fault | `mlag-lacp-fallback=yes` | `mlag-lacp-fallback=no` |
| --- | --- | --- |
| Primary reboot | [3.12 s initial, 1.04 s after return](rstp-timer-access/primary-reboot/report.md). [Repeat with 2.80 s initial and 21.88 s after return](fallback-yes-reboot-repeat/primary-reboot/report.md). | [Run 1 with 2.81 s initial and 1.57 s after return](fallback-no-reboot-1/primary-reboot/report.md). [Run 2 with 2.40 s initial and 1.14 s after return](fallback-no-reboot-2/primary-reboot/report.md). |
| Primary power cut / return | [0.31 s / 0.83 s](fallback-yes-power/primary-power-loss/report.md) | [0.52 s / 0.93 s](fallback-no-power/primary-power-loss/report.md) |
| Access uplink member down / back | [0.21 s / 17.43 s](fallback-yes-member/access-uplink-member-loss/report.md) | [0.21 s / 17.83 s](fallback-no-member/access-uplink-member-loss/report.md) |

- **Reboot.** In the slow fallback-enabled repeat, the secondary advertised a different LACP system ID, the access uplink went down and came back, and access-switch BPDUs returned to forwarding roughly 21 s after the surviving member regained LACP synchronization. In the two fallback-disabled reboots the access uplink kept its shared ID and stayed up and forwarding. The “after return” figures start when the primary first sent LACP on the access member. The 1.14 s interruption in run 2 occurred later in the observation window and had no associated access-side LACP or BPDU state change.
- **Power cut and return.** With fallback enabled, the secondary advertised its own LACP ID after the cut and reverted to the shared ID as the primary returned. With fallback disabled, the shared ID stayed steady on the access uplink. The access switch advertised forwarding throughout both power tests. A brief bounce on the secondary's host-facing bond coincided with the longest interruption in the fallback-disabled power return.
- **Member restoration.** The returning primary's LACP member was synchronized, collecting and distributing about 2.8 s after cable return with either setting. Its RSTP port started forwarding around 20.0 s with fallback enabled and 20.5 s with it disabled. During the outage, replies to host1 and requests from host2 reached the primary's host-facing member and were absent on its access-facing cable. The first fallback-enabled [short observation](fallback-yes-member-short/access-uplink-member-loss/report.md) ended while this outage was still open. The matrix uses the repeat with a 50 s observation of member return. The fallback-disabled run also logged late replies in its final recovery step, with no access-uplink state change captured in that window.

## Forced edge on the access uplink

Setting `edge=yes` on the access switch's uplink suppressed its BPDUs on both members. The access switch still reported itself as root, and both MLAG peers reported the pair's separate root ID. Both members were synchronized, collecting and distributing in LACP. The peers' access-facing bridge ports stayed non-forwarding and neither traffic direction received a ping reply. Both fresh profiles reached the 120 s deadline before dispatching their [reboot](edge-yes-reboot/primary-reboot/report.md) or [member loss](edge-yes-member/access-uplink-member-loss/report.md) fault. With this configuration, the outage is unmeasured.

## Archive

The archive preserves the original Networka reports and verdicts, along with the test and lab state YAML recorded for each run. All 18 report and result pairs matched their saved replay hashes. The invalid-cadence MSTP attempt was superseded by its isolated repeat. Packet captures and device replies are local. These results cover CHR and do not establish switch-chip behaviour on CRS hardware.
