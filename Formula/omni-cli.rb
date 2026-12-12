class OmniCli < Formula
  desc "Agentic CLI for the Omni ecosystem"
  homepage "https://cli.omni.dev"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/cli/releases/download/v0.7.0/omni-aarch64-apple-darwin.tar.gz"
      sha256 "a4f2e1aa5ba93749dc4218b73f6db866ea69ae9230bb82e98df0aab7c3f78db6"
    end
    on_intel do
      url "https://github.com/omnidotdev/cli/releases/download/v0.7.0/omni-x86_64-apple-darwin.tar.gz"
      sha256 "e870885d76bcd87c274bbfd92947f4ffe659e1bf8fb38632a84a6e3171e9721f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/cli/releases/download/v0.7.0/omni-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7bfb00d7ca19749897fde0142817d5ff29f42bc49f6b278fc4a5461fc740207d"
    end
    on_intel do
      url "https://github.com/omnidotdev/cli/releases/download/v0.7.0/omni-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ae0b0c5fdfd4fdaa1d760f4a1d706809e1cb0492566fac4f14d0c72581627b4"
    end
  end

  def install
    bin.install "omni"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omni --version")
  end
end
