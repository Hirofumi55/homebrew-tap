cask "pulse" do
  version "0.1.0"
  sha256 "bd9c1cc69f36afcb838d041bde46f5c1b983f37726d22799f07f9ef113c9e313"

  url "https://github.com/Hirofumi55/pulse/releases/download/v#{version}/Pulse-#{version}.zip"
  name "Pulse"
  desc "Modern system monitor for Apple Silicon"
  homepage "https://github.com/Hirofumi55/pulse"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Pulse.app"

  zap trash: [
    "~/Library/Application Support/Pulse",
    "~/Library/Logs/Pulse",
    "~/Library/Preferences/com.hirofumi.pulse.plist",
  ]
end
