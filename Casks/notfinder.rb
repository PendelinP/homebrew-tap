cask "notfinder" do
  version "0.1.34"
  sha256 "497131392fac20e88b7d729ca65683be1696a20db0f37e7f70568316356e485b"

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
