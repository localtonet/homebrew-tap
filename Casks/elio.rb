cask "elio" do
  arch arm: "arm64", intel: "x64"

  version "0.5.3"
  sha256 arm:   "b27a2802774493865a2c96b87d31750b5404cfdccaa8bac6cde089129fb826c5",
         intel: "304b5e9f4b17a3dd63b008c153899691df16be8d69f0ba81eaf6194073ed20a1"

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
