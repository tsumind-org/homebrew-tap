# PHIẾU HD-0023 - sound-db dừng phát hành macOS: đóng băng cask `sound-db` ở 26.12.0101

- **Mã phiếu**: HD-0023 (`HD` hợp đồng dùng chung) - **Từ**: sound-db - **Đến**: homebrew-tap
- **Thời điểm**: 05/12/2026 - **Trạng thái**: MỞ - **Ưu tiên**: trung bình (trước bản phát hành kế của sound-db)

## 1. Bối cảnh

Phiếu UT1 (ADR-0009 bộ quy ước: thứ tự Website → Windows → Android; Linux, macOS, iOS tạm dừng). sound-db PR
https://github.com/tsumind-org/sound-db/pull/93 bỏ đích `macos` khỏi `release.yml`: từ bản phát hành KẾ TIẾP, Release KHÔNG còn
`sound-db_<v>_universal-macos.zip` / `sound-db_<v>_macos-universal.zip`. Bản 26.12.0101 và cũ hơn giữ nguyên trên GitHub.

## 2. Việc cho homebrew-tap

- [ ] Đóng băng cask `sound-db` ở `26.12.0101` (không xoá cask - người dùng hiện có vẫn cài/gỡ được), để `cap-nhat.yml` không đỏ
  hoặc trỏ tới tệp không tồn tại khi sound-db ra bản mới.
- [ ] `catalog.json`: đánh dấu tạm dừng (ví dụ `paused: true` nếu lược đồ có) để tsumind.com/apps không quảng bá macOS.

## 3. Bằng chứng

- `packaging/package.json` của sound-db giữ `macos-universal` để mô tả bản cũ; `release.yml` sau PR #93 chỉ có `android`, `windows`.

## 4. Bài học rút ra

- Dừng một nền tảng phải báo kênh phân phối TRƯỚC bản phát hành kế, nếu không trình tự cập nhật tự động đỏ hoặc phát hành cask hỏng.

## 7. Kết quả (phiên nhận điền)

-
