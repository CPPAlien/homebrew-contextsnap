cask "contextsnap" do
  version "0.1.1"
  sha256 "562fc121b4ecaf7d22c89dad5a3eb04aedb7a304eef40be07a856807545b4b83"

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
