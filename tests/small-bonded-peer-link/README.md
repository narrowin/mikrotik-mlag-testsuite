# Small lab with a bonded peer link

This lab shows whether MLAG keeps traffic running when the peer link loses one of its two bond members and the MLAG primary then reboots. The two MLAG peers use an ordinary two-member LACP bond as their peer link, with `lacp-strict=yes`, fast LACP, and `min-links=1` on that bond. The two hosts keep their usual LACP bonds. The MAC-move host starts on switch2. The lab uses RouterOS 7.26beta7 with spanning tree off.

## Run the test

Use the procedure in [Run a lab](../../docs/tests/README.md#run-a-lab) with these values.

```sh
LAB=tests/small-bonded-peer-link
NAME=small-bonded-peer-link
CONFIG=tests/small-bonded-peer-link/lab/devices.yml
TEST=peer-bond-member-loss-and-primary-reboot
```

The [test](tests/peer-bond-member-loss-and-primary-reboot.yaml) withdraws containerlab `eth5` (RouterOS `ether6`), reboots the MLAG primary with that member still down, then restores the member. It checks carrier on both peers, ICCP and LACP eligibility on the surviving member, MLAG roles after reboot, and the switch logs for peer link or heartbeat warnings during withdrawal and restoration. The traffic limits are 1 s for either cable transition and 5 s for reboot, with no lost ping in the baseline and final observation.

To qualify path coverage on a fresh deployment, capture VLAN 110 between host1 and the MAC-move host on both `eth1` and `eth5` at switch2. Check that the probes use `eth5` before the cut and `eth1` during the member loss and before reboot. Networka measures end-to-end delivery for both streams. The peer bond captures show separately whether the requests, the replies or both crossed the peer link.

## Live result

On 6 December 2026, the test passed once on RouterOS 7.26beta7 and Networka `25f9a188`. Withdrawing `eth5` and restoring it lost no pings. The peer bond continued forwarding on `eth1` before the reboot. The longest measured reboot outage was 2.855–3.068 s in the host1-to-host2 stream. The post-reboot and final state checks passed and replay reproduced the report and result byte for byte. [Generated report](runs/live-20261206-networka-main/peer-bond-member-loss-and-primary-reboot/report.md) · [Wire-path evidence](runs/live-20261206-networka-main/peer-bond-member-loss-and-primary-reboot/path-proof.txt)

On 9 December 2026 the test passed again on the campaign version, RouterOS 7.26beta7, with Networka `79619cb` on a GitHub-hosted runner, [lab calibration run 48241245962](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48241245962). The run used the shared startup config after it gained the peer bond values of the production lab, without setting them, so the peer bond kept its default settings; the lab state does not read `lacp-rate`, `lacp-strict` or `min-links` back. The longest measured reboot outage was 2.73699 to 2.94401 s in the host1-to-host2 stream, against 2.855–3.068 s on 6 December. Withdrawing `eth5` lost 1 ping in the MAC-move host-to-host1 stream, 0 to 0.207997 s, within the 1 s limit, and restoring it lost none. Replay gave the saved verdict. [Generated report](runs/calibration-20261209-7.26beta7/peer-bond-member-loss-and-primary-reboot/report.md)

An earlier trial started the MAC-move host on switch1. The baseline probes bypassed the peer link, and the MAC-move host-to-host1 stream lost traffic for 24.929–25.139 s during the primary reboot. Keep that attachment as a separate comparison when isolating recovery of the MAC-move host. Full evidence for both trials is under `test-results/networka-main-20261206/`.
