# Update on sirbryan's test 3 in "ROS MLAG: use cases, known issues and fixes"

Posted on 9 December 2026 as an update at the end of our [post #83](https://forum.mikrotik.com/t/274744/83) in [topic 274744](https://forum.mikrotik.com/t/274744), not as a separate reply. It answers [post #78](https://forum.mikrotik.com/t/274744/78); the thread had nothing on this after post #83. In #78 sirbryan found that CHR lost most at the reboot and hardware at the rejoin; this reply shows that the difference came from the CHR keeping its ports up.

Sources: the three Lab calibration runs of 9 December 2026 in the [Medium RSTP](../tests/medium-rstp/README.md#routeros-726rc1-primary-reboot-with-the-ports-dropped-as-on-hardware) README, each with its `report.md` and switch logs. Loss is each stream's longest outage in `report.md`, rounded to 0.1 s.

---

**Update: @sirbryan's test 3 (#78) reproduces on CHR.**

Your CRS318 pair handled the primary reboot but lost 8–10 s when the primary rejoined. Our CHR runs had lost most at the reboot instead, because a CHR keeps its ports up through `/system reboot`. Our test now drops them as hardware does: up while RouterOS shuts down, down when the CHR resets, and each back when RouterOS starts that port.

Setup as in #78: CHR pair as RSTP root (0x1000), access switch (0x8000) with an LACP uplink, `edge=no`, to both peers, `mlag-lacp-fallback=no`, 7.26rc1. Pings every 100 ms from a host behind the access switch to a host bonded to both peers. 3 primary reboots.

| | CHR | CRS318 (#78) |
| --- | --- | --- |
| Loss at the reboot | at most 0.4 s | 0.5–1.4 s |
| Loss when the primary rejoins | 4.4–7.4 s, every stream | 8.0–9.6 s |
| Access switch makes itself root | 1.0–1.6 s | about 1 s |

The STP log lines come in your order: `TCHANGE start` and `fdb flush`, `InferiorDesignated`, `InferiorRootAlternate`, a second `TCHANGE start` and `fdb flush`. The access switch's uplink stops forwarding when the peer link comes back, and forwards again once it takes the pair's root back. The outage is shorter and comes sooner than on hardware because a CHR boots faster. So this can now be reproduced without hardware.

@EdPa why does the access switch treat the pair's BPDUs as inferior when the primary rejoins?

Proof: [primary reboot, RSTP, ports dropped as on hardware](https://github.com/narrowin/mikrotik-mlag-testsuite/blob/main/tests/medium-rstp/README.md#routeros-726rc1-primary-reboot-with-the-ports-dropped-as-on-hardware). CHR lab only, not hardware.
