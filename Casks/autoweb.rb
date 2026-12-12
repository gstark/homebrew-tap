cask "autoweb" do
  version "0.1.0-202612120357"
  sha256 "c925fb2ab980dfbaba842d043c807333f947383e8465242373f7130ce21b3b54"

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
