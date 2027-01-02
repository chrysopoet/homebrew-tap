class PoetProxy < Formula
  desc "Secret-substituting egress allowlist proxy for sandboxes, containers, and CI"
  homepage "https://github.com/chrysopoet/proxy"
  url "https://github.com/chrysopoet/proxy/releases/download/v0.3.0/poet-proxy-0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "e5f7d756938325c97994be3a6c679e46ba8488cb7e56cee98c75c9b1d1595ee8"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "bin/poet-proxy"
    doc.install "README.md"
  end

  test do
    assert_match "poet-proxy", shell_output("#{bin}/poet-proxy --help")
  end
end
