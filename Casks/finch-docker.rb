cask "finch-docker" do
  version "1.1.0"
  sha256 :no_check

  on_arm do
    url "https://github.com/finch-devsoft/finch-code/releases/download/v#{version}/finch-docker-#{version}-mac-arm64.dmg"
  end
  on_intel do
    url "https://github.com/finch-devsoft/finch-code/releases/download/v#{version}/finch-docker-#{version}-mac-x64.dmg"
  end

  name "Finch Docker Support IDE"
  desc "Containers, Compose, and remote dev."
  homepage "https://finchcode.surge.sh"

  depends_on macos: ">= :monterey"

  app "Finch Docker Support IDE.app"
end
