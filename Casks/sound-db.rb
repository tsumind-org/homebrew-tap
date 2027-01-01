cask "sound-db" do
  version "26.12.0101"
  sha256 "4bd1f2b916bbefe51ac51cedc0fd10b98060ff1895e41d18227175ed5d8182e2"

  url "https://github.com/tsumind-org/sound-db/releases/download/v#{version}/sound-db_#{version}_universal-macos.zip"
  name "Sound dB"
  desc "May do am thanh chinh xac: dB, pho FFT, dai octave, cao do"
  homepage "https://sound.tsumind.com/"

  # macOS tam dung (bo quy uoc ADR-0009): dong bang o 26.12.0101, ban Release moi hon khong co tep macOS.
  livecheck do
    skip "Ban macOS tam dung phat trien (ADR-0009)"
  end

  depends_on macos: :monterey

  # Tên thư mục .app trong gói 26.12.0101 đã phát hành, không đổi theo cách viết mới.
  app "Sound Db.app"

  # TMNC-EXCEPTION: bundle id cua ban da phat hanh van la com.tsudev.sounddb.
  zap trash: [
    "~/Library/Application Support/com.tsudev.sounddb", # TMNC-EXCEPTION
    "~/Library/Containers/com.tsudev.sounddb", # TMNC-EXCEPTION
    "~/Library/Preferences/com.tsudev.sounddb.plist", # TMNC-EXCEPTION
  ]

  caveats <<~EOS
    Ban macOS cua Sound dB dang tam dung phat trien: cask giu o 26.12.0101, khong nhan ban moi.
    Ban macOS chua ky bang chung thu Apple Developer. Lan dau mo: chuot phai vao Sound dB > Mo.
    Kiem chung nguon goc: gh attestation verify <tep> -R tsumind-org/sound-db
  EOS
end
