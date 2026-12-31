class Beacon < Formula
  desc "Voice and messaging gateway for AI assistants"
  homepage "https://beacon.omni.dev"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/beacon/releases/download/v0.3.0/beacon-aarch64-apple-darwin.tar.gz"
      sha256 "cc79cdd97c3ecb5aa1687f8c1673677280b2b467531d0477f7eeef75d2a9e821"
    end
    on_intel do
      url "https://github.com/omnidotdev/beacon/releases/download/v0.3.0/beacon-x86_64-apple-darwin.tar.gz"
      sha256 "37952424fefac00961fd920094a231a043079750e69ceefba8a2becb45fd0324"
    end
  end

  on_linux do
    depends_on "patchelf" => :build
    depends_on "alsa-lib"
    depends_on "openssl@3"

    on_arm do
      url "https://github.com/omnidotdev/beacon/releases/download/v0.3.0/beacon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "684ce2f3c6985643bebc7ad04b8d0b2da6b6cb02a614a2bd7d70ce8a5192dac0"
    end
    on_intel do
      url "https://github.com/omnidotdev/beacon/releases/download/v0.3.0/beacon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "38e99a0c966f1bbb804f4a6962171e2b19eb53b9d562526b45b01f060fdc0b5e"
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
