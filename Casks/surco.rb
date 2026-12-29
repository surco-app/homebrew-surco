cask "surco" do
  arch arm: "arm64", intel: "x64"

  version "1.59.1"
  sha256 arm:   "7b9bc1911b8706aa3f8af313a4ffb9e6b7f3b8c415ab67df30d3c46c0d7f0db1",
         intel: "c33eb46ac99e95e2264dc20635954f7d33101cf7b2a8e04b9128b6496ebedc69"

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
