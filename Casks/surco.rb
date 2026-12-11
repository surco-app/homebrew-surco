cask "surco" do
  arch arm: "arm64", intel: "x64"

  version "1.51.1"
  sha256 arm:   "717cff3ad4153b0ef3932defb970d6a22e561a40fc892204f1a80c93f5b8e25c",
         intel: "83e0cb8bd6b81f7e79630bf0e4d10e7ad29e00df69932e1384357e9b3b15b30c"

  url "https://github.com/surco-app/surco-releases/releases/download/v#{version}/Surco-#{version}-#{arch}.dmg"
  name "Surco"
  desc "Audio track organizer for DJs"
  homepage "https://github.com/surco-app/surco-releases"

  livecheck do
    url "https://github.com/surco-app/surco-releases"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :big_sur

  app "Surco.app"

  zap trash: [
    "~/Library/Application Support/Surco",
    "~/Library/Caches/com.vigosan.surco",
    "~/Library/Caches/com.vigosan.surco.ShipIt",
    "~/Library/Logs/Surco",
    "~/Library/Preferences/com.vigosan.surco.plist",
    "~/Library/Saved Application State/com.vigosan.surco.savedState",
  ]
end
