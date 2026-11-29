cask "vrcx@nightly" do
  arch arm: "arm64", intel: "x64"

  version "2026-11-29T22.11-57d0d79"
  sha256 arm:   "9ce0930062baf00a7a4501b5eebe98f3b36ac85bfc635886e6ff9f1675662046",
         intel: "3f366bac210027b0d5c63631c05b9648ac2996e4b4a4e38387e945028e9d1ef1"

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
