cask "rex" do
  version "1.0.0,2275"
  sha256 "c34b74e98ccdbeb318945534f23cb49330d9a45a3ec4d7e5d71f5db12479ab62"

  url "https://blob.superlogical.com/public/rex-app/stable-arm64/Rex-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Rex"
  desc "Terminal"
  homepage "https://superlogical.com/rex"

  livecheck do
    url "https://blob.superlogical.com/public/rex-app/stable-arm64/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Rex.app"
end
