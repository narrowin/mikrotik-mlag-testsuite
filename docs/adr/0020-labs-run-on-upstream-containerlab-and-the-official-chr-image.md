# Labs run on upstream containerlab and the official CHR image

The MLAG topologies take the official `mikrotik/chr` image that [`tests/shared/chr-image`](../../tests/shared/chr-image) pins by digest. It was 7.26beta7 when this was decided and is 7.26rc4 since 26 December 2026 ([ADR 0021](0021-the-labs-run-one-campaign-build-and-every-tracked-release-gets-its-own-run.md)).
The standalone [VRRP lab](../../tests/vrrp/README.md) pins the official `mikrotik/chr:7.24.7` image by digest.

The labs now use [containerlab 0.84.0](https://github.com/srl-labs/containerlab/releases/tag/v0.84.0). It includes the native `mikrotik_chr` LACP support for which we built upstream commit `b58232c09`. The switch startup configs use the release's `clab-mgmt` VRF for remote logging.

`tests/shared/start.sh` builds the host image, creates the collector folder and runs `containerlab deploy`; it no longer waits for host bonds.
Each lab file sets `start_deadline_s: 120`, and `nw test run` waits for the lab state checks instead.

## Why

On 6 December 2026 the operator chose one source for each job: the lab repository describes labs, Networka runs, waits and judges, and containerlab deploys and wires them.
The published client and startup-hook image of [ADR 0019](0019-use-the-qualified-public-tc-stack-and-a-reproducible-engine-artifact.md) were a second containerlab and a second CHR launcher.
Upstream `main` now has the native kind of [srl-labs/containerlab#3636](https://github.com/srl-labs/containerlab/pull/3636): 10 Gbit/s full-duplex data ports, LACP and LLDP forwarding, and data bridges with MAC learning off, so the learning fault of [ADR 0008](0008-labs-need-containerlab-with-native-chr-support-and-the-qemu-wrapper-is-retired.md) does not return.
A [controlled comparison](../../notes/bridge-tc-comparison.md) found the same packet-loss result with bridges and with tc.
The official image carries the same RouterOS 7.26beta7 disk as the hook image, so the campaign version of [ADR 0005](0005-every-live-test-runs-on-one-pinned-routeros-development-build.md) is unchanged.
The bond wait in `start.sh` repeated in shell what the lab files already check, and Networka power loss already uses the installed `containerlab stop` and `start`.

## Considered options

- **Keep the published client and hook image.** Rejected: two containerlab builds wire the data ports differently, and Networka had to support both.
- **Wait for a containerlab release.** Rejected: no release has the kind yet, and the published client already required a build outside the releases.

## Consequences

The [root README](../../README.md#containerlab-version) gives the installation and migration steps. The dev container uses the upstream image for the same release. GitHub Actions verifies the release archive's SHA-256 before any lab uses it.

A lab deployed by `start.sh` may still be forming bonds and MLAG; a test that runs without a start deadline can start too early.
Historical runs keep the image and client they record; they are not results of this stack.
