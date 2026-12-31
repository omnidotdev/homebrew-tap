class Synapse < Formula
  desc "AI model router and gateway"
  homepage "https://synapse.omni.dev"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/synapse/releases/download/v0.2.2/synapse-aarch64-apple-darwin.tar.gz"
      sha256 "1ade3faf40d53c27bd056663f5576e3c525edf4d5653261e4d00d11cc0163f6c"
    end
    on_intel do
      url "https://github.com/omnidotdev/synapse/releases/download/v0.2.2/synapse-x86_64-apple-darwin.tar.gz"
      sha256 "33450e4546811c09012db4cc58249c849dea1b13f5a5c395d085a9c5a9ab3a5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/synapse/releases/download/v0.2.2/synapse-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57805dabf3a6a8e32d183b9b2f255a3b02d7a6cd1f51a2ae4d3fe9ee905690b6"
    end
    on_intel do
      url "https://github.com/omnidotdev/synapse/releases/download/v0.2.2/synapse-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f01be7484822f959020d90662c94f4cfd791d24aa788df3a4f88c6f2457abf9a"
    end
  end

  def install
    bin.install "synapse"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/synapse --version")
  end
end
