class Kiln < Formula
  desc "Zero-config source-to-image container builder"
  homepage "https://kiln.omni.dev"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/kiln/releases/download/v0.2.1/kiln-aarch64-apple-darwin.tar.gz"
      sha256 "a1bed61a45751873baaa8a663f966e56fa4415328163edd0f2037c5a89dc1cae"
    end
    on_intel do
      url "https://github.com/omnidotdev/kiln/releases/download/v0.2.1/kiln-x86_64-apple-darwin.tar.gz"
      sha256 "94334b3089332af05b380d4f23fbfb20bad7085dbe13e6571f999070f368b1f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/kiln/releases/download/v0.2.1/kiln-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4fa5a85ee906b87e42f4d116b51ce43cd0fca0a5f69194152123414eeb6c65af"
    end
    on_intel do
      url "https://github.com/omnidotdev/kiln/releases/download/v0.2.1/kiln-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "354e3df1e15ff07867622abf27d98814c039b29ef296a19be1887f5d7cdf9d4e"
    end
  end

  def install
    bin.install "kiln"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kiln --version")
  end
end
