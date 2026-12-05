cask "vrcx@nightly" do
  arch arm: "arm64", intel: "x64"

  version "2026-12-05T14.58-8a2e413"
  sha256 arm:   "974be9fd9d56e3aec267f2e8aa3440d324d591b846aca200452a50ef322ff5e6",
         intel: "250c21365d11fa7a3952a1425ea9bd4fcfab11b8911c2b7a7538d5330ae56c1c"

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
