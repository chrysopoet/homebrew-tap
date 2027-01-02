class PoetEval < Formula
  desc "Reproducible benchmark and evaluation runner with exact statistical comparisons"
  homepage "https://github.com/chrysopoet/eval"
  url "https://github.com/chrysopoet/eval/releases/download/v0.3.0/poet-eval-0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "f25fa37eda23de11017df4155ee49d1e5e0ee47297b49ea8e66005e9950b9c33"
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
