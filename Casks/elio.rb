cask "elio" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "74c03d3e612dd9c3b91e1ae52c947a72f4a67adce700f02fe9d221c648d937bc",
         intel: "3d9aefafaf544abe88205590a54992b3036aabe1e2937fcdd8b2d86c60805173"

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
