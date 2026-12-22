cask "champ" do
  arch arm: "Apple-Silicon", intel: "Intel"

  version "2.5.0"
  sha256 arm:   "4b4bf6747792fc25b158db36627e5d873590159b970a8810b9a9d86b63e99415",
         intel: "66cf90c98e353bc97136b76123911b27ced14c21229b45a4dbe058d3a421288f"

  url "https://github.com/thirawat27/CHAMP/releases/download/v#{version}/CHAMP_#{version}_macOS_#{arch}.dmg"
  name "CHAMP"
  desc "Local PHP web development stack with Caddy, PHP-FPM, MySQL or PostgreSQL"
  homepage "https://github.com/thirawat27/CHAMP"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "CHAMP.app"

  zap trash: [
    "~/Library/Application Support/CHAMP",
    "~/Library/Application Support/dev.thirawat27.champ",
    "~/Library/Caches/dev.thirawat27.champ",
    "~/Library/WebKit/dev.thirawat27.champ",
  ]

  caveats <<~EOS
    CHAMP is not notarized by Apple. The first time you open it, macOS blocks it:
    open System Settings > Privacy & Security and click "Open Anyway" next to CHAMP.
  EOS
end
