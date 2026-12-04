# PHIẾU YÊU CẦU - Đóng băng cask `tsudev-files` ở 2.4.1-vn.1

- **Từ**: phiên `agent-tsufiles`, 27/11/2026 - **Gửi**: phiên làm việc repo `homebrew-tap` - **Trạng thái**: XONG
- **Hạn**: TRƯỚC khi TsuFiles phát hành bản kế tiếp.

## Lý do
TsuFiles tạm dừng phát hành macOS đến Q1/2027 (tsufiles `docs/adr/0005-tam-dung-phat-hanh-macos.md`, chủ dự án chốt
26/11/2026). Bản kế tiếp không có `tsudev-files-<ver>-osx-*-SHA256SUMS.txt`. `tools/cap-nhat.py` lấy
`releases/latest` của tsufiles rồi tải hai tệp đó: HTTP 404 làm cả script dừng, kéo theo mọi cask xử lý SAU không được
cập nhật.

## Việc cần làm
1. `tools/cap-nhat.py`: bỏ khối `tsudev-files` (hoặc bỏ qua khi bản mới nhất không có tệp `osx-*`).
2. `Casks/tsudev-files.rb`: giữ `version "2.4.1-vn.1"`; sửa `livecheck` thành `skip`; thêm `caveats` báo tạm dừng đến Q1/2027.
3. Chạy `python3 tools/catalog.py`, kiểm workflow `cap-nhat` xanh.

KHÔNG xoá cask, KHÔNG xoá tệp ở Release `v2.4.1-vn.1`.

## Kết quả (phiên homebrew-tap)

- Đã làm 04/12/2026 (Phase TM bước 1): cask đổi tên `tsufiles`, giữ 2.4.1-vn.1, `livecheck skip`, `caveats` tạm dừng; `tools/cap-nhat.py` bỏ khối TsuFiles. Không xoá cask, không đụng Release.
