cask "deixa" do
  version "0.4.7"
  sha256 "4e3168a488af39eff952435cfde02d2beab3bc61cb558e764ee12b523e4c3ff3"

  url "https://github.com/paulopierrondi/deixa/releases/download/v#{version}/Deixa-#{version}-arm64.dmg"
  name "Deixa"
  desc "Local-first macOS meeting copilot with Whisper, Gemma 4, offline OCR and SVG"
  homepage "https://github.com/paulopierrondi/deixa"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Deixa.app"

  zap trash: [
    "~/Library/Application Support/Meetly",
    "~/Library/Caches/com.pierrondi.meetly.local",
    "~/Library/Preferences/com.pierrondi.meetly.local.plist",
  ]
end
