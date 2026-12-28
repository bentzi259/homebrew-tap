cask "spell" do
  version "0.10.0"
  sha256 "8cf39864379939bc08e913b06455e5bc2704428f3ce2dc684e00730f5dfdb34d"

  url "https://github.com/bentzi259/spell-activity-monitor/releases/download/v#{version}/Spell-#{version}.dmg"
  name "Spell"
  desc "Explains every running process and why your Mac is slow"
  homepage "https://github.com/bentzi259/spell-activity-monitor"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Spell.app"

  uninstall quit:       "io.github.bentzi259.spell",
            launchctl:  "io.github.bentzi259.spell.helper",
            delete:     [
              "/Library/LaunchDaemons/io.github.bentzi259.spell.helper.plist",
              "/Library/PrivilegedHelperTools/io.github.bentzi259.spell.helper",
            ]

  zap trash: [
    "~/Library/Application Support/Spell",
    "~/Library/Caches/Spell",
    "~/Library/Caches/io.github.bentzi259.spell",
    "~/Library/Caches/spell",
    "~/Library/Logs/Spell",
    "~/Library/Logs/spell.log",
    "~/Library/Preferences/io.github.bentzi259.spell.plist",
  ]

  caveats <<~EOS
    Spell is not notarized. On first launch macOS blocks it: open
    System Settings > Privacy & Security and click "Open Anyway".

    The optional privileged helper is enabled from Spell's Settings > Helper.
  EOS
end
