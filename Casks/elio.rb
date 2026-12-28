cask "elio" do
  arch arm: "arm64", intel: "x64"

  version "0.5.4"
  sha256 arm:   "010fd950bb9f10288ec5fef25440a33d2d61efd2884c3b62080f65db530d749c",
         intel: "a25659aa82279b4b6507339602cee0d6c459e05f6940171c11948bd5ca62fee1"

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
