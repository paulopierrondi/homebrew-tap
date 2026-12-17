cask "deixa" do
  version "0.3.0"
  sha256 "64c7a0e7f14031904e7a78b25bab261b5650b8715044f06f93b5362d41cc8172"

  url "https://github.com/paulopierrondi/deixa/releases/download/v#{version}/Deixa-#{version}-arm64.dmg"
  name "Deixa"
  desc "Local-first macOS meeting copilot with Whisper, Gemma 4, offline OCR and SVG"
  homepage "https://github.com/paulopierrondi/deixa"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Deixa.app"

  zap trash: [
    "~/Library/Application Support/Meetly",
    "~/Library/Caches/com.pierrondi.meetly.local",
    "~/Library/Preferences/com.pierrondi.meetly.local.plist",
  ]
end
