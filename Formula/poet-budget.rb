class PoetBudget < Formula
  desc "Machine-wide memory and disk admission budget with crash-safe lock permits"
  homepage "https://github.com/chrysopoet/budget"
  url "https://github.com/chrysopoet/budget/releases/download/v0.3.0/poet-budget-0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "3c83599238705b7d34f57fb2bf1d904cc0a3655cc4e579c05a93bd4f74ac3fcb"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "bin/poet-budget"
    doc.install "README.md"
  end

  test do
    assert_match "memory", shell_output("#{bin}/poet-budget status --json")
  end
end
