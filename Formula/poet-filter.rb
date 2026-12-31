class PoetFilter < Formula
  desc "Deterministic pipe filter that cuts noisy command output while preserving every error"
  homepage "https://github.com/chrysopoet/filter"
  url "https://github.com/chrysopoet/filter/releases/download/v0.2.0/poet-filter-0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "c7d86dcf418f9491e18b3d28aac0fc75e0e06ee112515eb83867b41bea512c6c"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "bin/poet-filter"
    doc.install "README.md"
  end

  test do
    assert_match "poet-filter", shell_output("#{bin}/poet-filter --help")
    output = pipe_output("#{bin}/poet-filter", "error: something broke\n")
    assert_match "error: something broke", output
  end
end
