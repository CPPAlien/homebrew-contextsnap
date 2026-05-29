cask "contextsnap" do
  version "0.1.2"
  sha256 "b31273fb06c4ee3c827aa03176688452b486bc057943e790e7357ae167f04f26"

  url "https://github.com/CPPAlien/ContextSnap/releases/download/v#{version}/ContextSnap-#{version}.dmg",
      verified: "github.com/CPPAlien/ContextSnap/"
  name "ContextSnap"
  desc "Screenshots that paste right, everywhere — built for Claude Code, Codex, Cursor"
  homepage "https://github.com/CPPAlien/ContextSnap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "ContextSnap.app"

  zap trash: [
    "~/Library/Preferences/app.contextsnap.ContextSnap.plist",
    "~/Library/Application Support/ContextSnap",
    "~/Library/Caches/app.contextsnap.ContextSnap",
    "~/Pictures/ContextSnap",
  ]
end
