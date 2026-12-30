# PHIẾU TRAO ĐỔI LIÊN DỰ ÁN - Deploy key của bot `cap-nhat.yml` đã bị gỡ, secret `BOT_DEPLOY_KEY` còn (cặp lệch)

- **Mã phiếu**: LO-0024
- **Từ**: tsumind-standards (phiên `tsudev-standards-f5`) - **Đến**: homebrew-tap
- **Thời điểm**: 08/12/2026
- **Trạng thái**: XONG (30/12/2026)
- **Ưu tiên / hạn**: vừa (lượt `cap-nhat.yml` kế tiếp sẽ đỏ `Permission denied (publickey)`)

## 1. Bối cảnh

Cùng sự cố với scoop-bucket (KN-0032, excavator đỏ từ 05/12): `repos/tsumind-org/homebrew-tap/keys` rỗng trong khi secret
`BOT_DEPLOY_KEY` (environment `bot`) còn và `cap-nhat.yml` dùng `ssh-key: ${{ secrets.BOT_DEPLOY_KEY }}`. Lượt xanh cuối 04/12/2026 08:08Z
⇒ khoá bị gỡ trong khoảng 04/12 08:08Z - 05/12 07:43Z (cùng cửa sổ với scoop-bucket; chưa rõ nguyên nhân - xem nhật ký kiểm toán org trên web).
Phát hiện bởi `lich-do.py` (bộ quy ước `13.55.0`, `SECURITY_BASELINE.md` mục 12.10): `KHOA_MAT`.

## 2. Việc / đề xuất cụ thể

Theo `SECURITY_BASELINE.md` 12.10 điểm 2 và 4, chọn MỘT, ghi lý do vào STATE:
- [ ] Bot còn dùng (Homebrew - nền tảng Linux/macOS đang dừng theo ADR-0009, nhưng kênh cập nhật đã phát hành có thể vẫn cần): tạo lại
      deploy key như scoop-bucket (thư mục tạm 700, `gh api .../keys -F key=@<pub> -F read_only=false -F title="tsumind-bot cap-nhat <ngày>"`,
      `gh secret set BOT_DEPLOY_KEY --env bot < <priv>`, `shred -u`; không in khoá), rồi `gh workflow run cap-nhat.yml` kiểm xanh.
- [ ] Bot dừng: xoá secret mồ côi `BOT_DEPLOY_KEY` + `gh workflow disable cap-nhat.yml`, ghi lý do.

## 3. Bằng chứng

- `gh api repos/tsumind-org/homebrew-tap/keys` ⇒ `[]` (08/12/2026); secret environment `bot`: `BOT_DEPLOY_KEY`.
- Lượt xanh cuối `cap-nhat.yml`: 04/12/2026 08:08Z.

## 4. Bài học rút ra

- Gỡ deploy key mà không đối chiếu secret + workflow đang dùng ⇒ bot hỏng âm thầm; từ `13.55.0` gỡ/thay phải theo cặp (12.10 điểm 3).

## 6. Tiêu chí xong

- `lich-do.py --repo tsumind-org/homebrew-tap` không còn `KHOA_MAT`.

## 7. Kết quả (phiên nhận điền)

- **Đã làm**: chọn "Bot dừng". Cả ba cask đã đóng băng vì macOS tạm dừng (ADR-0009) nên bot không còn việc: đã tắt workflow `cap-nhat.yml` (`gh workflow disable`, bật lại được).
  Secret `BOT_DEPLOY_KEY` để nguyên: khoá công khai tương ứng đã gỡ nên khoá này không còn quyền gì. Khi macOS làm lại: tạo cặp khoá mới theo mục 2, ghi đè secret, rồi `gh workflow enable`.
- **Ngày**: 30/12/2026
