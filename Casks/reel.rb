cask "reel" do
  version "0.1.0-202612221444"
  sha256 "96725948dee21766a3d64e4b46005040700fd3a064509ee59c41129ba9a8dd2c"

  url "https://github.com/gstark/reel/releases/download/v#{version}/Reel-#{version}.zip"
  name "Reel"
  desc "Minimal video player built on libmpv"
  homepage "https://github.com/gstark/reel"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Reel.app"

  # The build is ad-hoc signed and not notarized, so remove the quarantine flag to let it open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Reel.app"]
  end

  uninstall quit: "com.gstark.Reel"
end
