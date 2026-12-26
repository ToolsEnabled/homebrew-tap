# Homebrew formula for ToolsEnabled/homebrew-tap (brew install toolsenabled/tap/teharness).
# Uses the pinned standalone archives (with bundled OpenJS-notarized Node 24.22.1) and Homebrew
# Python 3.13 so TEHarness, TESolo, Instance Manager, and Fleet V6 work out of the box on macOS and Linux.
class Teharness < Formula
  desc "Source-available multi-lead terminal agent harness with TESolo, Instance Manager, Fleet V6, TEVault, and Connect"
  homepage "https://toolsenabled.ai"
  version "0.4.0"
  license "FSL-1.1-MIT"

  depends_on "python@3.13"

  on_macos do
    on_arm do
      url "https://toolsenabled.ai/download/teharness/0.4.0/TEHarness-0.4.0-macos-arm64.tar.gz"
      sha256 "74c259952003eb55a71e73a27b7ea4bd805dfdc7dc535c0bb5ff88f6e341d41b"
    end
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.4.0/TEHarness-0.4.0-macos-x64.tar.gz"
      sha256 "625873fac83d261e559e8f4ea28e419336bfda28bbeceb4384ce1791c8d7b1f5"
    end
  end

  on_linux do
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.4.0/TEHarness-0.4.0-linux-x64.tar.gz"
      sha256 "a6e036894af87237bb197f0a29bebf65bdfa84886bb2714ba2a345008956e9a7"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/teharness"
    bin.install_symlink libexec/"bin/tesolo"
    bin.install_symlink libexec/"bin/instance-manager"
    bin.install_symlink libexec/"bin/te-instance-manager"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teharness --version")
    assert_match(/tesolo/i, shell_output("#{bin}/tesolo --help"))
    assert_match(/instance/i, shell_output("#{bin}/instance-manager --help"))
  end
end
