class Fractal < Formula
  desc "CLI for Fractal, the Omni deployment platform"
  homepage "https://fractal.omni.dev"
  version "0.1.0.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v18/fractal-darwin-arm64"
      sha256 "37cac06fefcb8f64dcc4568204b11cf3281641a17ee84719e1a39ee0bc2fdf61"
    end
    on_intel do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v18/fractal-darwin-amd64"
      sha256 "2d7fc54592189c22a07e10b263cb2c8aebe05cd7267b8d20f07c065366a1d441"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v18/fractal-linux-arm64"
      sha256 "769b8dacc8393a311fed1d6ff43ad7d396344fda5398253bd61a6c953b23c241"
    end
    on_intel do
      url "https://github.com/omnidotdev/fractal-cli/releases/download/cli-v18/fractal-linux-amd64"
      sha256 "da018500a24352d5f4a1886dc8adfa5f0add9a35adc76b978d8385a7ddb9619f"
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
