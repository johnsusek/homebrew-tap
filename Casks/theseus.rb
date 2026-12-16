cask "theseus" do
  version "0.7.0"
  sha256 "4dc3499088924cb8c3dbab9b7c8847595a90dbcb5ccb523d2f90b84f7d2bd4de"

  url "https://github.com/johnsusek/Theseus/releases/download/v#{version}/Theseus-#{version}.dmg"
  name "Theseus"
  desc "Native app for Claude Code"
  homepage "https://github.com/johnsusek/Theseus"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on cask: "claude-code"
  depends_on macos: :tahoe

  app "Theseus.app"

  uninstall launchctl: "net.johnsolo.Theseus.agent",
            quit:      "net.johnsolo.Theseus"

  zap trash: [
    "~/Library/Application Support/Theseus",
    "~/Library/Caches/net.johnsolo.Theseus",
    "~/Library/HTTPStorages/net.johnsolo.Theseus",
    "~/Library/HTTPStorages/net.johnsolo.Theseus.binarycookies",
    "~/Library/Preferences/net.johnsolo.Theseus.plist",
    "~/Library/WebKit/net.johnsolo.Theseus",
  ]
end
