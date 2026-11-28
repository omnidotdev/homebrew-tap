class Fractal < Formula
  desc "CLI for Fractal, the Omni deployment platform"
  homepage "https://fractal.omni.dev"
  version "0.1.0.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v17/fractal-darwin-arm64"
      sha256 "287b5961e7696491858c704d93d265f06b88825a36861970b66a0144f4fbfc53"
    end
    on_intel do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v17/fractal-darwin-amd64"
      sha256 "5f734a817a66632c7fc1fe870233da1f9c4d144cb759605ec80ef323cba5d6b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v17/fractal-linux-arm64"
      sha256 "dcf8e43545c4aff9dd3eabf8f230f48bf9209146aaf0e70133f872332e81fbbb"
    end
    on_intel do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v17/fractal-linux-amd64"
      sha256 "f6cb560157a0da3a2575d61b3ee8397712473d831db1b38287ab0bed0c508816"
    end
  end

  def install
    # Release assets are raw binaries named per platform
    bin.install Dir["fractal-*"].first => "fractal"
  end

  test do
    assert_match "build #{version.to_s.split(".").last}", shell_output("#{bin}/fractal --version")
  end
end
