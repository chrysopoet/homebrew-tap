class Poet < Formula
  desc "Front-door CLI and starter bundle for Chrysopoet local-AI building blocks"
  homepage "https://github.com/chrysopoet/poet"
  url "https://github.com/chrysopoet/poet/releases/download/v0.2.0/poet-0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "f08ebc3b885453bb027078863064cbef64b9d03c6967165dfa372800321243e7"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :macos
  depends_on arch: :arm64

  depends_on "chrysopoet/tap/poet-sandbox"
  depends_on "chrysopoet/tap/poet-filter"
  depends_on "chrysopoet/tap/poet-fit"
  depends_on "chrysopoet/tap/poet-eval"
  depends_on "chrysopoet/tap/poet-proxy"

  def install
    bin.install "bin/poet"
    doc.install "README.md"
  end

  test do
    assert_match "poet sandbox", shell_output("#{bin}/poet")
  end
end
