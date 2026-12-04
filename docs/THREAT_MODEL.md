# THREAT_MODEL - homebrew-tap

Phạm vi: tap Homebrew `tsumind-org/tap` (cask, `catalog.json`, công cụ `tools/`, workflow). Repo không chạy dịch vụ, không giữ dữ liệu
người dùng. macOS đang tạm dừng (ADR-0009 bộ quy ước): tap giữ bản đã phát hành.

## 1. Tài sản và mối đe doạ

| Tài sản | Mối đe doạ | Biện pháp |
| --- | --- | --- |
| Cask (URL + SHA-256) | Đổi URL/mã băm để người dùng cài tệp độc | SHA-256 lấy từ `SHA256SUMS` của Release và đối chiếu với tệp tải về (`tools/cap-nhat.py`); Homebrew từ chối tệp lệch mã băm; chỉ gộp qua PR có check bắt buộc |
| Quyền đẩy `main` của workflow `cap-nhat` | Lạm dụng deploy key | Key chỉ ở environment `bot` (chỉ nhánh `main`); `GITHUB_TOKEN` chỉ đọc; chỉ chạy tay (`workflow_dispatch`) |
| `catalog.json` (website và `install.sh` đọc) | Lệnh cài bị sửa trỏ sang tap lạ | Sinh tất định từ `Casks/`, CI `catalog.py --check` |
| Chuỗi cung ứng CI | Action bị chiếm | Mọi action ghim SHA (đối chiếu tag khi nâng), Scorecard, CodeQL, secret scanning + push protection |
| Bản quyền, giấy phép, workflow | Agent/PR sửa trái phép | Check bắt buộc `Bảo vệ bản quyền`, chỉ chủ sở hữu duyệt |

## 2. Dữ liệu không tin cậy

`tools/cap-nhat.py` đọc JSON của API GitHub và tệp `SHA256SUMS` của Release thuộc `tsumind-org`. Phiên bản và mã băm được chèn vào tệp
Ruby của cask, nên phải qua bộ lọc trước khi ghi (chống chèn mã qua tag Release): phiên bản khớp `[0-9][0-9A-Za-z.-]{0,63}`, mã băm đúng
64 ký tự hex và khớp tệp tải về; sai là script dừng. Test: `python3 -I tools/test_cap_nhat.py`.

## 3. Rủi ro chấp nhận (cảnh báo Scorecard)

| Cảnh báo | Lý do chấp nhận | Xem lại |
| --- | --- | --- |
| `Maintained` (repo tạo < 90 ngày) | Tạo 11/11/2026; tự hết sau 09/02/2027, không sửa được ở mức repo | 10/02/2027 |
| `Fuzzing` | Không có mã phân tích dữ liệu nhị phân/không tin cậy ngoài phần ở mục 2 (đã kiểm định dạng chặt); fuzz không tương xứng | Khi thêm bộ phân tích mới |

Không chấp nhận (đang sửa): `Code-Review`, `Branch-Protection` (ADR-0011 bộ quy ước, phiên điều phối áp ruleset), `CII-Best-Practices`
(Phase HH, hồ sơ OpenSSF), `SAST` (CodeQL đã chạy mọi PR; điểm tăng dần khi commit cũ ra khỏi cửa sổ 30 commit).
