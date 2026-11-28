class Fractal < Formula
  desc "CLI for Fractal, the Omni deployment platform"
  homepage "https://fractal.omni.dev"
  version "0.1.0.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v16/fractal-darwin-arm64"
      sha256 "9d56ed1523fc124dccfc29818b99384eb79f925261191f95745bc88ef939c53f"
    end
    on_intel do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v16/fractal-darwin-amd64"
      sha256 "6c6ec25c2909174652d9bcb93d4aca2f60cdb309685b511eccdca9125047316b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v16/fractal-linux-arm64"
      sha256 "d829c6b75acd38be0f22e22cfae19a2e9cbcf339b348a04a61149fa36f77ce72"
    end
    on_intel do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v16/fractal-linux-amd64"
      sha256 "569a1757e38c6f53eab7762e267c72ed83fcbcc5ba5202ec87a8601d8c61f924"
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
