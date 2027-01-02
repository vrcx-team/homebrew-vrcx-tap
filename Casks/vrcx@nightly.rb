cask "vrcx@nightly" do
  arch arm: "arm64", intel: "x64"

  version "2027-01-02T13.27-d5c79af"
  sha256 arm:   "e5b9b5466b82742faeaf15a0787f63392e386828a9fdd70a74eea9d3a40f0574",
         intel: "9ca58ccb319198287c2a832b87a8980f88586a44362335c138762ef2250aa417"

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
