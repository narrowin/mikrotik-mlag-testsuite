# Release runs

Every RouterOS release that a [release run](../../docs/tests/README.md#release-runs) tested, newest first.
Each release runs once every lab of [results.template.yaml](results.template.yaml) that it supports ([needs.yaml](needs.yaml)); its README has the results table and links each report.
The publish job of the release run writes this file from [tests/releases.yaml](../releases.yaml) and the `result.json` of every test.

| Release | Channel | Date | Labs passed fully | Tests passed | Failed | Not verified | Issue |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [7.26rc4](7.26rc4/README.md) | testing | 2026-12-25 | 2 of 17 | 79 | 35 | 0 | [issue](https://github.com/narrowin/mikrotik-mlag-testsuite/issues?q=is%3Aissue+in%3Atitle+%22RouterOS+7.26rc4+release+run%22) |
| [7.25.3](7.25.3/README.md) | stable | 2026-12-09 | 1 of 7 | 32 | 14 | 0 | [issue](https://github.com/narrowin/mikrotik-mlag-testsuite/issues?q=is%3Aissue+in%3Atitle+%22RouterOS+7.25.3+release+run%22) |
| [7.24.8](7.24.8/README.md) | long-term | 2026-12-09 | 0 of 6 | 8 | 24 | 3 | [issue](https://github.com/narrowin/mikrotik-mlag-testsuite/issues?q=is%3Aissue+in%3Atitle+%22RouterOS+7.24.8+release+run%22) |
| [7.26rc2](7.26rc2/README.md) | testing | 2026-12-09 | 0 of 16 | 58 | 49 | 0 | [issue](https://github.com/narrowin/mikrotik-mlag-testsuite/issues?q=is%3Aissue+in%3Atitle+%22RouterOS+7.26rc2+release+run%22) |
| [7.26rc1](7.26rc1/README.md) | testing | 2026-12-07 | 1 of 15 | 58 | 43 | 1 | [issue](https://github.com/narrowin/mikrotik-mlag-testsuite/issues?q=is%3Aissue+in%3Atitle+%22RouterOS+7.26rc1+release+run%22) |
