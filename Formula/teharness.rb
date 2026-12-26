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
      sha256 "3f7437722e97ab9b0225aaa10e8a4840bf1ac8b6a4723b9b2f23587059848b36"
    end
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.4.0/TEHarness-0.4.0-macos-x64.tar.gz"
      sha256 "1da5acd5a90c58736fc3e895c741e594f76fee7b962027c18af6ce3b3065c8bc"
    end
  end

  on_linux do
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.4.0/TEHarness-0.4.0-linux-x64.tar.gz"
      sha256 "e0cb51363ae57cac9f4c36c31f8c5774db6410db1d6888c68950ca3691828b6a"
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
