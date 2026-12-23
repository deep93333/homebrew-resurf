cask "resurf" do
  version "2.17.1,147"
  sha256 "84c72515b81d0b2e6d9b66befe4070428c8c71c8edb5ff2a50e3b3664043b1e8"

  url "https://resurf-native.s3.us-east-1.amazonaws.com/downloads/Resurf-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Resurf"
  desc "Personal library for notes, links, images, and files"
  homepage "https://resurf.so/"

  livecheck do
    url "https://resurf-native.s3.us-east-1.amazonaws.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Resurf.app"
  binary "#{appdir}/Resurf.app/Contents/Helpers/resurf"

  zap trash: [
    "~/Library/Caches/so.resurf.app.mac",
    "~/Library/Preferences/so.resurf.app.mac.plist",
    "~/Library/Saved Application State/so.resurf.app.mac.savedState",
  ]
end
