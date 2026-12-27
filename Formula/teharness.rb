# Homebrew formula for ToolsEnabled/homebrew-tap (brew install toolsenabled/tap/teharness).
# Uses the pinned standalone archives (with bundled OpenJS-notarized Node 24.22.1) and Homebrew
# Python 3.13 so TEHarness, TESolo, Agent Launcher, and Fleet V6 work out of the box on macOS and Linux.
class Teharness < Formula
  desc "Source-available multi-lead terminal agent harness with TESolo, Agent Launcher, Fleet V6, TEVault, and Connect"
  homepage "https://toolsenabled.ai"
  version "0.4.2"
  license "FSL-1.1-MIT"

  depends_on "python@3.13"

  on_macos do
    on_arm do
      url "https://toolsenabled.ai/download/teharness/0.4.2/TEHarness-0.4.2-macos-arm64.tar.gz"
      sha256 "8875bb7b7c45c29af1f501c73434598f0fff8c62b593ed540448bb7a0753cf50"
    end
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.4.2/TEHarness-0.4.2-macos-x64.tar.gz"
      sha256 "9c5cd2ed090e71cc6b08940479cf86e28cc3fb166d18701050ef0cbebfbb6de5"
    end
  end

  on_linux do
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.4.2/TEHarness-0.4.2-linux-x64.tar.gz"
      sha256 "a72feb4fb94dcfc7079991747af96e2ea91c8af5f426ed99ab1e154d3f749092"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/teharness"
    bin.install_symlink libexec/"bin/tesolo"
    bin.install_symlink libexec/"bin/toolsenabled"
    bin.install_symlink libexec/"bin/instance-manager"
    bin.install_symlink libexec/"bin/te-instance-manager"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teharness --version")
    assert_match(/tesolo/i, shell_output("#{bin}/tesolo --help"))
    assert_match(/instance/i, shell_output("#{bin}/instance-manager --help"))
  end
end
