cask "finch-rustygo" do
  version "1.1.0"

  on_arm do
    sha256 :no_check
    url "https://github.com/finch-devsoft/finch-code/releases/download/v#{version}/finch-rustygo-#{version}-mac-arm64.dmg"
  end
  on_intel do
    sha256 :no_check
    url "https://github.com/finch-devsoft/finch-code/releases/download/v#{version}/finch-rustygo-#{version}-mac-x64.dmg"
  end

  name "Finch Rustygo"
  desc "Systems speed for Rust and Go."
  homepage "https://finchcode.surge.sh"

  depends_on macos: ">= :monterey"

  app "Finch Rustygo.app"
end
