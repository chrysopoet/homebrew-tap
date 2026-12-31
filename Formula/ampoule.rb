class Ampoule < Formula
  desc "Local hardware-isolated Linux process VM and native sandbox for coding agents"
  homepage "https://github.com/chrysopoet/ampoule"
  url "https://github.com/chrysopoet/ampoule/releases/download/v0.1.5/ampoule-0.1.5-aarch64-apple-darwin.tar.gz"
  sha256 "8c3e0bce01d9f52311a4cc4646616ab9bc05d0b935c796eebdb2f3d2eb6b3d58"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "bin/ampoule", "bin/ampoule-hook"
    libexec.install "libexec/ampoule-belljar-runner", "libexec/ampoule-cell"
    pkgshare.install "share/ampoule/hypervisor.entitlements"
    doc.install "README.md"
  end

  def caveats
    <<~EOS
      ampoule's VM sandbox uses Apple's Hypervisor.framework via:
        #{libexec}/ampoule-belljar-runner

      The first VM run downloads and caches ampoule's Linux userland pack.
      Verify readiness in any Git repository with:
        ampoule ready vm --dir .
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ampoule --version")
    assert_match version.to_s, shell_output("#{bin}/ampoule-hook --version")
    entitlements = shell_output("codesign -d --entitlements - --xml #{libexec}/ampoule-belljar-runner 2>&1")
    assert_match "com.apple.security.hypervisor", entitlements
    assert_match "ready", shell_output("#{bin}/ampoule ready native --json")
  end
end
