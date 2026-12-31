class PoetEval < Formula
  desc "Reproducible benchmark and evaluation runner with exact statistical comparisons"
  homepage "https://github.com/chrysopoet/eval"
  url "https://github.com/chrysopoet/eval/releases/download/v0.2.0/poet-eval-0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "e999358c75733812dc39790dc01b139b2107872b0c2cad73284f5bfb872efcfe"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "bin/poet-eval"
    doc.install "README.md"
  end

  test do
    assert_match "poet-eval", shell_output("#{bin}/poet-eval --help")
  end
end
