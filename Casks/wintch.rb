cask "wintch" do
  version "0.6.10"
  sha256 "f4d708a4a0fe60746c22fec7597e8c9869917d23caa55676d135a4f587ff7dc1"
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
