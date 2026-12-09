# Reply to EdPa in "ROS MLAG: use cases, known issues and fixes"

Posted as [post #83](https://forum.mikrotik.com/t/274744/83) on 9 December 2026, reply to [post #67](https://forum.mikrotik.com/t/274744/67) in [topic 274744](https://forum.mikrotik.com/t/274744). It gives only what the thread did not have by post #79: two pairs with `mlag-lacp-fallback=no`, 7.26beta8 against 7.26rc1 with RSTP and an access switch, and a CHR primary reboot whose ports drop in the order of hardware. The update at the end of #83, added later the same day, is in [forum-rstp-rejoin-2026-12-09.md](forum-rstp-rejoin-2026-12-09.md).

Sources: the Lab calibration runs of 8 December 2026 listed in the [Two-pair](../tests/two-pair/README.md#routeros-726beta8-and-726rc1-reboots) and [Medium RSTP](../tests/medium-rstp/README.md#routeros-726beta8-and-726rc1-reboots) READMEs, and the runs of 9 December 2026 in the [Medium](../tests/medium/README.md#routeros-726rc1-reboot-with-the-ports-dropped-as-on-hardware) README. Traffic lost per reboot is the lost pings of each reboot's `report.md` at one ping every 100 ms, rounded to whole seconds; for the ports-down reboots it is each stream's longest outage in `report.md`, rounded to 0.1 s.

---

@EdPa three more CHR lab results for your questions in #67.

**Problem.** On 7.26rc1 a primary reboot costs far more than on 7.26beta8, and `mlag-lacp-fallback=no` is the suggested fix. So far that was only tested with one pair and STP off.

**What we tested and why.** Two setups nobody has posted yet: two MLAG pairs joined together with `mlag-lacp-fallback=no`, and one pair with an access switch running RSTP on both versions (your question 5). And a primary reboot whose ports drop in the order of hardware, to compare with sirbryan's #76. We rebooted a switch with `/system reboot` on 7.26beta8 and 7.26rc1 while pings ran through it every 100 ms, and counted the traffic lost per reboot. All bonds use `lacp-rate=1sec`.

**Results.**

Two pairs, traffic lost per primary reboot (6 reboots per cell):

| | 7.26beta8 | 7.26rc1 |
| --- | --- | --- |
| `mlag-lacp-fallback=yes` | 7–9 s | 13–17 s |
| `mlag-lacp-fallback=no` | 8 s, once 17 s | 13–18 s |

With two pairs, `no` does not fix the rc1 primary reboot. It loses 13–18 s with either setting, against 7–9 s on beta8.

Access switch with RSTP, pair as root, default `yes`, traffic lost per reboot (3 reboots per cell):

| | 7.26beta8 | 7.26rc1 |
| --- | --- | --- |
| Primary reboot | 10–13 s | 8–15 s |
| Secondary reboot | 2–3 s | 6 s, 6 s and more than 27 s |

With RSTP, rc1 makes the secondary reboot worse. In one run traffic stopped again when the secondary rejoined and was still down when the test ended.

**Ports dropped as on hardware (7.26rc1 only).** A CHR keeps its ports up through `/system reboot`. In #71 the lab dropped them as soon as the CHR stopped answering, which is earlier than hardware. Our test now keeps them up while RouterOS shuts down, drops them when the CHR resets and brings each back when RouterOS starts that port. Setup: one pair, an access switch and a host, both with LACP bonds to both peers, STP off, one stream through the secondary only and three through the primary. 5 reboots per setting, longest outage per reboot:

| | CHR `yes` | CHR `no` | CRS318 in #76, `yes` | CRS318 in #76, `no` |
| --- | --- | --- | --- | --- |
| Stream through the secondary | 0.2–0.7 s, every reboot | 0 s | 1.2–1.8 s | 0 s |
| Streams through the primary | 0.3–0.7 s | 0–0.4 s | 0.9–1.6 s | 0.9–1.5 s |

With the ports dropped, the CHR shows the same pattern as sirbryan's hardware: with `yes` the stream through the secondary loses traffic on every reboot, and with `no` it loses none. The outages are shorter because the CHR resets about 0.3 s after the command, while the CRS318 kept its ports up about 15 s.

**Proof.** Every run with its report: [two pairs](https://github.com/narrowin/mikrotik-mlag-testsuite/blob/main/tests/two-pair/README.md#routeros-726beta8-and-726rc1-reboots) · [access switch with RSTP](https://github.com/narrowin/mikrotik-mlag-testsuite/blob/main/tests/medium-rstp/README.md#routeros-726beta8-and-726rc1-reboots) · [ports dropped as on hardware](https://github.com/narrowin/mikrotik-mlag-testsuite/blob/main/tests/medium/README.md#routeros-726rc1-reboot-with-the-ports-dropped-as-on-hardware). CHR lab only, not hardware.
