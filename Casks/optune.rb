cask "optune" do
  version "0.11.0"
  sha256 "b559baf867a11db1ffa3a06115934418d84e515d916cce57bcc24e00fef0770d"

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
