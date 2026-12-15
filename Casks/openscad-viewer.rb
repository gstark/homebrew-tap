cask "openscad-viewer" do
  version "1.0-202612151607"
  sha256 "2e19fe2aa440cfe579deeea5f90fbf89427d15d8e14ae2c8cad790e2beba6afd"

  url "https://github.com/gstark/openscad-viewer/releases/download/v#{version}/OpenSCAD-Viewer-#{version}-arm64.zip"
  name "OpenSCAD Viewer"
  desc "Native viewer for OpenSCAD models and STL meshes"
  homepage "https://github.com/gstark/openscad-viewer"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "OpenSCAD Viewer.app"

  uninstall quit: "local.openscad.viewer"

  caveats <<~EOS
    Install OpenSCAD separately to view .scad files. STL files open directly.
  EOS
end
