# Two-pair MLAG lab with lacp-strict

This is the [two-pair lab](../two-pair/README.md) with `lacp-strict=yes min-links=0` on the inter-pair bond of all four switches, set in the startup config.
With `lacp-strict=yes` a bond member without an LACP partner stops carrying traffic even while its link keeps carrier.
The lab has its own name, `two-pair-strict`, and management subnet, so it can run next to the two-pair lab.

The folder holds only what differs: [topology.clab.yml](lab/topology.clab.yml), which sets `LACP_STRICT` for the shared startup config, and [lab.yaml](lab/lab.yaml), which checks `lacp-strict=yes`, `min-links=0` and the [campaign version](../shared/chr-image) before and after every test.
Each test in `tests/` is a symbolic link to the two-pair test of the same name, and Networka resolves its `lab: ../lab/lab.yaml` from the link's folder, so it runs with this lab's `lab.yaml`.
The startup config, host setup and inventory are the two-pair lab's files in [tests/two-pair/lab](../two-pair/lab).

The [secondary reboot with cables down](tests/reboot-a-secondary-cables-down.yaml) keeps the host bonds at their defaults. Compare it with the [same reboot with min-links=1](../two-pair-strict-min-links-1/README.md) to isolate the minimum on the inter-pair bond.

Compare [a paused primary](tests/freeze-a-primary.yaml) with [one silent inter-pair bond member](tests/inter-pair-member-two-way-loss.yaml) in both this lab and [Two-pair](../two-pair/README.md#tests-and-their-limits). The pause stops the entire guest for 20 seconds. The member test drops frames on just one cable for 25 seconds. Both keep carrier up. Compare the outage with the duration of each fault and check the independent path separately.

## GitHub measurements on 29 December 2026

The [comparison](../../docs/tests/2026-12-29-mlag-vrrp-freeze.md#two-pair) used RouterOS 7.26rc4 and [Networka 1832e2ce](https://github.com/narrowin/networka/commit/1832e2ceacf651051434c65613dd28d752c0ea56). The affected streams allow up to 5 s for the pause and 4 s for a silent member, with the same limits on return. The independent stream allows zero loss. Each verdict links to the report from a fresh deployment.

We excluded [the pause in run 52522740451](runs/gh-52522740451-726rc4/freeze-a-primary/report.md) from this table. It failed the traffic limit and lacked complete TAP counter evidence. The table includes its fresh repeat.

| Test | Runs | Verdicts and reports |
| --- | --- | --- |
| [freeze-a-primary](tests/freeze-a-primary.yaml) | 3 | [FAIL 52521727231](runs/gh-52521727231-726rc4/freeze-a-primary/report.md) · [FAIL 52522718408](runs/gh-52522718408-726rc4/freeze-a-primary/report.md) · [FAIL 52524397642](runs/gh-52524397642-726rc4/freeze-a-primary/report.md) |
| [inter-pair-member-two-way-loss](tests/inter-pair-member-two-way-loss.yaml) | 3 | [FAIL 52521736822](runs/gh-52521736822-726rc4/inter-pair-member-two-way-loss/report.md) · [FAIL 52522718408](runs/gh-52522718408-726rc4/inter-pair-member-two-way-loss/report.md) · [FAIL 52522740451](runs/gh-52522740451-726rc4/inter-pair-member-two-way-loss/report.md) |

## Live runs

Run on 28 November 2026 with RouterOS 7.26beta7 in our CHR image `ghcr.io/narrowin/vrnetlab_mikrotik_routeros@sha256:dbd8a548b23d2009372ff20dcd8f345cc3eaf31b39422b0e659c1f72e2656f10` and Networka 0.5.2+chr.5. Each listed test ran once. Every replay produced byte-identical `result.json` and `report.md`. The links open the generated reports, and [image-proof.json](runs/live-20261128-image-dbd8a548/image-proof.json) records the image of every node; full evidence stays in `test-results/live-20261128-image-dbd8a548/two-pair-strict/`.

- [PASS — baseline](runs/live-20261128-image-dbd8a548/baseline/report.md)
- [PASS — inter-pair-member-flap](runs/live-20261128-image-dbd8a548/inter-pair-member-flap/report.md)
- [FAIL — reboot-a-primary](runs/live-20261128-image-dbd8a548/reboot-a-primary/report.md)
- [PASS — reboot-a-secondary](runs/live-20261128-image-dbd8a548/reboot-a-secondary/report.md)
- [FAIL — reboot-b-primary](runs/live-20261128-image-dbd8a548/reboot-b-primary/report.md)
- [PASS — reboot-b-secondary](runs/live-20261128-image-dbd8a548/reboot-b-secondary/report.md)

inter-pair-member-flap passed. On 27 November 2026 with the official `mikrotik/chr` image and Networka 0.5.2 it failed.

## Commands

Start, run, replay and remove the lab as in [Run a lab](../../docs/tests/README.md#run-a-lab), with these values.

```sh
LAB=tests/two-pair-strict NAME=two-pair-strict CONFIG=tests/two-pair/lab/devices.yml
```

The limits are the two-pair ones. The `two-pair-stp-off-strict-*` cases of the old catalogue give the same limits and holds.

## Comparison with the old suite

Old values are quoted from the results index at commit `3af4cd8` (`results/index/phases.jsonl`) and `results/2026-11-24-two-pair/README.md`, Medium lab, STP off, cases `two-pair-stp-off-strict-*`. The only old suite is `2026-11-24-two-pair/stp-off-strict`.

| Test | Old verdict and loss | New verdict and loss | Reason for the difference |
| --- | --- | --- | --- |
| baseline | Run 01 pass, no loss | PASS, no loss | Same |
| inter-pair-member-flap | No old result | PASS. Down: host1 to host2 0.10558 to 0.309641 s (2 lost), host2 to host1 0 to 0.202416 s (1 lost). Back: host1 to host2 1.15043 to 1.35714 s (15 lost), host2 to host1 1.14592 to 1.34826 s (15 lost) | Not comparable. On 27 November 2026 with the official `mikrotik/chr` image and Networka 0.5.2 it failed. |
| reboot-a-primary | Run 01 INVALID: Pair A primary down 1.912816 to 2.591661 s, back 16.447632 to 16.650563 s; the management TAP showed one closed guest absence | FAIL, 19.1532 to 19.3626 s | No valid old result. The old invalid run also lost about 16.5 s. |
| reboot-a-secondary | Run 01 did not reach evaluation | PASS, 0 lost | No valid old result |
| reboot-b-primary | No old result | FAIL, 18.6762 to 18.9601 s | Not comparable |
| reboot-b-secondary | No old result | PASS, 0 lost | Not comparable |

In one run each, `lacp-strict=yes` changed no verdict: every test has the verdict it has in the two-pair lab. The primary reboot stops of 18.7 to 19.4 s are about 2 to 3 s longer than the two-pair lab's 16.2 to 16.8 s.

## Compare min-links

Use this lab for `min-links=0` and the [min-links=1 lab](../two-pair-strict-min-links-1/README.md) for the other value. Both labs use the same reboot YAML, `lacp-strict=yes`, CHR image digest, test limits, and host bond settings. Each lab has its own management network.

The [6 December comparison](min-links-comparison.md) records each reboot's outage in both directions and the packet evidence for its path.
The [power loss and RSTP comparison](power-loss-rstp-comparison.md) uses the same path evidence and records power loss and return separately.

Set `TWO_PAIR_HOST1_OCTET` at deployment. Use `11` for faults on switch-a1 and switch-b1, or `10` for switch-a2 and switch-b2. The changed host1 IP selects the other bond member with the existing Linux `layer2+3` hash. Host2 stays at `10.110.0.12`, and the hosts retain their MAC addresses and permanent neighbours. Redeploy the lab to change the path.
The path checks of the tests expect `11`, so a run with `10` fails its path check. Since 26 December 2026 every run with `11` also has a stream through switch-b2 and switch-a2, see [Streams and state](../two-pair/README.md#streams-and-state).

```sh
sudo env TWO_PAIR_HOST1_OCTET=10 tests/shared/start.sh "$LAB"
```

Capture on `eth2` in the container network namespaces at both ends of the selected inter-pair bond member and at one end of the other member. For CHR, container `eth2` is RouterOS `ether3`. First send test pings in both directions through the host bonds. Verify their requests and replies on both selected capture points before running the reboot. Keep the captures during the Networka run and use the ICMP IDs in its `stream_started` events to verify the same path in the three seconds before `reboot_start`. Match request and reply by identifier, sequence, endpoints and payload. Require no duplicates on the other member and no capture drops. A failed path check leaves the reboot unqualified for that path.

Networka judges the outage at the host endpoints and proves the reboot by uptime. The inter-pair captures give independent path evidence. Save them with the run and replay the Networka result as in [Run a lab](../../docs/tests/README.md#run-a-lab).
