cask "elio" do
  arch arm: "arm64", intel: "x64"

  version "0.5.1"
  sha256 arm:   "b4570bd74680157ea0fa26beb10fc7b94265b001a85d63eb8b98f9e4ce623e24",
         intel: "254381b1e455cbe034d9688f936b77d89585e7764e3cc2421224de63279ebbee"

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
