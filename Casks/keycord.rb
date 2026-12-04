cask "keycord" do
  version "1.0.0"
  sha256 "a2d51b8478ca53659d2b9579ba6be0734b94c1311474ef6aef679b45752a4730"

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
