cask "theseus" do
  version "0.5.0"
  sha256 "eaec65388747f954049b3b3ccd446d1dbbf5f1b932780cd4a6895dfc700434a9"

  url "https://github.com/johnsusek/Theseus/releases/download/v#{version}/Theseus-#{version}.dmg"
  name "Theseus"
  desc "Native app for Claude Code"
  homepage "https://github.com/johnsusek/Theseus"

  livecheck do
    url :url
    strategy :github_latest
  end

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
