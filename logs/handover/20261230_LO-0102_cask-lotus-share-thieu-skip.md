# PHIẾU TRAO ĐỔI LIÊN DỰ ÁN - Cask lotus-share thiếu `skip` nên "Doi chieu kenh goi" đỏ

- **Mã phiếu**: LO-0102
- **Từ**: tsuguard - **Đến**: homebrew-tap
- **Thời điểm**: 30/12/2026
- **Trạng thái**: ĐÃ XỬ LÝ
- **Ưu tiên / hạn**: vừa
- **AKB**: không

## 1. Bối cảnh

Phiên tsuguard rà thư báo lỗi GitHub theo yêu cầu của chủ dự án. Workflow "Doi chieu kenh goi" của `tsumind-org/linux-packages` đỏ ngày 29/12/2026
(run 52493646025) vì cask `lotus-share` ở v26.11.1901, còn Release mới nhất của Lotus Share là v26.12.2502.

macOS đang tạm dừng (ADR-0009), Release v26.12.2502 không có tệp macOS nào, nên không thể và không nên nâng phiên bản cask.

## 2. Việc / đề xuất cụ thể

- [x] `Casks/lotus-share.rb`: đổi khối `livecheck` từ `strategy :github_latest` sang `skip "Ban macOS tam dung phat trien (ADR-0009)"`, giống
      `Casks/sound-db.rb`. Giữ nguyên `version`, `sha256`, `url` để bản cũ vẫn cài được.
- [ ] Chạy lại "Doi chieu kenh goi" ở linux-packages sau khi gộp.

## 3. Bằng chứng

- `linux-packages/logs/STATE.md:17`: từ 25/12/2026 cask có `livecheck` `skip` không còn bị báo chậm, trừ khi Release mới nhất có tệp macOS.
- `Casks/lotus-share.rb` dòng 10-14 (`origin/main`, `ba33c22`) còn `strategy :github_latest`; `Casks/sound-db.rb` đã có `skip`.

## 4. Bài học rút ra

- Khi tạm dừng một nền tảng, đánh dấu đóng băng cho mọi gói của nền tảng đó trong cùng một PR, không làm từng gói.

## 5. Tiêu chí xong

- Lượt "Doi chieu kenh goi" kế tiếp không còn báo `brew lotus-share LỆCH`.

## 6. Kết quả (phiên nhận điền)

- **Đã làm**: đổi `livecheck` sang `skip`, giữ nguyên `version`, `sha256`, `url`. Phiên điều phối chạy lại "Doi chieu kenh goi" sau khi gộp.
- **Ngày**: 30/12/2026
