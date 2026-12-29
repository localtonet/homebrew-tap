cask "elio" do
  arch arm: "arm64", intel: "x64"

  version "0.5.5"
  sha256 arm:   "4ce27be7edb77e04271bfbc56ebae0c9d2577a156f3be53aa5f8943b2c4fa7cd",
         intel: "1c01eb49c30d2ba9944b2942eb5aae8e53dc81a882504d3f90e2633e3f6db2cc"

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
