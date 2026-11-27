class Minipg < Formula
  desc "PostgreSQL as one binary, with each database in a .pgdb directory"
  homepage "https://progrium.github.io/minipg/"
  version "0.3"
  license "MIT"

  # minipg ships no build for Intel Macs.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/progrium/minipg/releases/download/v0.3/minipg_0.3_macos_arm64.zip"
    sha256 "b5be2016a21ef3c332fcb089c35812443f4c2b991e91af5b868a889c407ae333"
  end

  on_linux do
    on_arm do
      url "https://github.com/progrium/minipg/releases/download/v0.3/minipg_0.3_linux_arm64.zip"
      sha256 "6f2e60ddae53cd440e574bff5c5ef4f438c498d3cac261739e8161b8adc15b69"
    end
    on_intel do
      url "https://github.com/progrium/minipg/releases/download/v0.3/minipg_0.3_linux_amd64.zip"
      sha256 "e0b7429a0144f6a1d6ef0b3f58541d8e0818ce0ca60417efdf7bb4541e794faa"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    # Keep the binary as it is. The macOS build is signed with the
    # hypervisor entitlement, and a changed file loses the signature.
    bin.install "minipg"
  end

  def caveats
    <<~EOS
      The first run unpacks a Postgres root of about 90 MB into the cache.
      On Linux without /dev/kvm, minipg needs Linux 5.11 or later.
      On Linux arm64, minipg needs read and write access to /dev/kvm.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/minipg --version")

    ENV["MINIPG_IDLE"] = "5"
    system bin/"minipg", "init", testpath/"t.pgdb"
    assert_match "42", shell_output("#{bin}/minipg #{testpath}/t.pgdb 'select 40 + 2'")
  ensure
    system bin/"minipg", "stop", testpath/"t.pgdb" if (testpath/"t.pgdb").exist?
  end
end
