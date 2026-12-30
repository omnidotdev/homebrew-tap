class Kiln < Formula
  desc "Zero-config source-to-image container builder"
  homepage "https://kiln.omni.dev"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/kiln/releases/download/v0.2.2/kiln-aarch64-apple-darwin.tar.gz"
      sha256 "2d6260cc1b487d8ab9fd8f639e865b5bdbabb3f31f717f34b252831acb960a31"
    end
    on_intel do
      url "https://github.com/omnidotdev/kiln/releases/download/v0.2.2/kiln-x86_64-apple-darwin.tar.gz"
      sha256 "3ddfdd3d021b5ccda8dd1dd72f940d20bb21516d1034574936cabee78bd21b75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/kiln/releases/download/v0.2.2/kiln-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6acd321d8036733935b51795c47abad4a5ffa777043117b2c002b3251e6c37b8"
    end
    on_intel do
      url "https://github.com/omnidotdev/kiln/releases/download/v0.2.2/kiln-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9db7568fcf6b6b821d3e2434a1a88fb214f6b3933b991f1396857d8eb930cc09"
    end
  end

  def install
    bin.install "kiln"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kiln --version")
  end
end
