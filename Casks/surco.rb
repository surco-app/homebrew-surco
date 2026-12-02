cask "surco" do
  arch arm: "arm64", intel: "x64"

  version "1.47.0"
  sha256 arm:   "9e5467242517afa063cc1b57ea99a6c3139fac15a2a08fac265ae537ab6094d1",
         intel: "56b3dd9a83682c56c6aa6e45ac62b70ae69904f68fdde5cd25e388ad00eda480"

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
