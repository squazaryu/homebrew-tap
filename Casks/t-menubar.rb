cask "t-menubar" do
  version "0.4.0,21"
  sha256 "6a0b6d2edf1175accd77ea306e49f48a456e97d0671232898ebe7d08b4e7bb61"

  url "https://github.com/squazaryu/t-menubar/releases/download/v#{version.csv.first}-build.#{version.csv.second}/T-MenuBar-#{version.csv.first}-build.#{version.csv.second}.dmg"
  name "T-MenuBar"
  desc "Manage the visibility of macOS menu bar icons"
  homepage "https://github.com/squazaryu/t-menubar"

  livecheck do
    skip "This tap is updated after release assets are verified"
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "T-MenuBar.app"

  uninstall quit: "local.tumowuh.TMenuBar"

  caveats <<~EOS
    This build has no verified Apple notarization ticket. macOS may require approval in Privacy & Security.
    Keep a backup before replacing a manually installed T-MenuBar.app.
  EOS
end
