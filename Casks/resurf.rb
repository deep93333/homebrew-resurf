cask "resurf" do
  version "2.17.2,148"
  sha256 "936581ccf2c3a040352e6323c194916ebc370f8d6f7a741b686244cbe8d5f76b"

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
