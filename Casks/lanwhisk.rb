cask "lanwhisk" do
  version "0.1.0"
  # Replaced by LanWhisk's release workflow when the release artifact is built.
  sha256 "b239c09e314ec2eb805bd07845fa5840aec7e5ff516d628cb3780198ea04946b"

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
