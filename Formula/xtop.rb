class Xtop < Formula
  desc "Terminal system monitor written in Rust"
  homepage "https://github.com/mabognar/xtop"
  version "0.4.5"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/mabognar/xtop/releases/download/v0.4.5/xtop-v0.4.5-aarch64-apple-darwin.tar.gz"
    sha256 "b249c3a749564981aa941a9937f414f435938bef922b19e57685c4473fa02c92"
  end

  on_linux do
    on_arm do
      url "https://github.com/mabognar/xtop/releases/download/v0.4.5/xtop-v0.4.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fcde127e8c5b6cf2cdcc2bee29130bbff07600e5b3fe82d8b35f4bd94b9544ed"
    end
    on_intel do
      url "https://github.com/mabognar/xtop/releases/download/v0.4.5/xtop-v0.4.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3c870e641efca1acb3224ae655e8bff04923658f02fa06247fb508a800226d91"
    end
  end

  def install
    bin.install "xtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xtop --version")
  end
end
