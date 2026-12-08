class Xnano < Formula
  desc "Terminal text editor written in Rust"
  homepage "https://github.com/mabognar/xnano"
  version "0.2.6"
  license "MIT" # Adjust to your SPDX license

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/mabognar/xnano/releases/download/0.2.6/xnano-v0.2.6-aarch64-apple-darwin.tar.gz"
    sha256 "65612b91d89b08e2afa96157789579df0b7ebb105ca0e4839eb136cb283d4f05"
  end

  on_linux do
    on_arm do
      url "https://github.com/mabognar/xnano/releases/download/0.2.6/xnano-v0.2.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "03da0b893b0b943af12c72045c70fe4e13ce4ea380fcb09b770be9b6e6f167d0"
    end
    on_intel do
      url "https://github.com/mabognar/xnano/releases/download/0.2.6/xnano-v0.2.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "88c0c463357e889a128da60babadd5d6a926a1ae365f5723b13b59ff208c6932"
    end
  end

  def install
    bin.install "xnano"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xnano --version")
  end
end
