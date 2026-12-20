class Fractal < Formula
  desc "CLI for Fractal, the Omni deployment platform"
  homepage "https://fractal.omni.dev"
  version "0.1.0.19"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v19/fractal-darwin-arm64"
      sha256 "a72e9b0c70755b229c60c1a250bce4f6c4a3d3e80d0e0096d7e30e159c496dbf"
    end
    on_intel do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v19/fractal-darwin-amd64"
      sha256 "215b2601a0834d0cd98b71f937296f1d678846aec51366e69ec1036961e222da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v19/fractal-linux-arm64"
      sha256 "c6e0ab12efafd3403b4e1cbce77d67cfdaab59d3923ac97f5f9b42c956c490f4"
    end
    on_intel do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v19/fractal-linux-amd64"
      sha256 "c925b4b99b7eea07aeb740b14ecd07105a49f0e814a6de7b35b7cda330cba774"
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
