cask "surco" do
  arch arm: "arm64", intel: "x64"

  version "1.46.0"
  sha256 arm:   "c7927bfad6d95a599ac747814f1959600bb8f04abe0bb1bffebd6a77e20d1a2a",
         intel: "95b59f279ec0e1094c8ac7aabf58c14a1052647e6d5b95a52e3d89dc37e9f975"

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
