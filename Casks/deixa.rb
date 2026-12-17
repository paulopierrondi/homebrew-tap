cask "deixa" do
  version "0.4.0"
  sha256 "589642e3bd61ed195f9d5233fe3ea8531032e50477aa473808da14c6705de77e"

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
