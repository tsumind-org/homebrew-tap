# OpenSSF Best Practices - homebrew-tap

Câu trả lời tự chứng nhận mức _passing_ trên [bestpractices.dev](https://www.bestpractices.dev/), theo `.standards/docs/CERTIFICATION.md`.
Nguồn sự thật là [`openssf-best-practices.json`](openssf-best-practices.json); tệp này là bản cho người đọc.

- Hồ sơ: [17470](https://www.bestpractices.dev/projects/17470)
- Đối chiếu: 04/12/2026, bộ quy ước 13.28.0
- **Trạng thái**: điền thử đạt 100%, **chưa nộp** (chờ chủ dự án ủy quyền cho repo này, ADR-0012 mục 2.5)

| Tiêu chí | Trạng thái | Bằng chứng |
| --- | --- | --- |
| `description_good` | Met | README.md has an English summary: the official Homebrew tap for TsuMIND apps on macOS, with the install command: https://github.com/tsumind-org/homebrew-tap/blob/main/README.md |
| `interact` | Met | README.md explains how to install; CONTRIBUTING.md explains how to contribute; the issue forms explain how to report bugs and request features: https://github.com/tsumind-org/homebrew-tap/blob/main/CONTRIBUTING.md |
| `contribution` | Met | CONTRIBUTING.md, together with the organization guide it links to, describes the pull request process: https://github.com/tsumind-org/homebrew-tap/blob/main/CONTRIBUTING.md |
| `contribution_requirements` | Met | CONTRIBUTING.md lists the requirements: pinned SHA-256, regenerated catalog.json, tests for behaviour changes, zero warnings: https://github.com/tsumind-org/homebrew-tap/blob/main/CONTRIBUTING.md#requirements-for-a-pull-request |
| `floss_license` | Met | Apache-2.0: https://github.com/tsumind-org/homebrew-tap/blob/main/LICENSE |
| `floss_license_osi` | Met | Apache-2.0 is approved by the Open Source Initiative. |
| `license_location` | Met | LICENSE at the repository root: https://github.com/tsumind-org/homebrew-tap/blob/main/LICENSE |
| `documentation_basics` | Met | README.md covers installing, upgrading, removing and the security properties of the casks: https://github.com/tsumind-org/homebrew-tap/blob/main/README.md |
| `documentation_interface` | Met | The external interface is the cask names and catalog.json; README.md documents both: https://github.com/tsumind-org/homebrew-tap/blob/main/README.md |
| `sites_https` | Met | The project site, repository and downloads are on GitHub, served over HTTPS only: https://github.com/tsumind-org/homebrew-tap |
| `discussion` | Met | GitHub Issues and pull requests are public, searchable and URL-addressable: https://github.com/tsumind-org/homebrew-tap/issues |
| `english` | Met | README.md has an English summary, CONTRIBUTING.md and CHANGELOG.md are in English, and reports are accepted in English: https://github.com/tsumind-org/homebrew-tap/blob/main/CONTRIBUTING.md |
| `maintained` | Met | Actively maintained, with pull requests merged in December 2026. New macOS builds are paused; the tap itself still receives fixes: https://github.com/tsumind-org/homebrew-tap/commits/main |
| `repo_public` | Met | Public git repository: https://github.com/tsumind-org/homebrew-tap |
| `repo_track` | Met | git records what changed, who changed it and when: https://github.com/tsumind-org/homebrew-tap/commits/main |
| `repo_interim` | Met | Work in progress is pushed to public branches and reviewed in pull requests before it reaches main: https://github.com/tsumind-org/homebrew-tap/pulls?q=is%3Apr |
| `repo_distributed` | Met | git. |
| `version_unique` | Met | Homebrew follows the main branch, so each state of the tap is identified by its commit SHA; every cask also carries the unique version of the app it installs: https://github.com/tsumind-org/homebrew-tap/tree/main/Casks |
| `version_semver` | Unmet | The tap has no numbered releases; Homebrew follows the main branch. |
| `version_tags` | Unmet | The tap has no numbered releases, so there are no release tags. |
| `release_notes` | Met | CHANGELOG.md has dated, human-readable notes of the changes that affect users: https://github.com/tsumind-org/homebrew-tap/blob/main/CHANGELOG.md |
| `release_notes_vulns` | N/A | No publicly known vulnerability (CVE or similar) has been fixed in this project. |
| `report_process` | Met | Bugs are reported with the bug report form in GitHub Issues: https://github.com/tsumind-org/homebrew-tap/issues/new/choose |
| `report_tracker` | Met | GitHub Issues: https://github.com/tsumind-org/homebrew-tap/issues |
| `report_responses` | Met | No bug report has been filed so far (0 issues, checked 4 December 2026). |
| `enhancement_responses` | Met | No enhancement request has been filed so far (0 issues, checked 4 December 2026). |
| `report_archive` | Met | GitHub Issues are public and searchable: https://github.com/tsumind-org/homebrew-tap/issues?q=is%3Aissue |
| `vulnerability_report_process` | Met | The organization security policy applies to this repository: https://github.com/tsumind-org/.github/blob/main/SECURITY.md |
| `vulnerability_report_private` | Met | GitHub private vulnerability reporting is enabled: https://github.com/tsumind-org/homebrew-tap/security/advisories/new |
| `vulnerability_report_response` | Met | No vulnerability report was received in the last 6 months. The policy commits to a first reply within 7 days: https://github.com/tsumind-org/.github/blob/main/SECURITY.md |
| `build` | N/A | Nothing is built: casks are Ruby definitions read by Homebrew and the tools are Python scripts run from source. |
| `build_common_tools` | N/A | Nothing is built. |
| `build_floss_tools` | N/A | Nothing is built. |
| `test` | Met | Automated tests are in the repository under its FLOSS license and CONTRIBUTING.md shows how to run them: https://github.com/tsumind-org/homebrew-tap/blob/main/CONTRIBUTING.md#checks |
| `test_invocation` | Met | Standard commands (python3, node --test), listed in CONTRIBUTING.md: https://github.com/tsumind-org/homebrew-tap/blob/main/CONTRIBUTING.md#checks |
| `test_most` | Unmet | The tests cover the version and hash filters, catalog consistency and the licence gate, but not the download path of tools/cap-nhat.py. |
| `test_continuous_integration` | Met | GitHub Actions checks catalog.json against the casks on every pull request and push to main: https://github.com/tsumind-org/homebrew-tap/blob/main/.github/workflows/ci.yml |
| `test_policy` | Met | CONTRIBUTING.md: a change in script behaviour MUST come with a test in the same pull request: https://github.com/tsumind-org/homebrew-tap/blob/main/CONTRIBUTING.md#requirements-for-a-pull-request |
| `tests_are_added` | Met | The most recent behaviour change, the input filters in tools/cap-nhat.py, added tools/test_cap_nhat.py in the same pull request: https://github.com/tsumind-org/homebrew-tap/pull/20 |
| `tests_documented_added` | Met | The policy is part of the pull request requirements: https://github.com/tsumind-org/homebrew-tap/blob/main/CONTRIBUTING.md#requirements-for-a-pull-request |
| `warnings` | Met | ruff (linter) for the Python tools, listed in CONTRIBUTING.md, plus CodeQL for Python, Ruby, JavaScript and workflows: https://github.com/tsumind-org/homebrew-tap/blob/main/CONTRIBUTING.md#checks |
| `warnings_fixed` | Met | ruff 0.17.6 reports 0 findings in tools/ and there are 0 open CodeQL alerts (checked 4 December 2026). |
| `warnings_strict` | Unmet | ruff runs with its default rule set, not the strictest one. |
| `know_secure_design` | Met | The threat model documents assets, threats, least privilege for automation and validation of untrusted input: https://github.com/tsumind-org/homebrew-tap/blob/main/docs/THREAT_MODEL.md |
| `know_common_errors` | Met | The threat model covers the errors relevant here (code injection through release tags, tampered downloads, compromised CI actions) and the mitigation of each: https://github.com/tsumind-org/homebrew-tap/blob/main/docs/THREAT_MODEL.md |
| `crypto_published` | Met | Only SHA-256 (FIPS 180-4) is used, to verify downloads. |
| `crypto_call` | Met | SHA-256 comes from the Python standard library (hashlib) and from Homebrew: https://github.com/tsumind-org/homebrew-tap/blob/main/tools/cap-nhat.py |
| `crypto_floss` | Met | Python hashlib and Homebrew are FLOSS. |
| `crypto_keylength` | N/A | No cryptographic keys are created or used by the software. |
| `crypto_working` | Met | Only SHA-256 is used. |
| `crypto_weaknesses` | Met | Only SHA-256 is used; no SHA-1 or MD5. |
| `crypto_pfs` | N/A | The project implements no network protocol. |
| `crypto_password_storage` | N/A | The project stores no passwords. |
| `crypto_random` | N/A | The project generates no keys or nonces. |
| `delivery_mitm` | Met | The tap and the apps are delivered over HTTPS from GitHub, and every cask pins a SHA-256 that Homebrew verifies: https://github.com/tsumind-org/homebrew-tap/tree/main/Casks |
| `delivery_unsigned` | Met | Hashes are retrieved over HTTPS only (GitHub Releases) and stored in the casks. |
| `vulnerabilities_fixed_60_days` | Met | No known unpatched vulnerability: 0 open Dependabot alerts and 0 open CodeQL alerts (checked 4 December 2026). |
| `vulnerabilities_critical_fixed` | Met | No critical vulnerability has been reported. |
| `no_leaked_credentials` | Met | 0 open secret scanning alerts and 0 gitleaks findings (checked 4 December 2026). |
| `static_analysis` | Met | CodeQL default setup (Python, Ruby, JavaScript, GitHub Actions): https://github.com/tsumind-org/homebrew-tap/actions/workflows/github-code-scanning/codeql |
| `static_analysis_common_vulnerabilities` | Met | The CodeQL security queries look for common vulnerabilities such as injection and unsafe workflows. |
| `static_analysis_fixed` | Met | 0 open CodeQL alerts. The open OpenSSF Scorecard findings are about repository process (review, branch protection), not exploitable code. |
| `static_analysis_often` | Met | CodeQL runs on pull requests, on pushes to main and weekly. |
| `dynamic_analysis` | Unmet | No dynamic analysis tool is run; the reason is recorded in the threat model: https://github.com/tsumind-org/homebrew-tap/blob/main/docs/THREAT_MODEL.md |
| `dynamic_analysis_unsafe` | N/A | No memory-unsafe language is used. |
| `dynamic_analysis_enable_assertions` | Unmet | No dynamic analysis is run. |
| `dynamic_analysis_fixed` | N/A | No dynamic analysis is run, so there are no findings. |

Tổng: 51 Met, 10 N/A, 6 Unmet (trang chấm vẫn đạt 100% mức passing).
