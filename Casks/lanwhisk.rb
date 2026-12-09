cask "lanwhisk" do
  version "1.0.0"
  # Replaced by LanWhisk's release workflow when the release artifact is built.
  sha256 "c4675d59909b589ce36893e65804956116128d1390d3cbb90d9e0f6fbb4e30cc"

  url "https://github.com/MilosRandelovic/lanwhisk/releases/download/v#{version}/LanWhisk.zip"
  name "LanWhisk"
  desc "LAN scanner showing devices and the identity information they advertise"
  homepage "https://github.com/MilosRandelovic/lanwhisk"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "LanWhisk.app"

  uninstall quit: "com.milosrandelovic.lanwhisk"

  zap trash: "~/Library/Preferences/com.milosrandelovic.lanwhisk.plist"
end
