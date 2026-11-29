cask "vrcx@nightly" do
  arch arm: "arm64", intel: "x64"

  version "2026-11-29T11.43-f410386"
  sha256 arm:   "2526082083b187ec62cd2eb28a6320e92d4684815cfda91667cc715318ba36ed",
         intel: "f5424521e4a855c000ad662d752cf46c8283d952b2777c61ceca824164ada776"

  url "https://github.com/Natsumi-sama/VRCX/releases/download/#{version}/VRCX_#{version}_#{arch}.dmg"
  name "VRCX"
  desc "VRChat companion app"
  homepage "https://vrcx.app/"

  livecheck do
    url :url
    strategy :github_latest do |json, _regex|
      json["tag_name"]
    end
  end

  depends_on macos: :sonoma

  app "VRCX.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/VRCX.app"]
  end

  zap trash: [
    "~/Library/Application Support/VRCX",
    "~/Library/Preferences/app.vrcx.plist",
    "~/Library/Saved Application State/app.vrcx.savedState",
  ]
end
