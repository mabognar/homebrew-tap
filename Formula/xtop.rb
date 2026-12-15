class Xtop < Formula
  desc "Terminal system monitor written in Rust"
  homepage "https://github.com/mabognar/xtop"
  version "0.4.7"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/mabognar/xtop/releases/download/0.4.7/xtop-v0.4.7-aarch64-apple-darwin.tar.gz"
    sha256 "13bd05c73e6648c93f2a3a681d86b5fa4e7b4c752954f9543771fcb435d00d82"
  end

  on_linux do
    on_arm do
      url "https://github.com/mabognar/xtop/releases/download/0.4.7/xtop-v0.4.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bacdbbc8b27f1e635857d5d3229e21cc4f838dd2ff37ebc063efad2d08a0eba5"
    end
    on_intel do
      url "https://github.com/mabognar/xtop/releases/download/0.4.7/xtop-v0.4.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6e2eda9a533a6b3aea9404680fea91925614dc4c97e7c0885016818eb803a426"
    end
  end

  def install
    bin.install "xtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xtop --version")
  end
end
