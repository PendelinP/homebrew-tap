cask "notfinder" do
  version "0.1.30"
  sha256 "09d48c1b4b9b8edd26126303a5bd0cb20e24b7351910e36f92fc063a192b49dc"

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
