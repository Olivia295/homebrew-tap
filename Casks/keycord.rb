cask "keycord" do
  version "1.1.0"
  sha256 "d7e72365ae4b9841dfb264b78ab937603252504c1470dc00884ae7476940cd84"

  url "https://github.com/Olivia295/keycord/releases/download/v#{version}/Keycord-#{version}.dmg"
  name "Keycord"
  desc "Menu bar statistics for every keyboard, mouse and trackpad"
  homepage "https://github.com/Olivia295/keycord"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Keycord.app"

  uninstall quit: "app.keycord.Keycord"

  zap trash: [
    "~/Library/Application Support/Keycord",
    "~/Library/Preferences/app.keycord.Keycord.plist",
  ]
end
