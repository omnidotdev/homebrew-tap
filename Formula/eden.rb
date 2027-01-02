class Eden < Formula
  desc "Developer onboarding preflight checks"
  homepage "https://eden.omni.dev"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/omnidotdev/eden-cli/releases/download/v0.2.1/eden-aarch64-apple-darwin.tar.gz"
      sha256 "3b7b4762de430dfdb33a9a0ee724b09d7596bd9c29bc9d7956528b4420d8d97c"
    end
    on_intel do
      url "https://github.com/omnidotdev/eden-cli/releases/download/v0.2.1/eden-x86_64-apple-darwin.tar.gz"
      sha256 "4c710aa89ffaccf664eb4d84b91d42e40901ba9c8e444c0d8953f039c5c76dfb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/omnidotdev/eden-cli/releases/download/v0.2.1/eden-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79ec48b85f6519dbaa363035cda47591736a831a910626dd7606111950e7798f"
    end
    on_intel do
      url "https://github.com/omnidotdev/eden-cli/releases/download/v0.2.1/eden-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "83214a5fda309861dfd02e30f2131f795ca50e184c78be66a7f186b0f909b7bb"
    end
  end

  def install
    bin.install "eden"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eden --version")
  end
end
