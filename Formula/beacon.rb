class Beacon < Formula
  desc "Voice and messaging gateway for AI assistants"
  homepage "https://beacon.omni.dev"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/beacon/releases/download/v0.2.2/beacon-aarch64-apple-darwin.tar.gz"
      sha256 "7d02268f26a01ac59844bf1568c8ff4a605b1ccbe4c659663e911f88ae057726"
    end
    on_intel do
      url "https://github.com/omnidotdev/beacon/releases/download/v0.2.2/beacon-x86_64-apple-darwin.tar.gz"
      sha256 "417855b14d876847950aaffbe72c77e203c5b7312c8c4684d4760a76f3ef002f"
    end
  end

  on_linux do
    depends_on "patchelf" => :build
    depends_on "alsa-lib"
    depends_on "openssl@3"

    on_arm do
      url "https://github.com/omnidotdev/beacon/releases/download/v0.2.2/beacon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea2c43f9e7ef572fbe8a211503af91070f8de8ed257990090f9d4e8693e04eb3"
    end
    on_intel do
      url "https://github.com/omnidotdev/beacon/releases/download/v0.2.2/beacon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f6c33b7efd2838fe241a3ffc97810e483e9b7e2dfb7427b982465d6c60c8816"
    end
  end

  def install
    bin.install "beacon"
    # Point the prebuilt binary at the libraries Homebrew installed
    system "patchelf", "--set-rpath", HOMEBREW_PREFIX/"lib", bin/"beacon" if OS.linux?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beacon --version")
  end
end
