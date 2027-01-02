class CanOpener < Formula
  desc "Open source anything"
  homepage "https://canopener.omni.dev"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.4.0/can-opener-aarch64-apple-darwin.tar.gz"
      sha256 "8513c6248831265981fdfdc37fdde5b7831840fdb1335c6dddb210d22625a59b"
    end
    on_intel do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.4.0/can-opener-x86_64-apple-darwin.tar.gz"
      sha256 "98cf6c6399494734b694e7df35702517737ad87a0aaf440bc933e3d4f63eb8ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.4.0/can-opener-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b84292ebda8f3d9992b3d29c78b218f98e9a35fc1b559715ad4e830af74c842c"
    end
    on_intel do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.4.0/can-opener-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "56cd5ce2b3d60e0e2c9203f932b4bf3bdae0b5159c6add18531866b2c89df294"
    end
  end

  def install
    bin.install "can"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/can --version")
  end
end
