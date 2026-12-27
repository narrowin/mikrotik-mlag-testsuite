# Findings

These pages record what the tests showed about MikroTik MLAG on CHR.
Each number on them comes from a generated report or index, named with its lab, test and run.
They cover RouterOS in the software bridge of CHR, not CRS switch hardware, as [ADR 0007](../adr/0007-the-labs-run-routeros-chr-in-containerlab-and-do-not-test-switch-hardware.md) says.

| Page | What it shows |
| --- | --- |
| [One MAC on two MLAG bonds](one-mac-on-two-mlag-bonds.md) | Two hosts that send from one MAC through different MLAG bonds start a storm of MLAG sync frames on the peer link, and about 1 s of it started one in 7 of 9 runs on 7.25.3 and in 1 of 3 on 7.26rc4. |
| [An MLAG bond without an LACP partner keeps forwarding](mlag-bond-without-lacp-partner-keeps-forwarding.md) | Frames loop back to their sender after a return, and two MLAG pairs keep sending into a rebooting MLAG primary. Written for reports to MikroTik. |
| [A silent bond member](silent-bond-member.md) | With 100 % packet loss on one cable, or a bond member taken down on the host side, the MLAG peer keeps sending to that bond member. |
| [Full rerun on RouterOS 7.26rc4](../../tests/releases/7.26rc4-rerun-20261226/README.md) | Every test on 26 December 2026 against the release run of 25 December and against 7.25.3, once more with traffic on every bond member, and nine findings. |
| [Spanning tree with MLAG](spanning-tree-with-mlag.md) | Only spanning tree off passed every Medium run; with RSTP or MSTP and the MLAG pair as root, the MLAG primary reboot went over 5 s. |
| [Reboot and power loss timing](reboot-and-power-loss-timing.md) | A CHR reboot is about as short as the MLAG heartbeat timeout, and it costs more traffic than a power loss. |
| [Two-site design](two-site-design.md) | Two straight DCI links leave no path when opposite cores fail, and MikroTik documents no design for two joined MLAG pairs. |

Older runs:

- [Medium RSTP root placement](../../tests/medium/runs/live-20261206-rstp-root-placement/README.md): The beta7 primary reboot with the root on the MLAG pair and on the access switch.
- [Two-pair 7.24.7 LTS comparison](../../tests/two-pair/runs/live-20261206-lts/README.md): Reboot and power loss with `min-links=0` and `1`, with spanning tree off and RSTP.

The current results of every lab are in the [README results table](../../README.md#results).
The old suite's frozen results are in [results/](../../results/README.md).
