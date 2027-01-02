class PoetFit < Formula
  desc "Pre-load RAM and KV-cache fit predictor for GGUF and MLX local AI models"
  homepage "https://github.com/chrysopoet/fit"
  url "https://github.com/chrysopoet/fit/releases/download/v0.3.0/poet-fit-0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "f1b30e76690fee376048d84097f5f0dd37cd8711b8e6bbd55240d4482b06aa6d"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "bin/poet-fit"
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/poet-fit --version")
  end
end
