cask "surco" do
  arch arm: "arm64", intel: "x64"

  version "1.50.1"
  sha256 arm:   "d3c2ce9cbb97b6763bfa32a146f6347e1fe54dc448e1e9bf82dcc5e8abfd8a71",
         intel: "f0e9b2dfe5064d43196dec24799b6d98db0f50ae1b18036e3c6608dae5cfd335"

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
