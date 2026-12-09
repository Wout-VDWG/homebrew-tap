cask "speeddock" do
  version "0.1.0"
  sha256 "1154144c622966d9f6ba02bc8420f6e16e55b772d28a6b425d84c56b93257ad9"

  url "https://github.com/Wout-VDWG/SpeedDock/releases/download/v#{version}/SpeedDock-#{version}.zip"
  name "SpeedDock"
  desc "Panels of one-click tools next to the Dock"
  homepage "https://github.com/Wout-VDWG/SpeedDock"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "SpeedDock.app"

  uninstall quit: "com.speeddock.SpeedDock"

  zap trash: [
    "~/Library/Application Support/SpeedDock",
    "~/Library/Preferences/com.speeddock.SpeedDock.plist",
  ]

  caveats <<~EOS
    SpeedDock isn't notarized by Apple, so macOS blocks it the first time you open it.
    Open it once, then click "Open Anyway" under
    System Settings > Privacy & Security.
  EOS
end
