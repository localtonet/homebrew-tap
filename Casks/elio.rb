cask "elio" do
  arch arm: "arm64", intel: "x64"

  version "0.2.5"
  sha256 arm:   "7551b46e328a98d838f23faf290bfd0455d59cb1e0c77731c85287f55c0652e0",
         intel: "d38fa56d068f7ea6fdcde3274a62af5e34e2f0d6715d73b9e979566fee4e4548"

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
