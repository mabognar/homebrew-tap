class Xnano < Formula
  desc "Terminal text editor written in Rust"
  homepage "https://github.com/mabognar/xnano"
  version "0.2.7"
  license "MIT" # Adjust to your SPDX license

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/mabognar/xnano/releases/download/0.2.7/xnano-v0.2.7-aarch64-apple-darwin.tar.gz"
    sha256 "aeb3e94a629eef29c824faa9f281fd43aa2568d0ccc5c7cfb1ffa5db09676f91"
  end

  on_linux do
    on_arm do
      url "https://github.com/mabognar/xnano/releases/download/0.2.7/xnano-v0.2.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e7ad16faf5f0fb585f3f886aae0988dfba5c125308eaca600def8c72eebfa6e5"
    end
    on_intel do
      url "https://github.com/mabognar/xnano/releases/download/0.2.7/xnano-v0.2.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b0d9c565ad91e3d66e4da4d3bd54522d5efefe4cf126729742f528614e0e332e"
    end
  end

  def install
    bin.install "xnano"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xnano --version")
  end
end
