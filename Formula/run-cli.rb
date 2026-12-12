class RunCli < Formula
  desc "Self-hosting made simple"
  homepage "https://run.omni.dev"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/run-cli/releases/download/v0.2.0/run-aarch64-apple-darwin.tar.gz"
      sha256 "0b376933ddee1b32196fe3d92b55032ec36d9c5f823cc13ca96af0186c7b4b83"
    end
    on_intel do
      url "https://github.com/omnidotdev/run-cli/releases/download/v0.2.0/run-x86_64-apple-darwin.tar.gz"
      sha256 "407975f644d3cfcc05f3525348539c824cb30e0359a1af0575673c737084d493"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/run-cli/releases/download/v0.2.0/run-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "32705b36e2e1817db21824c1f65c0919d15676daf355240e7dd92d2d599d1202"
    end
    on_intel do
      url "https://github.com/omnidotdev/run-cli/releases/download/v0.2.0/run-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f2ebbe9c9670684e5ede7944925c233890db920c0e9b89e5367986172df1668e"
    end
  end

  def install
    bin.install "run"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/run --version")
  end
end
