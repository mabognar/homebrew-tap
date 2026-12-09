class Xtop < Formula
  desc "Terminal system monitor written in Rust"
  homepage "https://github.com/mabognar/xtop"
  version "0.4.5"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/mabognar/xtop/releases/download/0.4.6/xtop-v0.4.6-aarch64-apple-darwin.tar.gz"
    sha256 "1e9c0e771aa49ead054763c0b7eb0367238ace7c346bef9341ccddea975b3aee"
  end

  on_linux do
    on_arm do
      url "https://github.com/mabognar/xtop/releases/download/0.4.6/xtop-v0.4.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "76240dd101b18699abb1facf7e781a66073e030f60525ccffe8920c96c338b93"
    end
    on_intel do
      url "https://github.com/mabognar/xtop/releases/download/0.4.6/xtop-v0.4.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f73db3039f351ccfaaeb07d4fbd85fe46561d696e44a933b545c2213d70c06bf"
    end
  end

  def install
    bin.install "xtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xtop --version")
  end
end
