class PoetFit < Formula
  desc "Pre-load RAM and KV-cache fit predictor for GGUF and MLX local AI models"
  homepage "https://github.com/chrysopoet/fit"
  url "https://github.com/chrysopoet/fit/releases/download/v0.2.0/poet-fit-0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "b9aa6d3468b0b63bd0e0ca38c6368f535e86bdd251df252d6bdc21f21893602d"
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
