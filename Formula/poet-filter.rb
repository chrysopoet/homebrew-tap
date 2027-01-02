class PoetFilter < Formula
  desc "Deterministic pipe filter that cuts noisy command output while preserving every error"
  homepage "https://github.com/chrysopoet/filter"
  url "https://github.com/chrysopoet/filter/releases/download/v0.3.0/poet-filter-0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "b46da5fd53c70c719a2fc4b1b01e55515e5aedf3d40d058fd3596ea6732a664f"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "bin/poet-filter"
    doc.install "README.md"
  end

  test do
    assert_match "poet-filter", shell_output("#{bin}/poet-filter --help")
    output = pipe_output("#{bin}/poet-filter filter", "error: something broke\n")
    assert_match "error: something broke", output
  end
end
