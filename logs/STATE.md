# STATE.md - Trạng thái homebrew-tap

> Agent đọc tệp này ở đầu mỗi phiên và cập nhật ở cuối mỗi phiên. Quy trình: `.standards/docs/AGENT_PROTOCOL.md`. Kế hoạch: `docs/PLAN.md`.

## Chờ chủ dự án

- (không có)

## Hàng đợi task (làm từ trên xuống)

Không có việc chờ.

## Đang thực hiện

| Task | Agent | Bắt đầu |
| --- | --- | --- |

## Đã hoàn thành (mới nhất trên cùng)

- 30/12/2026 - Tắt workflow `cap-nhat.yml` trên GitHub, đóng LO-0024: cả ba cask đã đóng băng (ADR-0009), deploy key của bot không còn. Bật lại khi macOS làm lại.
- 30/12/2026 - Cask `lotus-share` đóng băng ở 26.11.1901 (ADR-0009) như `tsufiles`, `sound-db`, để đối chiếu kênh gói hết báo lệch (LO-0102).
- 25/12/2026 - Phase TM bước 3 xong: `sound.tsumind.com` trả `200`, homepage cask `sound-db` đổi sang tên mới; cask đóng băng ở 26.12.0101 như `tsufiles`
  (ADR-0009) để đối chiếu kênh gói hết báo "chậm".
- 04/12/2026 - Gửi XD-0002 cho `sound-db` (homebrew-tap chờ `sound.tsumind.com`, báo lại khi `200`) và KN-0022 cho bộ quy ước (việc
  không tự làm được phải có phiếu gửi phiên làm được - chủ dự án yêu cầu).
- 04/12/2026 - Phase DUY xong: PR #25, làn B, đã rà: toàn diff, cổng khớp bản chuẩn, không nới quyền workflow. Chủ sở hữu duyệt đúng
  commit đầu PR; đóng phiếu DUY1R.
- 04/12/2026 - Đóng phiếu cũ V1, AV1, SEC1, SEC2, SEC3, UI2, GH1, HD3, KN9R; sửa câu lỗi thời về `cap-nhat` trong README.
- 04/12/2026 - Website còn hiện lệnh cài với tên cask cũ: gửi phiếu LO-0011 cho `tsumind-org/tsumind`.
- 04/12/2026 - PR #18 và #19, làn B, đã rà: toàn diff, không nới `permissions`/`secrets`/trigger, không thêm action mới; bản gộp thử đạt mọi
  cổng. Chủ sở hữu duyệt đúng commit đầu PR. Phase TM bước 2 xong; đóng HD-0007, TM7, TMD1.
- 04/12/2026 - PR #20, làn A, đã rà: toàn diff (cap-nhat.py lọc phiên bản, test, THREAT_MODEL); gộp khi mọi check xanh. Dismiss
  Scorecard #7 Maintained, #5 Fuzzing theo THREAT_MODEL mục 3.
- 04/12/2026 - Phase RQ: kiểm kê sạch (0 đỏ/Dependabot/secret/gitleaks/tsuguard); THREAT_MODEL; lọc phiên bản trong `cap-nhat.py`
  chống chèn mã vào cask; PR Dependabot #15 thay bằng #19.
- 04/12/2026 - PR #17, làn B, đã rà: toàn diff, không chạm workflow/permissions/bí mật; `.standards` khớp byte 13.28.0; gộp khi mọi check xanh.
- 04/12/2026 - Phase TM bước 1: sync `13.28.0`, cask `tsufiles`/`sound-db`, homepage `*.tsumind.com`, đóng băng TsuFiles (MAC0),
  `cap-nhat.py` bỏ qua Release không có tệp macOS, cổng tên `NAMING_LEGACY=full NAMING_STRICT=1` đạt.

## Quyết định quan trọng

- 04/12/2026 - Tên cask theo slug sản phẩm, khớp bucket Scoop (thống nhất với phiên `scoop-bucket`): `tsufiles`, `sound-db`,
  `lotus-share`; đổi thẳng, không giữ cask cầu nối (`NAMING_CONVENTION.md` 21.1). `tsudev-lotus` xoá ở bước 2 vì job `doi-ten` còn dùng. <!-- TMNC-EXCEPTION: lịch sử -->
- 04/12/2026 - macOS tạm dừng (ADR-0009 bộ quy ước): tap không còn kiểm thử trên `macos-*`; bản đã phát hành giữ nguyên.

## Phase HH (04/12/2026)

- 04/12/2026 - Phase HH: kế hoạch huy hiệu, hồ sơ OpenSSF 17470 (passing), `CONTRIBUTING.md`, `CHANGELOG.md`, `ruff` sạch.
- 04/12/2026 - Chủ dự án nộp hồ sơ OpenSSF 17470: đạt passing 100%, huy hiệu đã gắn vào README.

## Sự cố bảo mật

- (chưa có)
