cask "elio" do
  arch arm: "arm64", intel: "x64"

  version "0.2.3"
  sha256 arm:   "91d3fe59f771378b6538b84ec8e670f854b4daf8c317d949dbbc967a375e7271",
         intel: "c5013b1187e1d2a1829ced0055ebaa9b24b29e1a94e063beb571b01ef5b044f2"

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
