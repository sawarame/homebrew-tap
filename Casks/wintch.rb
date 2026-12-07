cask "wintch" do
  version "0.6.4"
  sha256 "5b4d1df4aaaa15fa67f48864788ffa559dde5625cfdee6c7f48eec81ab494c44"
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
