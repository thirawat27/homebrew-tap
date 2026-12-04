cask "champ" do
  arch arm: "Apple-Silicon", intel: "Intel"

  version "2.4.1"
  sha256 arm:   "99e61a88e80fd83704ff639021e629c6267294bae92545b8191646c7a83a6000",
         intel: "e6d5bd4f515084ec70104fa0c7dc12b3fa8f37cbbb46c5b79f8afcc00c7c3400"

  url "https://github.com/thirawat27/CHAMP/releases/download/v#{version}/CHAMP_#{version}_macOS_#{arch}.dmg"
  name "CHAMP"
  desc "Local PHP web development stack with Caddy, PHP-FPM, MySQL or PostgreSQL"
  homepage "https://github.com/thirawat27/CHAMP"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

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
