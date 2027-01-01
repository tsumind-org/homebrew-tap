# Homebrew tap chính thức của TsuMIND

[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/17470/badge)](https://www.bestpractices.dev/projects/17470)

Cài các app [TsuMIND](https://tsumind.com) trên macOS bằng [Homebrew](https://brew.sh).

_English: the official Homebrew tap for TsuMIND apps on macOS. Install with `brew install --cask tsumind-org/tap/<cask>`; every cask pins
the SHA-256 of the released file. macOS builds are paused, so existing casks stay installable but may not get new versions.
[Contributing](CONTRIBUTING.md) · [Changelog](CHANGELOG.md) ·
[Report a vulnerability](https://github.com/tsumind-org/homebrew-tap/security/advisories/new)._

> **Tạm dừng phát triển bản macOS** (ADR-0009 của bộ quy ước, 02/12/2026): hệ đang làm Windows rồi Android trước.
> Các cask dưới đây giữ bản đã phát hành và vẫn cài được, nhưng có thể không nhận bản mới cho tới khi macOS mở lại.

```bash
brew install --cask tsumind-org/tap/tsufiles
brew install --cask tsumind-org/tap/lotus-share
brew install --cask tsumind-org/tap/sound-db
```

| Cask | Sản phẩm | Ghi chú |
| --- | --- | --- |
| `tsufiles` | [TsuFiles](https://files.tsumind.com) - chuyển đổi tệp ngoại tuyến 260+ định dạng | Apple Silicon và Intel; kèm lệnh `tsufiles`. Giữ ở 2.4.1-vn.1 |
| `lotus-share` | [Lotus Share](https://lotus.tsumind.com) - gửi tệp trong mạng nội bộ, không cần Internet | macOS 12 trở lên |
| `sound-db` | Sound dB - máy đo âm thanh: dB, phổ FFT, dải octave, cao độ | macOS 12 trở lên |

Cập nhật: `brew upgrade --cask`. Gỡ: `brew uninstall --cask <tên>`.

## Danh mục máy đọc

[`catalog.json`](catalog.json) (schema 1, cùng dạng với `catalog.json` của kho gói Linux) liệt kê mọi cask trong
tap: phiên bản, kiến trúc, macOS tối thiểu, lệnh đi kèm, cask thay thế khi đổi tên (`replacedBy`), lệnh cài.
Website `*.tsumind.com` và `install.sh` của tsumind.com đọc tệp này lúc build qua
`https://raw.githubusercontent.com/tsumind-org/homebrew-tap/main/catalog.json`. Sinh bằng `python3 tools/catalog.py`;
CI từ chối nếu tệp cũ, `cap-nhat` sinh lại cùng commit cập nhật cask.

## Bảo mật

- Mỗi cask ghim **SHA-256** lấy từ `SHA256SUMS` của chính Release trên `tsumind-org` và được đối chiếu với tệp tải
  về trước khi cập nhật; Homebrew từ chối cài nếu không khớp.
- Workflow `cap-nhat` (đang tắt vì bản macOS tạm dừng; khi bật thì chạy tay) lấy Release mới và đối chiếu mã băm trước khi đẩy lên; không cài thử trên macOS khi bản macOS tạm dừng.
- App chưa được Apple công chứng (notarize): lần mở đầu macOS có thể cảnh báo. Kiểm nguồn gốc bằng
  `gh attestation verify` hoặc mã băm trong Release.
- Quy ước đóng gói: [`tsumind-standards/docs/PACKAGING.md`](https://github.com/tsumind-org/tsumind-standards/blob/main/docs/PACKAGING.md).

## Giấy phép

Repo này (cask, `catalog.json`, công cụ): [Apache-2.0](LICENSE). Bản phân phối lại phải giữ `NOTICE` (điều 4(d)).
Mỗi ứng dụng giữ giấy phép của sản phẩm gốc. Tên và logo TsuMIND (và tên cũ tsudev) là nhãn hiệu, không nằm trong giấy phép: xem
[TRADEMARKS.md](https://github.com/tsumind-org/tsumind/blob/main/TRADEMARKS.md). PR chạm `LICENSE`, `NOTICE` hoặc xoá dòng
bản quyền cần chủ sở hữu phê duyệt (check `Bảo vệ bản quyền`, xem `AGENTS.md`).
