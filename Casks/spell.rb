cask "spell" do
  version "0.10.1"
  sha256 "cbefc1c650af568641b81ca1389980fc9e74f5015cfa2e5df528716f216bef54"

  url "https://github.com/bentzi259/spell-activity-monitor/releases/download/v#{version}/Spell-#{version}.dmg"
  name "Spell"
  desc "Activity monitor that explains every running process"
  homepage "https://github.com/bentzi259/spell-activity-monitor"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Spell.app"

  # Only quit here: brew runs uninstall on every upgrade, and the optional sudo-installed helper must survive it.
  uninstall quit: "io.github.bentzi259.spell"

  zap launchctl: "io.github.bentzi259.spell.helper",
      delete:    [
        "/Library/LaunchDaemons/io.github.bentzi259.spell.helper.plist",
        "/Library/PrivilegedHelperTools/io.github.bentzi259.spell.helper",
      ],
      trash:     [
        "~/Library/Application Support/Spell",
        "~/Library/Caches/io.github.bentzi259.spell",
        "~/Library/Caches/Spell",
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
