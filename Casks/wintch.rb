cask "wintch" do
  version "0.5.6"
  sha256 "e17e8dba80671b0e86edceb874fc635f585d79a5edef51a6857edff3c192aa79"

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
