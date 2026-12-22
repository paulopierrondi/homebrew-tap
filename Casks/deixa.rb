cask "deixa" do
  version "0.4.2"
  sha256 "47b77c53facf7b451934dc8d52e31c7f7f7a5f0606c8cfed8cf06f24ba4bee89"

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
