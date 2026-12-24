cask "proximeeting" do
  version "2.3.0"
  sha256 "223bf3fee78ef23aad86ffbfa913833b51806236fc5153b0a07556edce3d157a"

  url "https://github.com/dytsou/ProxiMeeting/releases/download/v#{version}/ProxiMeeting.zip"
  name "ProxiMeeting"
  desc "Menu bar app that shows your next calendar meeting"
  homepage "https://github.com/dytsou/ProxiMeeting"

  livecheck do
    url "https://github.com/dytsou/ProxiMeeting/releases/latest"
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "ProxiMeeting.app"

  # Quit on uninstall/upgrade; Homebrew reopens via open -b after upgrade.
  uninstall quit: "com.proximeeting.app"

  zap trash: "~/Library/Preferences/com.proximeeting.app.plist"
end
