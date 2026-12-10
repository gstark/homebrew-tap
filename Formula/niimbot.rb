class Niimbot < Formula
  desc "Simple CLI tool to print text labels on a NiiMBOT D110 over Bluetooth"
  homepage "https://github.com/gstark/niimbot-cli"
  version "0.1.0"
  license "MIT"

  depends_on :macos
  depends_on "node"

  on_macos do
    on_arm do
      url "https://github.com/gstark/niimbot-cli/releases/download/v0.1.0/niimbot-v0.1.0-macos-arm64.tar.gz"
      sha256 "f2c504b7fcbe52d6460c1c60e023b7a16c322d4dbb91b29acebb9d41ac308163"
    end
    on_intel do
      url "https://github.com/gstark/niimbot-cli/releases/download/v0.1.0/niimbot-v0.1.0-macos-x86_64.tar.gz"
      sha256 "cf69a587221daab06f8b689e05849558bce5ce3c4c7fd2f97ea294ac59d8d6e6"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    libexec.install "src", "node_modules", "package.json"
    (bin/"niimbot").write <<~SH
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/src/cli.mjs" "$@"
    SH
  end

  def caveats
    <<~EOS
      Grant Bluetooth permission to your terminal app in:
        System Settings -> Privacy & Security -> Bluetooth

      Run `niimbot scan` to find your printer and `niimbot config --printer <NAME>` to save it.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/niimbot --version").strip
    output = shell_output("#{bin}/niimbot 'Hello World' --dry-run")
    assert_match "96x320px", output
  end
end
