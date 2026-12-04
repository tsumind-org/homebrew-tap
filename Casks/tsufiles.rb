cask "tsufiles" do
  arch arm: "arm64", intel: "x64"

  version "2.4.1-vn.1"
  sha256 arm:   "c5de5ad2b1cba52764bcd407708372604a679b815c3b8ef9acc6b4caf306ea52",
         intel: "a6b1f62fd95ee48f5e8bee98e5a0774b01f25f6e3de41c229a7d3a6e3e2c09d1"

  # TMNC-EXCEPTION: ten tep cua Release v2.4.1-vn.1 da phat hanh, khong doi duoc (NAMING_CONVENTION muc 21.2).
  url "https://github.com/tsumind-org/tsufiles/releases/download/v#{version}/tsudev-files-#{version}-osx-#{arch}.tar.gz" # TMNC-EXCEPTION
  name "TsuFiles"
  desc "Chuyen doi tep ngoai tuyen 260+ dinh dang - ban Viet hoa cua Filee"
  homepage "https://files.tsumind.com/"

  # macOS tam dung toi Q1/2027 (tsufiles ADR-0005, bo quy uoc ADR-0009): dong bang o 2.4.1-vn.1.
  livecheck do
    skip "Ban macOS tam dung phat trien (ADR-0009)"
  end

  depends_on :macos

  app "tsudev-files-#{version}-osx-#{arch}/TsuFiles.app" # TMNC-EXCEPTION: thu muc trong goi da phat hanh
  binary "#{appdir}/TsuFiles.app/Contents/MacOS/tsufiles-cli", target: "tsufiles"

  caveats <<~EOS
    Ban macOS cua TsuFiles dang tam dung phat trien: cask giu o 2.4.1-vn.1, khong nhan ban moi.
  EOS
end
