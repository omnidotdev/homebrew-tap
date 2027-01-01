class CanOpener < Formula
  desc "Open source anything"
  homepage "https://canopener.omni.dev"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.2.1/can-opener-aarch64-apple-darwin.tar.gz"
      sha256 "d776cb2b60a389fdf4c2d1d771dbbbf5cd071f4cca8acba91e1b3c6e3d1b0f4e"
    end
    on_intel do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.2.1/can-opener-x86_64-apple-darwin.tar.gz"
      sha256 "4b0d3b69703ecaa4364cd2a77044281781cd7ed55b724de7f08b0790cfbc73e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.2.1/can-opener-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "39ead940b4f6f47c8f6e0e0cfabaed4bd144c0876560cc7032514e6b8fefca8e"
    end
    on_intel do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.2.1/can-opener-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2db4b52b1cbe56b64cf2beb4be394e61bcac4d7a45b35183bd4b183d03009bbd"
    end
  end

  def install
    bin.install "can"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/can --version")
  end
end
