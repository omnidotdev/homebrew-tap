class CreatorCli < Formula
  desc "Omni Creator CLI: AI generation from the command line"
  homepage "https://omni-creator.omni.dev"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/creator-cli/releases/download/v0.2.0/omni-creator-aarch64-apple-darwin.tar.gz"
      sha256 ""
    end
    on_intel do
      url "https://github.com/omnidotdev/creator-cli/releases/download/v0.2.0/omni-creator-x86_64-apple-darwin.tar.gz"
      sha256 ""
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/creator-cli/releases/download/v0.2.0/omni-creator-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e4dd1baaae2b41054cf886d62a30b1df0655479e4995fd675ab3721deaf75dd"
    end
    on_intel do
      url "https://github.com/omnidotdev/creator-cli/releases/download/v0.2.0/omni-creator-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc74521dbb8be27a3801ca0147f487562ce8a8d905b722e36ecc918e2f8db461"
    end
  end

  def install
    bin.install "omni-creator"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omni-creator --version")
  end
end
