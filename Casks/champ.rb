cask "champ" do
  arch arm: "Apple-Silicon", intel: "Intel"

  version "2.4.2"
  sha256 arm:   "74db964bf231b23488816dc974a2b9eae4fee587af375843ff5ac80f249a48d7",
         intel: "81e64dacd52641d1787353ee72feff15cc6fef76099346998021e6714a4a786a"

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
