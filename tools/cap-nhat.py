"""Cap nhat Casks/*.rb theo GitHub Release moi nhat cua tsumind-org.

Ma bam lay tu SHA256SUMS cua chinh Release (khong tinh lai tu tep tai ve) va doi chieu voi tep tai ve.
Release moi khong con tep macOS (ADR-0009: macOS tam dung) => bo qua cask do, khong dung ca script.
Chay: python3 tools/cap-nhat.py  (can GH_TOKEN de tranh gioi han API).

TsuFiles (cask `tsufiles`) dong bang o 2.4.1-vn.1 (phieu MAC0, tsufiles ADR-0005): khong cap nhat o day.
"""
import hashlib
import json
import os
import re
import sys
import urllib.error
import urllib.request

# (cac tep cask, repo Release, ham ten tep macOS theo phien ban, tep SHA256SUMS cua Release)
CASKS = [
    # Tu 26.11.1801: khuon VERSIONING v3 (nhan vYY.M.DDNN).
    (("Casks/lotus-share.rb", "Casks/tsudev-lotus.rb"), "lotus-share",  # TMNC-EXCEPTION: cask cu, go o PR dung CI macOS
     lambda v: f"lotus-share_{v}_macos-universal.dmg", "SHA256SUMS.txt"),
    (("Casks/sound-db.rb",), "sound-db",
     lambda v: f"sound-db_{v}_universal-macos.zip", "SHA256SUMS"),
]


def get(url):
    req = urllib.request.Request(url, headers={"User-Agent": "tsumind-homebrew-tap"})
    tok = os.environ.get("GH_TOKEN")
    if tok and url.startswith("https://api.github.com/"):
        req.add_header("Authorization", f"Bearer {tok}")
    with urllib.request.urlopen(req, timeout=120) as r:
        return r.read()


def sums(url):
    out = {}
    for line in get(url).decode().splitlines():
        p = line.split()
        if len(p) == 2:
            out[p[1].lstrip("*")] = p[0]
    return out


# Phien ban va ma bam duoc chen vao tep Ruby cua cask: chi nhan ky tu an toan (chong chen ma qua tag Release).
PHIEN_BAN = re.compile(r"[0-9][0-9A-Za-z.\-]{0,63}")
MA_BAM = re.compile(r"[0-9a-f]{64}")


def latest(repo):
    v = json.loads(get(f"https://api.github.com/repos/tsumind-org/{repo}/releases/latest"))["tag_name"].lstrip("v")
    if not PHIEN_BAN.fullmatch(v):
        sys.exit(f"{repo}: tag Release khong hop le, tu choi: {v[:80]!r}")
    return v


def kiem(url, h):
    if hashlib.sha256(get(url)).hexdigest() != h:
        sys.exit(f"Ma bam khong khop: {url}")


def main():
    doi = False
    for paths, repo, ten_tep, tep_sums in CASKS:
        v = latest(repo)
        base = f"https://github.com/tsumind-org/{repo}/releases/download/v{v}"
        ten = ten_tep(v)
        h = None
        for path in paths:
            with open(path, encoding="utf-8") as f:
                s = f.read()
            cu = re.search(r'version "([^"]+)"', s).group(1)
            if v == cu:
                continue
            if h is None:
                try:
                    h = sums(f"{base}/{tep_sums}").get(ten)
                except urllib.error.HTTPError as e:
                    print(f"{repo} {v}: khong doc duoc {tep_sums} ({e.code}) - bo qua")
                    break
                if not h:
                    print(f"{repo} {v}: Release khong co {ten} (macOS tam dung?) - bo qua")
                    break
                if not MA_BAM.fullmatch(h):
                    sys.exit(f"{repo} {v}: ma bam trong {tep_sums} khong hop le")
                kiem(f"{base}/{ten}", h)
            s = s.replace(f'version "{cu}"', f'version "{v}"')
            s = re.sub(r'sha256 "[0-9a-f]{64}"', f'sha256 "{h}"', s)
            with open(path, "w", encoding="utf-8", newline="\n") as fh:
                fh.write(s)
            doi = True
            print(f"{path} {cu} -> {v}")
    print("co thay doi" if doi else "khong co ban moi")


if __name__ == "__main__":
    main()
