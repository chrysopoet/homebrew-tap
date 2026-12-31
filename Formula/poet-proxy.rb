class PoetProxy < Formula
  desc "Secret-substituting egress allowlist proxy for sandboxes, containers, and CI"
  homepage "https://github.com/chrysopoet/proxy"
  url "https://github.com/chrysopoet/proxy/releases/download/v0.2.0/poet-proxy-0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "2099f77348ff17d16bc5214d983cc6d2dd6b52a72cf4e4da4d0f6c968ebc6c79"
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
