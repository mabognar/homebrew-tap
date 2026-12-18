class Xnano < Formula
  desc "Terminal text editor written in Rust"
  homepage "https://github.com/mabognar/xnano"
  version "0.2.8"
  license "MIT" # Adjust to your SPDX license

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/mabognar/xnano/releases/download/0.2.8/xnano-v0.2.8-aarch64-apple-darwin.tar.gz"
    sha256 "d5b57c2dea674fdc659ab706fa0e2934bd144b90cec58dc2295e13d9a3b29133"
  end

  on_linux do
    on_arm do
      url "https://github.com/mabognar/xnano/releases/download/0.2.8/xnano-v0.2.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "949549607b374b7977f45b9b76895b970132ee923a5f05ba787970660383f99f"
    end
    on_intel do
      url "https://github.com/mabognar/xnano/releases/download/0.2.8/xnano-v0.2.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cff6a21fe20020555868b1c47de6002bea617a80bfebf42b31e2443f20fb7956"
    end
  end

  def install
    bin.install "xnano"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xnano --version")
  end
end
