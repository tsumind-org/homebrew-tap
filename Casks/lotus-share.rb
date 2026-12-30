cask "lotus-share" do
  version "26.11.1901"
  sha256 "0110494563bc1a4d9a85a7cb746224115425495c9641c229b89a7e2a3f8118f9"

  url "https://github.com/tsumind-org/lotus-share/releases/download/v#{version}/lotus-share_#{version}_macos-universal.dmg"
  name "Lotus Share"
  desc "Gui tep giua cac thiet bi trong cung mang, khong can Internet"
  homepage "https://lotus.tsumind.com/"

  # macOS tam dung (bo quy uoc ADR-0009): dong bang o 26.11.1901, ban Release moi hon khong co tep macOS.
  livecheck do
    skip "Ban macOS tam dung phat trien (ADR-0009)"
  end

  depends_on macos: :monterey

  app "Lotus Share.app"
end
