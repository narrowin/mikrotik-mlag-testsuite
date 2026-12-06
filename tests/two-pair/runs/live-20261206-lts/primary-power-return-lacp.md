# Pair A’s LACP IDs after power return

RouterOS 7.24.7 CHR, spanning tree off. Timestamps start at Networka's power-on dispatch.
Each row uses the last LACPDU that peer sent in the inter-pair capture. The IDs are those offered to pair B.

| min-links | Peer | Before the fault | After return | Last LACPDU | Collecting and distributing |
| --- | --- | --- | --- | --- | --- |
| 0 | switch-a1 | `52:54:00:83:02:02` | `0e:10:4b:21:d7:f8` | +182.95 s | yes |
| 0 | switch-a2 | `52:54:00:83:02:02` | `52:54:00:83:02:02` | +183.04 s | yes |
| 1 | switch-a1 | `52:54:00:85:05:02` | `52:ff:9f:84:2e:dd` | +182.70 s | yes |
| 1 | switch-a2 | `52:54:00:85:05:02` | `52:54:00:85:05:02` | +182.99 s | yes |

With either setting, the returning switch-a1 and the surviving switch-a2 advertised different IDs through the recovery deadline.
Networka's last recovery check found host2 had carrier on both members but one member was ineligible.
