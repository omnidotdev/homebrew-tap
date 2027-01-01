class CanOpener < Formula
  desc "Open source anything"
  homepage "https://canopener.omni.dev"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.3.0/can-opener-aarch64-apple-darwin.tar.gz"
      sha256 "3ce70daef3bb5f0db09c3ae1afbb18bb7fa31f7a4ee6c63f116d6d0ae2ce1c00"
    end
    on_intel do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.3.0/can-opener-x86_64-apple-darwin.tar.gz"
      sha256 "e699fd06011d694f0456e9b9e040c852c61e0f140644779276d7b72275370d1d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.3.0/can-opener-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06782ff78b32ff573ea243c306ae33767a0a590ffea2803c3952ae8de01a56d0"
    end
    on_intel do
      url "https://github.com/omnidotdev/can-opener/releases/download/v0.3.0/can-opener-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d326db448f50922f660dfa58a1a932503039d67f858790f4996947ea3e676248"
    end
  end

  def install
    bin.install "can"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/can --version")
  end
end
