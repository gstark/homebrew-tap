cask "autoweb" do
  version "0.1.0-202612091726"
  sha256 "22f7557469c0d45588a39d477f51696f83e1500e6646c64b06467043d7b326e7"

  url "https://github.com/gstark/autoweb/releases/download/v#{version}/Autoweb-#{version}-arm64.dmg"
  name "Autoweb"
  desc "Chromium browser for coding agents on macOS"
  homepage "https://github.com/gstark/autoweb"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Autoweb.app"
  binary "#{appdir}/Autoweb.app/Contents/Helpers/autoweb"

  # The build is ad-hoc signed and not notarized, so remove the quarantine flag to let it open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Autoweb.app"]
  end

  uninstall quit: "com.gstark.autoweb"
end
