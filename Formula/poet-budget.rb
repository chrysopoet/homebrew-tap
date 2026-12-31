class PoetBudget < Formula
  desc "Machine-wide memory and disk admission budget with crash-safe lock permits"
  homepage "https://github.com/chrysopoet/budget"
  url "https://github.com/chrysopoet/budget/releases/download/v0.2.0/poet-budget-0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "09c61edde6765d823d04eec7e74c0282db82a359035ee14e17f5e94b5414ceab"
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
