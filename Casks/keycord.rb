cask "keycord" do
  version "1.1.1"
  sha256 "74de82833fa0bb3bbc37b0574b410c68c16cb68ce13fa8803d735bfdff341fc7"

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
