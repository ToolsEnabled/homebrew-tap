# Homebrew formula for ToolsEnabled/homebrew-tap (brew install toolsenabled/tap/teharness).
# Uses the pinned standalone archives (with bundled OpenJS-notarized Node 24.22.1) and Homebrew
# Python 3.13 so TEHarness, TESolo, Instance Manager, and Fleet V6 work out of the box on macOS and Linux.
class Teharness < Formula
  desc "Source-available multi-lead terminal agent harness with TESolo, Instance Manager, Fleet V6, TEVault, and Connect"
  homepage "https://toolsenabled.ai"
  version "0.4.1"
  license "FSL-1.1-MIT"

  depends_on "python@3.13"

  on_macos do
    on_arm do
      url "https://toolsenabled.ai/download/teharness/0.4.1/TEHarness-0.4.1-macos-arm64.tar.gz"
      sha256 "5ce0d6d4232fde440e85d5440dda34fba76496f233789efccd891c54740adc0a"
    end
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.4.1/TEHarness-0.4.1-macos-x64.tar.gz"
      sha256 "bfd0004e34c12d8eb0bfe3c38ee37540b7f0524afe27c193de53439cf172808e"
    end
  end

  on_linux do
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.4.1/TEHarness-0.4.1-linux-x64.tar.gz"
      sha256 "005b6c3b3c298a576df7026f1ecdd0da0016163a4a8138eb4ebca9beb9ee354e"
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
