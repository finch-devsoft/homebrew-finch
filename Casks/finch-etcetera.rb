cask "finch-etcetera" do
  version "1.1.0"
  sha256 :no_check

  on_arm do
    url "https://github.com/finch-devsoft/finch-code/releases/download/v#{version}/finch-etcetera-#{version}-mac-arm64.dmg"
  end
  on_intel do
    url "https://github.com/finch-devsoft/finch-code/releases/download/v#{version}/finch-etcetera-#{version}-mac-x64.dmg"
  end

  name "Finch Etcetera"
  desc "Ruby, Kotlin, Swift, and dozens more."
  homepage "https://finchcode.surge.sh"

  depends_on macos: ">= :monterey"

  app "Finch Etcetera.app"
end
