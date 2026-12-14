cask "speeddock" do
  version "0.2.1"
  sha256 "e5433de9f8ec3d0dd5fdf157afed0db3f7f35f219a264941331f2669e822f61a"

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
