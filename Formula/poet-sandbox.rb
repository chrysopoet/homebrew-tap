class PoetSandbox < Formula
  desc "Local hardware-isolated Linux process VM and native sandbox for coding agents"
  homepage "https://github.com/chrysopoet/sandbox"
  url "https://github.com/chrysopoet/sandbox/releases/download/v0.2.1/poet-sandbox-0.2.1-aarch64-apple-darwin.tar.gz"
  sha256 "8ce370c5e4620c2416c826e82f58b177fb9fd99ade7c62d05dd647e4f95544c5"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "bin/poet-sandbox", "bin/poet-sandbox-hook"
    libexec.install "libexec/poet-sandbox-vm-runner", "libexec/poet-sandbox-cell"
    pkgshare.install "share/poet-sandbox/hypervisor.entitlements"
    doc.install "README.md"
  end

  def caveats
    <<~EOS
      poet-sandbox's VM sandbox uses Apple's Hypervisor.framework via:
        #{libexec}/poet-sandbox-vm-runner

      The first VM run downloads and caches poet-sandbox's Linux userland pack.
      Verify readiness in any Git repository with:
        poet-sandbox ready vm --dir .
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/poet-sandbox --version")
    assert_match version.to_s, shell_output("#{bin}/poet-sandbox-hook --version")
    entitlements = shell_output("codesign -d --entitlements - --xml #{libexec}/poet-sandbox-vm-runner 2>&1")
    assert_match "com.apple.security.hypervisor", entitlements
    assert_match "ready", shell_output("#{bin}/poet-sandbox ready native --json")
  end
end
