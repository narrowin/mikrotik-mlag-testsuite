# Small lab with a bonded peer link, production settings

This is the [Small lab with a bonded peer link](../small-bonded-peer-link/README.md) with the peer bond settings of a production CRS326 pair whose peer link has two members: `lacp-rate=30secs`, `lacp-strict=no` and `min-links=0`.
The host bonds, the MAC-move host on switch2 and spanning tree off are unchanged.
The lab has its own name, `small-bonded-peer-link-production`, and management subnet, `172.30.122.0/24`, so it can run next to the other labs.

The folder holds only what differs: [topology.clab.yml](lab/topology.clab.yml), which sets `PEER_BOND_LACP_RATE`, `PEER_BOND_LACP_STRICT` and `PEER_BOND_MIN_LINKS` for the shared startup config, and [lab.yaml](lab/lab.yaml), which checks those three settings and both peer bond members forwarding on both peers before and after every test.
The startup config, host setup and inventory are the files of the [Small lab with a MAC-move host](../small-mac-move/lab); without the three values the startup config keeps the bonded peer link lab's `lacp-rate=1sec lacp-strict=yes min-links=1`.

## Tests

Both tests impair containerlab `switch1:eth5`, RouterOS `ether6`, one of the two peer bond members, with 100% packet loss for 120 s while carrier stays up, as a failing SFP does. The other member, `ether2`, keeps working.

- [peer-member-one-way-loss](tests/peer-member-one-way-loss.yaml) drops only the frames switch1 sends on `ether6`.
- [peer-member-two-way-loss](tests/peer-member-two-way-loss.yaml) drops the frames in both directions.

With a 30 s LACP rate the partner times out after about 90 s, as MikroTik staff wrote in [forum topic 274744, post #67](https://forum.mikrotik.com/t/ros-mlag-use-cases-known-issues-and-fixes/274744/67).
The fault runs in twelve 10 s steps, so the `watch_mlag_state` packet counters of `ether6` per step show when the member stopped carrying traffic, and the MLAG state samples show whether MLAG stayed connected.

| Limit | Value | Reason |
| --- | --- | --- |
| host1 and MAC-move host streams during the fault and its removal | 4 s | Availability need, the same as the Small cable-packet-loss test. A 90 s LACP timeout is expected to exceed it, so FAIL is the known behaviour. |
| host1-to-host2 during the fault | 0 s | Its traffic stays on each peer and never crosses the peer link while MLAG stays connected. |
| Switch log | `peer link down` and `heartbeat timeout` must not appear | MLAG must keep its peer link while one member fails and the other works. |
| End of the fault | `ether6` keeps carrier and is not distributing on either peer; `ether2` forwards; MLAG connected | A failed member must be out of the bond after 120 s. |
| Removal of the fault | 120 s recovery deadline | The lab state needs `ether6` forwarding again: three 30 s LACP intervals plus 30 s for the state reads. |

The host1 streams cross the peer link on `ether6` from switch1, as the [bonded peer link lab's wire-path evidence](../small-bonded-peer-link/runs/live-20261206-networka-main/peer-bond-member-loss-and-primary-reboot/path-proof.txt) showed with the same fixed MAC addresses.

## Run the test

Run both tests on a GitHub-hosted runner as [Lab calibration](../../docs/tests/README.md#lab-calibration) describes, with `lab=small-bonded-peer-link-production`.
In the VM, use the procedure in [Run a lab](../../docs/tests/README.md#run-a-lab) with these values.

```sh
LAB=tests/small-bonded-peer-link-production
NAME=small-bonded-peer-link-production
CONFIG=tests/small-bonded-peer-link-production/lab/devices.yml
TEST=peer-member-one-way-loss
```

## Live result

Not run yet.
