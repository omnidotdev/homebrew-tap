class Synapse < Formula
  desc "AI model router and gateway"
  homepage "https://synapse.omni.dev"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/synapse/releases/download/v0.2.3/synapse-aarch64-apple-darwin.tar.gz"
      sha256 "a5a7d258fd1d0a00b7910fc663c2d3d16c041c1c8caf2fdcde4d8d8452c1e324"
    end
    on_intel do
      url "https://github.com/omnidotdev/synapse/releases/download/v0.2.3/synapse-x86_64-apple-darwin.tar.gz"
      sha256 "d13abebdb40b8c9ca7fe44ce760b4b2409769fe9c16fa99b37e8d8e0d787e7c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/synapse/releases/download/v0.2.3/synapse-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b1d732b66833dbb98d838decb72b0981df0a38fc4f1e420ae8175fc9406ba7c"
    end
    on_intel do
      url "https://github.com/omnidotdev/synapse/releases/download/v0.2.3/synapse-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5f75407f595f03e42de6de2e8e0cf2550458abd701d1a7cbdbead0c6ec36aba"
    end
  end

  def install
    bin.install "synapse"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/synapse --version")
  end
end
