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
      sha256 "d61f323715f1fc881dc196840650bcc216659e215cd175caaaa60c2de4b7dd52"
    end
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.4.0/TEHarness-0.4.0-macos-x64.tar.gz"
      sha256 "d98c621d7c7c68247d9384bc71bf68df5734075d12bca8850065b46cab9f1d39"
    end
  end

  on_linux do
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.4.0/TEHarness-0.4.0-linux-x64.tar.gz"
      sha256 "af97b1fec866717bc26ee8aecb2c1132ae50787b7743d7bb0e2ab4f7242a8ee2"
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
