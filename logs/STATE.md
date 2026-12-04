# STATE.md - Trạng thái homebrew-tap

> Agent đọc tệp này ở đầu mỗi phiên và cập nhật ở cuối mỗi phiên. Quy trình: `.standards/docs/AGENT_PROTOCOL.md`. Kế hoạch: `docs/PLAN.md`.

## Chờ chủ dự án

- [OWNER] Duyệt PR bước 2 Phase TM (workflow, NOTICE, nhãn hiệu) bằng `nguyentrangtinhsu`.

## Hàng đợi task (làm từ trên xuống)

- [ ] Phase TM bước 2 (sau khi PR bước 1 gộp) - xem `docs/PLAN.md`.
- [ ] Phase TM bước 3 khi `sound.tsumind.com`, `pkg.tsumind.com` trả `200`.
- [ ] Phase HH, DUY. Phase RQ: còn bước chạy `tools/test_cap_nhat.py` trong CI.
- [ ] Rà và điền "Kết quả" cho phiếu cũ còn MỞ: V1, AV1, SEC1, SEC2, SEC3, UI2, GH1, TM7, TMD1.

## Đang thực hiện

| Task | Agent | Bắt đầu |
| --- | --- | --- |

## Đã hoàn thành (mới nhất trên cùng)

- 04/12/2026 - Phase RQ: kiểm kê sạch (0 đỏ/Dependabot/secret/gitleaks/tsuguard); THREAT_MODEL; lọc phiên bản trong `cap-nhat.py`
  chống chèn mã vào cask; PR Dependabot #15 thay bằng #19.
- 04/12/2026 - Phase TM bước 1: sync `13.28.0`, cask `tsufiles`/`sound-db`, homepage `*.tsumind.com`, đóng băng TsuFiles (MAC0),
  `cap-nhat.py` bỏ qua Release không có tệp macOS, cổng tên `NAMING_LEGACY=full NAMING_STRICT=1` đạt.

## Quyết định quan trọng

- 04/12/2026 - Tên cask theo slug sản phẩm, khớp bucket Scoop (thống nhất với phiên `scoop-bucket`): `tsufiles`, `sound-db`,
  `lotus-share`; đổi thẳng, không giữ cask cầu nối (`NAMING_CONVENTION.md` 21.1). `tsudev-lotus` xoá ở bước 2 vì job `doi-ten` còn dùng.
- 04/12/2026 - macOS tạm dừng (ADR-0009 bộ quy ước): tap không còn kiểm thử trên `macos-*`; bản đã phát hành giữ nguyên.

## Phase HH (04/12/2026)

- 04/12/2026 - Phase HH: kế hoạch huy hiệu, hồ sơ OpenSSF 17470 (điền thử 100%, chưa nộp), `CONTRIBUTING.md`, `CHANGELOG.md`, `ruff` sạch.
- [OWNER] Nộp hồ sơ OpenSSF 17470: chủ dự án đã ủy quyền 04/12/2026, lớp quyền Claude Code chặn agent nộp. Chạy trong phiên:
  `! node ~/projects/logs/tools/bestpractices/bp-wsl.cjs fill 17470 docs/certification/openssf-best-practices.json --submit`

## Sự cố bảo mật

- (chưa có)
