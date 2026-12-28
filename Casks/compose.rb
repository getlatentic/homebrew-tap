cask "compose" do
  arch arm: "aarch64", intel: "universal"

  version "0.0.1-alpha.28"
  sha256 arm:   "b3a32f3865ab4dc3dd1115b6715c25aa6d9cd91a7a7ec9a47c4b47c68ecda342",
         intel: "72a51d6d3534eb66f596ccad334120cde25b38ccbac5363dc2695d732106a856"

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
  binary "#{appdir}/Compose.app/Contents/MacOS/compose"

  zap trash: [
    "~/Library/Application Support/ai.latentic.compose",
    "~/Library/Caches/ai.latentic.compose",
    "~/Library/WebKit/ai.latentic.compose",
    "~/Library/Preferences/ai.latentic.compose.plist",
    "~/Library/Saved Application State/ai.latentic.compose.savedState",
  ]
end
