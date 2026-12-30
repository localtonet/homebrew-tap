cask "elio" do
  arch arm: "arm64", intel: "x64"

  version "0.6.0"
  sha256 arm:   "c3f4639e7957542c873bd9ea96e7500f9b7099dcc35b9ca13a54a6027ae3e8ef",
         intel: "0c667346399e2ae9b5bfa8a4a5192996cd9aaaa961a5b7d31ad714b480d09ab2"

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
