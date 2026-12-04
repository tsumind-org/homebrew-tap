# Contributing to homebrew-tap

The [TsuMIND contribution guide](https://github.com/tsumind-org/.github/blob/main/CONTRIBUTING.md) applies (issues, pull requests,
Conventional Commits, code of conduct). This file adds what is specific to this tap.

_Tiếng Việt: theo hướng dẫn chung ở liên kết trên; tệp này chỉ thêm phần riêng của tap. Issue viết tiếng Việt hoặc tiếng Anh đều được._

## Requirements for a pull request

- Casks install only files published in a GitHub Release of `tsumind-org`, pinned by SHA-256.
- `catalog.json` is generated: run `python3 tools/catalog.py` after changing a cask.
- A change in the behaviour of a script in `tools/` or `scripts/` MUST come with a test in the same pull request; a bug fix comes with a
  regression test.
- All checks below pass with zero warnings. Fix a warning; do not silence it without a written reason.
- Add a line to `CHANGELOG.md` when users of the tap are affected.

## Checks

```bash
python3 tools/catalog.py --check              # catalog.json matches Casks/
python3 -I tools/test_cap_nhat.py             # update script: version and hash filters
node --test scripts/bao-ve-ban-quyen.test.mjs # licence protection gate
pipx run ruff==0.17.6 check tools             # Python linter
for f in Casks/*.rb; do ruby -c "$f"; done    # cask syntax
```

Vulnerabilities: never in a public issue, see the
[security policy](https://github.com/tsumind-org/.github/blob/main/SECURITY.md).
