cask "elio" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "8013c43e51c424b0c80c20e7f477eaefec1aa087d05d7bdb054f9948d6c9517b",
         intel: "2948560efafd0f8a7db00f0481f9be21cf7a40307ce2a8e3856936fd10f7b204"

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
