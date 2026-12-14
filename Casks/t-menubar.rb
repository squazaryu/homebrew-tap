cask "t-menubar" do
  version "0.7.3,28"
  sha256 "40a0ae44d4e34fb2bb073dda446ddb3266922e6cafd771b4438156ff7280ef7d"

  url "https://github.com/squazaryu/t-menubar/releases/download/v#{version.csv.first}-build.#{version.csv.second}/T-MenuBar-#{version.csv.first}-build.#{version.csv.second}.dmg"
  name "T-MenuBar"
  desc "Manage the visibility of macOS menu bar icons"
  homepage "https://github.com/squazaryu/t-menubar"

  livecheck do
    skip "This tap is updated after release assets are verified"
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "T-MenuBar.app"

  uninstall quit: "local.tumowuh.TMenuBar"

  caveats <<~EOS
    This build has no verified Apple notarization ticket. macOS may require approval in Privacy & Security.
    Keep a backup before replacing a manually installed T-MenuBar.app.
  EOS
end
