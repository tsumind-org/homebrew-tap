cask "sound-db" do
  version "26.12.0101"
  sha256 "4bd1f2b916bbefe51ac51cedc0fd10b98060ff1895e41d18227175ed5d8182e2"

  url "https://github.com/tsumind-org/sound-db/releases/download/v#{version}/sound-db_#{version}_universal-macos.zip"
  name "Sound Db"
  desc "May do am thanh chinh xac: dB, pho FFT, dai octave, cao do"
  # TMNC-EXCEPTION: sound.tsumind.com chua chay (04/12/2026); doi khi host moi tra 200 (logs/STATE.md).
  homepage "https://sound.tsudev.com/" # TMNC-EXCEPTION

  livecheck do
    url :url
    strategy :github_latest
    regex(/v?(\d+(?:\.\d+)+)/i)
  end

  depends_on macos: :monterey

  app "Sound Db.app"

  # TMNC-EXCEPTION: bundle id cua ban da phat hanh van la com.tsudev.sounddb.
  zap trash: [
    "~/Library/Application Support/com.tsudev.sounddb", # TMNC-EXCEPTION
    "~/Library/Containers/com.tsudev.sounddb", # TMNC-EXCEPTION
    "~/Library/Preferences/com.tsudev.sounddb.plist", # TMNC-EXCEPTION
  ]

  caveats <<~EOS
    Ban macOS chua ky bang chung thu Apple Developer. Lan dau mo: chuot phai vao Sound Db > Mo.
    Kiem chung nguon goc: gh attestation verify <tep> -R tsumind-org/sound-db
  EOS
end
