cask "elio" do
  arch arm: "arm64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "cb5874e8eb1aa0b3d7961e1a700d733b11bff015508be9599b9fa564350a472f",
         intel: "674d074e919b213f38c5079e92d53bedcbb1b89f2577bfbffc5f765403d6f378"

  url "https://github.com/localtonet/elio/releases/download/v#{version}/elio-osx-#{arch}.zip"
  name "Elio"
  desc "Terminal and SSH client"
  homepage "https://elio.sh"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Elio.app"
end
