class CanOpener < Formula
  desc "Turn closed source into open source"
  homepage "https://canopener.omni.dev"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.2.0/can-opener-aarch64-apple-darwin.tar.gz"
      sha256 "4c5f645640b387d5587def97ef9372fb839340a91fb7cec5d7d52796896253f4"
    end
    on_intel do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.2.0/can-opener-x86_64-apple-darwin.tar.gz"
      sha256 "9b2cf2259a61dd42fae500ea551a7fec1f138dce07abd35fee47b032e8b9f062"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.2.0/can-opener-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3a565095275cbbb9f1a058b0a5462a0c704d34328003002a121241e0dfd6871a"
    end
    on_intel do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.2.0/can-opener-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c10f67ae02127465d605ff38251083775ba5c416d5fc2d421a15db67a810702c"
    end
  end

  def install
    bin.install "can"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/can --version")
  end
end
