cask "vrcx@nightly" do
  arch arm: "arm64", intel: "x64"

  version "2027-01-01T02.50-3b1999f"
  sha256 arm:   "bf560b840aca73f3fc22b2860419dfeb10395c15de045d5ad0af9f59b26221cb",
         intel: "f5ab0b4d61efd71ba7c62754e9849fbfb0ec919cedb18e217b1a7dd6a8e18d29"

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
