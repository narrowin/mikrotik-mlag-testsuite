# Four-hub Networka handoff

## Where we stopped

- The lab definition, sanitized results, and replay checksums are committed
  and pushed as `286a7238` on `codex/vxlan-four-hub-verdict-results`.
  [Published report](https://github.com/narrowin/mikrotik-mlag-testsuite/blob/286a72382ec3ccf218dcce05ea2679fb97662b99/labs/vxlan/pilot/four-hub/dual-customer/REPORT.md)
- The Networka TCP and UDP implementation and verdict fixes are local
  working changes in the sibling `networka` checkout, based on
  `9a237755`. The original feature went through Standards, Spec, and
  Correctness review. The corrected candidate passed the negative controls.
  A fresh review of the corrected diff and the requested ToFaRev GLM 5.6
  review remain open. The requested model and provider access were
  unavailable during the review.
- The documented restore and replay commands passed from a fresh GitHub
  checkout at `d1992306` with a new Python 3.15.2 environment. All checksums
  matched. Networka reproduced all four saved reports and results byte
  for byte. Standby B replayed PASS. Standby D and active A and C replayed
  FAIL. Live four-hub qualification remains open. The private bundle
  contains the candidate wheel, locked dependencies, captures, and worker
  records. Public upload was blocked by automatic approval. [Results](REPORT.md)
- At wrap-up, all seven routers in `vpn-two-customer-four-hub` were running
  and healthy. The remaining retries were cancelled and the routers' CPU
  shares returned to their original value.

## Restore the replay evidence

The Mac that ran the lab holds a private copy under Documents, outside
the Git checkout. From this lab directory in a clean checkout on that
Mac, verify and extract it.

```sh
bundle="$HOME/Documents/Networka Replay Evidence/2026-12-17-acme-northstar-four-hub/four-hub-replay-bundle.tar"
sha256=ccc7832b36fe4011b53b47ceb951c4a82bf94b0d7bc46b5477abf40603247f3c
printf '%s  %s\n' "$sha256" "$bundle" | shasum -a 256 -c - &&
  tar -xf "$bundle"
```

The extraction restores the `evidence/` directory. Continue with the
[replay commands](REPORT.md#replay-from-a-clean-checkout).

## Resume here

- [ ] **Preserve the Networka candidate.** Scope the engine diff to
  `lab_transport.py`, `lab_transport_worker.py`, `labtest.py`, `lab.py`,
  `lab_faults.py`, `lab_schema.py`, `commands/test.py`, and
  `tests/test_lab_transport.py`, plus the transport guide, glossary and
  changelog edits. Include the three untracked transport source and test
  files. Both checkouts contain unrelated changes.
- [ ] **Qualify the lab with CPU capacity reserved.** Run on an isolated or
  otherwise quiet lab machine. The prior shared VM had 46 CHRs on 14
  logical CPUs. Raising priority improved some attempts, and later runs
  still recorded packet loss or invalid sender pacing. Keep the existing
  thresholds. Run standby B, standby D, active A, and active C. Require
  all four to pass live and on replay. Verify original TCP sockets,
  correct customer identity, and preferred paths after recovery. Require
  zero ping and UDP loss on unaffected paths. If a run fails, retain its
  captures, BFD and route state, and CPU scheduling evidence before
  attempting another run.
- [ ] **Review the final engine candidate.** Re-run the existing negative
  controls for missing worker evidence, impossible timestamps, local UDP
  overflow, and confirmed TCP reset. Review the corrected diff and record
  the requested model review when that model and provider access are
  available. The wider spec still calls for configurable per-direction
  UDP limits and one-way loss qualification. Track those as open until
  implemented or explicitly scoped out.
- [ ] **Commit the qualified work.** Once the four live runs and replays
  pass, commit the scoped Networka feature separately from the lab
  qualification update. Record the final engine commit, wheel hash,
  accepted runs and replay verdicts in the lab report. Keep raw evidence
  in the local bundle or an approved private location.
