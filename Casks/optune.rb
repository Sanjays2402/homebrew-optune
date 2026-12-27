cask "optune" do
  version "0.10.1"
  sha256 "a9b9df94487ec73e8f3db76098e9dba03c66b59b59f27bc28ba8d922ce61af38"

  url "https://github.com/Sanjays2402/optune/releases/download/v#{version}/Optune-#{version}.dmg"
  name "Optune"
  desc "Open-source Logitech HID++ controller for macOS — DPI, SmartShift, wheel, button remap"
  homepage "https://github.com/Sanjays2402/optune"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "Optune.app"

  uninstall quit:      "com.sanjays2402.optune",
            launchctl: "com.sanjays2402.optune"

  zap trash: [
    "~/Library/Application Support/Optune",
    "~/Library/Preferences/com.sanjays2402.optune.plist",
    "~/Library/Caches/com.sanjays2402.optune",
    "~/Library/LaunchAgents/com.sanjays2402.optune.plist",
  ]
end
