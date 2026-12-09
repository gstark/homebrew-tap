cask "autoweb" do
  version "0.1.0-202612091856"
  sha256 "ab2d5255eba9e4c75a1917673df27a5e4da49e20770b76a7885d009d9b3344f3"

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
