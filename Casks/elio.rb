cask "elio" do
  arch arm: "arm64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "8a42e690435d389d586a7421b15cfc297f0db57d5b7a1c6910f0c67f7d6d2917",
         intel: "51fb59ac32ad890d1360c2faba4a034dc769caf72342b92c9b1de4a9f0080410"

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
