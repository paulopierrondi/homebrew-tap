cask "deixa" do
  version "0.9.0"
  sha256 "bb6a69b97003c4094ca6dcc7cefb23260987883dd8da2fc738b9794a1913dd8b"

  url "https://github.com/paulopierrondi/deixa/releases/download/v#{version}/Deixa-#{version}-arm64.dmg"
  name "Deixa"
  desc "Local-first meeting copilot with Whisper, local AI, translations and Eco mode"
  homepage "https://github.com/paulopierrondi/deixa"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Deixa.app"

  zap trash: [
    "~/Library/Application Support/Meetly",
    "~/Library/Caches/com.pierrondi.meetly.local",
    "~/Library/Preferences/com.pierrondi.meetly.local.plist",
  ]
end
