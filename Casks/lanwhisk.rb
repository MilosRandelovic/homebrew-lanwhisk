cask "lanwhisk" do
  version "0.1.0"
  # Replaced by LanWhisk's release workflow when the release artifact is built.
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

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
