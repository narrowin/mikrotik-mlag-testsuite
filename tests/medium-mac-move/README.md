# One host moving between two MLAG bonds

Use [access-move](tests/access-move.yaml) to check whether a single host can change access switches and return without a sync storm or lost pings. Only one host owns the MAC and IP address. The [Small lab](../small-mac-move/README.md) moves that host between ordinary bridge ports. Here each access switch has its own MLAG bond to the same pair.

The [MAC-move host](lab/host-setup.sh) uses an active-backup bond with one cable to each access switch. The [topology](lab/topology.clab.yml) keeps both access uplinks up when the host selects a different cable. Four ping streams run to and from the moving host and two run directly between host1 and host2.

The test checks the gratuitous ARP and forwarding after each move. Both MLAG peers must show the host on the access1 bond, then access2, then access1 again. During each stable window every request and reply involving the moving host must cross its selected cable. Source MAC counts on the standby cable include multicast forwarded toward the host. The [lab](lab/lab.yaml) checks both members of each access uplink and measures sync frames at both ends of the peer link. Read one end to avoid counting the exchange twice.

## Run on GitHub

In [Lab calibration](../../docs/tests/README.md#lab-calibration) select lab `medium-mac-move`, test `access-move` and `mlag-lacp-fallback=yes` to match the [handoff results](../../docs/tests/2026-12-30-mlag-handoffs.md). Each dispatch uses a fresh deployment.
