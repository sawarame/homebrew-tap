cask "wintch" do
  version "0.6.0"
  sha256 "e766c4cc5e2a62f3675cffa0f8daec0481dfe8d01c4e75210966104c5abcde1d"
  url "https://github.com/sawarame/Wintch/releases/download/v#{version}/Wintch-v#{version}.zip"
  name "Wintch"
  desc "Per-window switcher and search launcher"
  homepage "https://wintch.sawara.me/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Wintch.app"

  zap trash: [
    "~/Library/Caches/dev.wintch.Wintch",
    "~/Library/HTTPStorages/dev.wintch.Wintch",
    "~/Library/Preferences/dev.wintch.Wintch.plist",
  ]
end
