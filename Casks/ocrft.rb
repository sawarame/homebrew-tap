cask "ocrft" do
  version "1.0.0"
  sha256 "e842d13877f4db14b1f9177458a671b1643abdb9463e5f0b81f303f2555ff764"

  url "https://github.com/sawarame/OCRft/releases/download/v#{version}/OCRft-v#{version}.zip"
  name "OCRft"
  desc "Offline menu bar OCR utility with Markdown, HTML, and plain text output"
  homepage "https://github.com/sawarame/OCRft"

  depends_on macos: :sonoma

  app "OCRft.app"

  zap trash: [
    "~/Library/Application Scripts/com.sawarame.OCRft",
    "~/Library/Containers/com.sawarame.OCRft",
    "~/Library/Preferences/com.sawarame.OCRft.plist",
  ]
end
