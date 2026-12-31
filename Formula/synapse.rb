class Synapse < Formula
  desc "AI model router and gateway"
  homepage "https://synapse.omni.dev"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/synapse/releases/download/v0.2.1/synapse-aarch64-apple-darwin.tar.gz"
      sha256 "39688db2b654b323c8d63b0be076da858de49b576ae8028415a4328e325bfa96"
    end
    on_intel do
      url "https://github.com/omnidotdev/synapse/releases/download/v0.2.1/synapse-x86_64-apple-darwin.tar.gz"
      sha256 "b8afecdf4faa751bd884d708fb218974f4460c53c7522d5fb9c3dadfa2179504"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/synapse/releases/download/v0.2.1/synapse-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "180c25962d642ddca7e2f4a3d271a5ef916938276661553469327d8fe1ccf748"
    end
    on_intel do
      url "https://github.com/omnidotdev/synapse/releases/download/v0.2.1/synapse-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "776b91143b2d4ef6b8b9acd58467254caa6ecfbc717fb75db0208643723b2060"
    end
  end

  def install
    bin.install "synapse"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/synapse --version")
  end
end
