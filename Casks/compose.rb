cask "compose" do
  arch arm: "aarch64", intel: "universal"

  version "0.0.1-alpha.26"
  sha256 arm:   "eb7aeea1ae624f26bb37d5e30aad9bcf145d4599ca657a6c868cdf71f3eafae3",
         intel: "519c03ab6bc986b7814e9ddbb774429b354fc64ed8d3765861f7141708aee50f"

  url "https://github.com/getlatentic/compose/releases/download/v#{version}/Compose_#{version}_#{arch}.dmg"
  name "Compose"
  desc "Local-first AI Markdown editor — agents edit your documents with review and undo"
  homepage "https://github.com/getlatentic/compose"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself (Tauri updater); brew shouldn't flag it outdated.
  auto_updates true

  app "Compose.app"

  zap trash: [
    "~/Library/Application Support/ai.latentic.compose",
    "~/Library/Caches/ai.latentic.compose",
    "~/Library/WebKit/ai.latentic.compose",
    "~/Library/Preferences/ai.latentic.compose.plist",
    "~/Library/Saved Application State/ai.latentic.compose.savedState",
  ]
end
