cask "reel" do
  version "0.2.0-202612221522"
  sha256 "ba63f590b7b6c4d662ca2b641e977042c8c9f6209c8c95ec4f13a14e19185ec2"

  url "https://github.com/gstark/reel/releases/download/v#{version}/Reel-#{version}.zip"
  name "Reel"
  desc "Minimal video player built on libmpv"
  homepage "https://github.com/gstark/reel"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Reel.app"

  # The build is ad-hoc signed and not notarized, so remove the quarantine flag to let it open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Reel.app"]
  end

  uninstall quit: "com.gstark.Reel"
end
