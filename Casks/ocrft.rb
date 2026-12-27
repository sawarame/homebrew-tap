cask "ocrft" do
  version "1.0.1"
  sha256 "a6d3cb18cd4e2e7047e3f2fe3c70667b3c2b9ea3b60412505774c65c0b8b798e"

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
