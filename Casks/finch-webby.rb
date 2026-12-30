cask "finch-webby" do
  version "1.1.0"

  on_arm do
    sha256 :no_check
    url "https://github.com/finch-devsoft/finch-code/releases/download/v#{version}/finch-webby-#{version}-mac-arm64.dmg"
  end
  on_intel do
    sha256 :no_check
    url "https://github.com/finch-devsoft/finch-code/releases/download/v#{version}/finch-webby-#{version}-mac-x64.dmg"
  end

  name "Finch Webby"
  desc "Beautiful markup & styles."
  homepage "https://finchcode.surge.sh"

  depends_on macos: ">= :monterey"

  app "Finch Webby.app"
end
