cask "notfinder" do
  version "0.1.27"
  sha256 "3d5d555742db96dec900c37dd340ccdd46a0a6c8d6c9e291b832ca295c3cd50a"

  url "https://github.com/PendelinP/NotFinder/releases/download/v#{version}/NotFinder-#{version}.dmg"
  name "NotFinder"
  desc "File manager for people who miss Windows Explorer"
  homepage "https://notfinder.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "NotFinder.app"

  uninstall quit: "io.github.pendelinp.notfinder"

  zap trash: [
    "~/Library/Application Support/NotFinder",
    "~/Library/Preferences/io.github.pendelinp.notfinder.plist",
  ]
end
