cask "token-usage-monitor" do
  version "1.3.0"
  sha256 "bf91945d5fe65c2e9ab7b6451d75446e1e64182700a4af7e69ac6b56518539b0"

  url "https://github.com/MaksymTaran25/TokenUsageMonitor/releases/download/v#{version}/TokenUsageMonitor.dmg"
  name "Token Usage Monitor"
  desc "Menu bar app for monitoring Claude AI token usage"
  homepage "https://github.com/MaksymTaran25/TokenUsageMonitor"

  depends_on macos: :sonoma

  app "TokenUsageMonitor.app"

  zap trash: [
    "~/Library/Application Support/TokenUsageMonitor",
    "~/Library/Containers/com.tokenusagemonitor.app.widget",
    "~/Library/Preferences/com.tokenusagemonitor.app.plist",
  ]
end
