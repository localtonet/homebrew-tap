cask "elio" do
  arch arm: "arm64", intel: "x64"

  version "0.5.2"
  sha256 arm:   "c95a0ff95477dfbc0f88d2212a269c06a85d4ab9ab9cb95b1310157a2ea302aa",
         intel: "84d1fa932591d2e8392012f90ae54a5f2639242bce5d5e811f7d18354914e1da"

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
