# Medium RSTP root placement

On 6 December 2026, the Medium lab ran RouterOS 7.26beta7 CHR and Networka `25f9a188`. Within each comparison the wiring and the access uplink bond settings stayed fixed at `lacp-strict=yes min-links=1`. Bridge priorities selected the spanning-tree root.

| Access uplink | Spanning-tree root | Primary reboot |
| --- | --- | --- |
| Default rapid negotiation | MLAG pair | [FAIL](rstp-root-pair/primary-reboot/report.md). One stream lost traffic for 18.65–18.86 s against a 5 s limit. Probe cadence was invalid in the other direction. |
| Default rapid negotiation | Access switch | [ERROR](rstp-root-access/primary-reboot/report.md). The access uplink did not forward at baseline, so no reboot ran. |
| Timer-based forwarding | MLAG pair | [FAIL](rstp-timer-pair/primary-reboot/report.md). Worst outage 14.51–14.72 s. |
| Timer-based forwarding | Access switch | [FAIL](rstp-timer-access/primary-reboot/report.md). Worst outage 8.98–9.19 s. |

Both timer controls set `point-to-point=no` on the access switch uplink and used fixed neighbor entries to maintain the probe cadence during the fault.
In the default pair-root run, the access switch advertised itself as root about 5.5 s after reboot dispatch. The first BPDU from the surviving MLAG peer reached the access uplink at about 16.8 s. In the timer-based access-root run, the access switch kept advertising its root ID during the outage.
All reports reproduced on replay. The full captures and time-aligned packet tables stay in the local campaign directory `test-results/rstp-root-placement-20261206/`.
