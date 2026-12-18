cask "wintch" do
  version "0.6.9"
  sha256 "b4033451fba5a4fc3adcf941b3a21f51cdad2d05a9f53770b632f30f6c3d61c2"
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
