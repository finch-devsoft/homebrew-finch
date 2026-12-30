cask "finch-database" do
  version "1.1.0"
  sha256 :no_check

  on_arm do
    url "https://github.com/finch-devsoft/finch-code/releases/download/v#{version}/finch-database-#{version}-mac-arm64.dmg"
  end
  on_intel do
    url "https://github.com/finch-devsoft/finch-code/releases/download/v#{version}/finch-database-#{version}-mac-x64.dmg"
  end

  name "Finch Database"
  desc "PostgreSQL, SQL, JSON, and data files."
  homepage "https://finchcode.surge.sh"

  depends_on macos: ">= :monterey"

  app "Finch Database.app"
end
