class Beacon < Formula
  desc "Voice and messaging gateway for AI assistants"
  homepage "https://beacon.omni.dev"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/beacon/releases/download/v0.2.1/beacon-aarch64-apple-darwin.tar.gz"
      sha256 "2f236b2381be63dec7703956e0c5715d194b039a416d5bc5455a33acbdebaff8"
    end
    on_intel do
      url "https://github.com/omnidotdev/beacon/releases/download/v0.2.1/beacon-x86_64-apple-darwin.tar.gz"
      sha256 "dab7b0f21cdf7c6a6b1e6510adfbf66787257a6de4dc4804e479ef9448e9e3a9"
    end
  end

  on_linux do
    depends_on "alsa-lib"
    depends_on "openssl@3"

    on_arm do
      url "https://github.com/omnidotdev/beacon/releases/download/v0.2.1/beacon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1cd833ee15d4872a346fcc029a9c6179c8a092c7480fd5ea45ea0e7778c57b3"
    end
    on_intel do
      url "https://github.com/omnidotdev/beacon/releases/download/v0.2.1/beacon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0261364d5ca4dc6955183abbc9ec8eb8f1118236e3b8424703a0450992b943d5"
    end
  end

  def install
    bin.install "beacon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beacon --version")
  end
end
