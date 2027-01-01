class CanOpener < Formula
  desc "Rebuild the tools you use as software you own"
  homepage "https://canopener.omni.dev"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.2.0/can-opener-aarch64-apple-darwin.tar.gz"
      sha256 "feb2849c81eb4e620d4fbc424bbfec5736bb2b8301b90f2027219c2f39cbd6fc"
    end
    on_intel do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.2.0/can-opener-x86_64-apple-darwin.tar.gz"
      sha256 "09476487f8f54d5f6f5406ba7e0e37dfa6087bf96c68c09413f1251796b4a2fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.2.0/can-opener-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "489ba2c18ed03e8160d561eb2fb9acc2f998de26b0b8b81401b25589807344d1"
    end
    on_intel do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.2.0/can-opener-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "63c25b04b9a6a41ea4e8490e8b59fa2a51b9c6b7e6ac25c8f4f88ba68df51ff6"
    end
  end

  def install
    bin.install "can"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/can --version")
  end
end
