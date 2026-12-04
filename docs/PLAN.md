# PLAN - homebrew-tap

Kế hoạch theo Phase (`AGENT_PROTOCOL.md` mục 4.2). Một ngữ cảnh làm một Phase. Nguồn sự thật: tệp này + `logs/STATE.md`.

Bối cảnh nền tảng: macOS đang **tạm dừng** (ADR-0009 của bộ quy ước, 02/12/2026). Tap giữ bản đã phát hành, không dựng hay kiểm
thử trên runner `macos-*`. Mở lại macOS ⇒ hỏi chủ dự án ngày, thêm Phase có dòng `⏰ <ngày>`.

## Phase TM - Đổi sang TsuMIND/tsumind.com (phiếu HD-0007, gộp TM7, TMD1, MAC0, CT0)

Bước 1 - PR của máy (agent tự gộp khi xanh):

- [x] Đồng bộ bộ quy ước `13.28.0` (`.standards/`, `scripts/check-standards.sh`).
- [x] Đổi tên cask theo slug sản phẩm, khớp bucket Scoop: `tsudev-files` → `tsufiles`, `tsudev-sound-db` → `sound-db`
      (đổi thẳng theo `NAMING_CONVENTION.md` mục 21.1, chưa có người dùng thật).
- [x] Homepage sang `*.tsumind.com` khi host trả `200`: `lotus`, `files`. `sound.tsumind.com`, `pkg.tsumind.com` chưa chạy ⇒ giữ tên cũ
      kèm `TMNC-EXCEPTION`.
- [x] MAC0: cask `tsufiles` đóng băng ở 2.4.1-vn.1 (`livecheck skip`, `caveats`), `tools/cap-nhat.py` bỏ khối TsuFiles.
- [x] `tools/cap-nhat.py` bỏ qua cask khi Release mới không còn tệp macOS (không dừng cả script).
- [x] README, `catalog.json`, docstring công cụ; `allowlist-legacy.txt`; `.gitignore` chuẩn; `logs/STATE.md`, `logs/LOCKS.md`.
- [x] `NAMING_LEGACY=full NAMING_STRICT=1 .standards/scripts/check-naming.sh` đạt.

Bước 2 - PR cần chủ sở hữu duyệt (chạm `.github/workflows/`, `NOTICE`, dòng nhãn hiệu; check `Bảo vệ bản quyền`):

- [ ] ADR-0009: gỡ job `cai-thu`, `doi-ten` (runner macOS) khỏi `ci.yml`; thay bằng kiểm trên Ubuntu (catalog, cú pháp Ruby, cổng
      tên `NAMING_LEGACY=full NAMING_STRICT=1`, `check-standards.sh`).
- [ ] `cap-nhat.yml`: chạy Ubuntu, không cài thử macOS, bỏ lịch 6 giờ (chỉ `workflow_dispatch`); đổi `tsudev-bot`, tên tap thử.
- [ ] Xoá cask `tsudev-lotus` (+ `conflicts_with` ở `lotus-share`, mục trong `tools/cap-nhat.py`, dòng allowlist).
- [ ] `NOTICE`, `AGENTS.md`, README mục giấy phép, chú thích `scripts/bao-ve-ban-quyen.mjs`: TsuDEV → TsuMIND, liên kết `tsumind-org`.
- [ ] Thu hẹp `allowlist-legacy.txt` còn `^logs/handover/` + phần mục 21.2.
- [ ] Metadata repo GitHub (mô tả, homepage) sang TsuMIND.

Bước 3 - khi host mới chạy (`200`): homepage `sound-db` → `https://sound.tsumind.com/`; README/docstring `pkg.tsumind.com`; bỏ dòng allowlist.

Nghiệm thu: lệnh kiểm tên đạt và bật trong CI; `check-standards.sh` không còn mục 5g; README, catalog không còn tên cũ ngoài 21.2.

## Phase HH - Kế hoạch huy hiệu (phiếu HH1, HD4R)

- [x] `## Kế hoạch huy hiệu` theo `CERTIFICATION.md` mục 3 (cuối tệp này).
- [x] Hồ sơ `docs/certification/openssf-best-practices.{json,md}`; bổ sung `CONTRIBUTING.md`, `CHANGELOG.md`, phần tiếng Anh của README;
      `ruff` 0 cảnh báo. Tạo hồ sơ 17470, điền thử bằng `bp-wsl.cjs` đạt 100% (04/12/2026).
- [ ] [OWNER] Ủy quyền nộp hồ sơ 17470 ⇒ agent chạy `fill 17470 ... --submit`, gắn huy hiệu vào README.

## Phase RQ - Rà quét sâu bảo mật (phiếu RQ1)

- [x] `gh-ra-quet.sh --sau`: 0 workflow đỏ, 0 Dependabot, 0 secret, gitleaks 0, tsuguard 0 (04/12/2026).
- [x] PR Dependabot #15 (MAJOR, chạm workflow) đóng, thay bằng PR #19 (SHA đối chiếu tag thật; chờ chủ sở hữu duyệt).
- [x] `docs/THREAT_MODEL.md`; dismiss có lý do `Maintained`, `Fuzzing`. Giữ mở `Code-Review`, `Branch-Protection` (ADR-0011),
      `CII-Best-Practices` (Phase HH), `SAST` (tự tăng).
- [x] Gia cố `tools/cap-nhat.py`: lọc phiên bản/mã băm trước khi chèn vào cask (chống chèn mã Ruby qua tag Release) + `tools/test_cap_nhat.py`.
- [ ] Chạy `tools/test_cap_nhat.py` trong CI (workflow, PR chủ sở hữu duyệt - gộp vào lần sửa workflow kế tiếp).

## Phase DUY - Nâng cổng bản quyền lên bản chuẩn (phiếu DUY1R)

- [ ] PR riêng chép `.standards/templates/ban-quyen/*`, thêm `doi_ten_duoc_phep`; chủ dự án duyệt. Không gộp với việc khác.

## Kế hoạch huy hiệu

| Mã | Huy hiệu | Trạng thái | Hồ sơ | Hạn | Người làm |
| --- | --- | --- | --- | --- | --- |
| C1 | OpenSSF Best Practices | đang soạn (id 17470, điền thử 100%, chưa nộp) | `docs/certification/openssf-best-practices.md` | 10/12/2026 | agent, 👤 ủy quyền nộp |
| C2 | OpenSSF Scorecard | đang chạy (`scorecard.yml`) | `docs/THREAT_MODEL.md` mục 3 | theo lịch | agent |
| C3 | Chữ ký bản phát hành | không áp dụng: repo không có Release | - | - | - |
| C9 | Search Console + Bing | không áp dụng: repo không có website riêng | - | - | - |
| C10 | Nhãn hiệu | không áp dụng: có phí (nguyên tắc chi phí 0) | - | - | - |
| C11 | Quyền tác giả | không áp dụng: có phí (nguyên tắc chi phí 0) | - | - | - |

C4-C8 dành cho app Windows và Android nên không áp dụng cho tap này. Nền tảng đang dừng (ADR-0009) không lập hồ sơ mới.
