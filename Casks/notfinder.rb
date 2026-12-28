cask "notfinder" do
  version "0.1.31"
  sha256 "217671e960ab2771e8f01a8b47b81b24b852f81fd12ff2b589d73bd6a6d08f93"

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
