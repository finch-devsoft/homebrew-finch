cask "finch-cup-of-java" do
  version "1.1.0"

  on_arm do
    sha256 :no_check
    url "https://github.com/finch-devsoft/finch-code/releases/download/v#{version}/finch-cup-of-java-#{version}-mac-arm64.dmg"
  end
  on_intel do
    sha256 :no_check
    url "https://github.com/finch-devsoft/finch-code/releases/download/v#{version}/finch-cup-of-java-#{version}-mac-x64.dmg"
  end

  name "Finch Cup of Java"
  desc "Fresh-brewed Java IDE."
  homepage "https://finchcode.surge.sh"

  depends_on macos: ">= :monterey"

  app "Finch Cup of Java.app"
end
