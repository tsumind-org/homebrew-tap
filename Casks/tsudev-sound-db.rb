cask "tsudev-sound-db" do
  version "26.12.0101"
  sha256 "4bd1f2b916bbefe51ac51cedc0fd10b98060ff1895e41d18227175ed5d8182e2"

  url "https://github.com/tsumind-org/sound-db/releases/download/v#{version}/sound-db_#{version}_universal-macos.zip"
  name "Sound Db"
  desc "May do am thanh chinh xac: dB, pho FFT, dai octave, cao do"
  homepage "https://sound.tsudev.com/"

  livecheck do
    url :url
    strategy :github_latest
    regex(/v?(\d+(?:\.\d+)+)/i)
  end

  depends_on macos: :monterey

  app "Sound Db.app"

  zap trash: [
    "~/Library/Application Support/com.tsudev.sounddb",
    "~/Library/Containers/com.tsudev.sounddb",
    "~/Library/Preferences/com.tsudev.sounddb.plist",
  ]

  caveats <<~EOS
    Ban macOS chua ky bang chung thu Apple Developer. Lan dau mo: chuot phai vao Sound Db > Mo.
    Kiem chung nguon goc: gh attestation verify <tep> -R tsudev-org/sound-db
  EOS
end
