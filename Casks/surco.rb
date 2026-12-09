cask "surco" do
  arch arm: "arm64", intel: "x64"

  version "1.49.0"
  sha256 arm:   "c47f0e0f18b1bfa7c0c6cca6356cb2e14fb336af2f44b6d789ab2d93a24c485e",
         intel: "93cc9f158572dfc6128714434ceba3d48946d59c0a4381e5ec239202b1cc0f48"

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
