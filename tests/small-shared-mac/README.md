# Small MLAG lab with one MAC on two MLAG bonds

This is the [Small lab](../small/README.md) with a second interface on host2 that has host1's MAC, `02:00:00:00:00:01`, so both switches see that MAC on two MLAG bonds at once.
The lab exists to show that the frame-rate check finds an MLAG sync storm: with the shared MAC the two switches exchange thousands of sync frames (EtherType `0x88B5`) over the peer link in 10 s, where the Small lab exchanges about 50.
FAIL is the correct verdict of its one test, [shared-mac](tests/shared-mac.yaml).
The lab has its own name, `small-shared-mac`, and management subnet, `172.30.104.0/24`, so it can run next to the Small lab.

The folder holds only what differs: [topology.clab.yml](lab/topology.clab.yml), which sets `SHARED_MAC: "yes"` for the shared host setup, and [lab.yaml](lab/lab.yaml), which sends pings from both holders of the MAC to host3 and counts the sync frames at the peer port of both switches under `frame_rate`.
The startup config, host setup and inventory are the Small lab's files in [tests/small/lab](../small/lab).
With `SHARED_MAC: "yes"` the host setup leaves out the Small lab's `via-switch1` interface. Both streams use the `eth1` cables to switch1, and the `eth2` cables carry no stream, because the test counts the sync frames of one shared MAC.

## The limit

The frame-rate check allows at most 300 sync frames in any 10 s at a peer port.
On 26 December 2026 the highest window in 220 saved captures of labs without a storm held 128 frames, and the lowest window of a sync storm held 2,224.

## Local runs

Run on 26 December 2026 in the OrbStack VM with RouterOS 7.26rc4, image `mikrotik/chr:7.26rc4@sha256:22a9e62ca5c48de917b4a04aea64877d5c46ad245ecd692c5dc3aebcf34b1436`, and Networka from the local branch `frame-rate-check` (commit `a7dacc1`), three runs on one deployment. Every replay produced byte-identical `result.json` and `report.md`. The evidence stays in `test-results/plsup/runs/`.

| Run | Verdict | Sync frames at switch1 | at switch2 |
| --- | --- | --- | --- |
| 1 | FAIL | 5,628 | 5,629 |
| 2 | FAIL | 2,225 | 2,224 |
| 3 | FAIL | 2,625 | 2,625 |

The storm runs from the moment the lab starts, so pings are already lost in the quiet window and every run stops there, before the step. The captures therefore cover about 5 s, not the 30 s of the step, and the 5 s outage limit of the step is never measured. The frame-rate check judges the frames captured up to the stop and gives the verdict.
Every capture ended with 0 frames dropped by the kernel.

## Commands

Start, run, replay and remove the lab as in [Run a lab](../../docs/tests/README.md#run-a-lab), with these values.

```sh
LAB=tests/small-shared-mac NAME=small-shared-mac CONFIG=tests/small/lab/devices.yml TEST=shared-mac
```

What the storm means and how the other labs watch for it: [One MAC on two MLAG bonds](../../docs/findings/one-mac-on-two-mlag-bonds.md).
