# Homebrew formula for ToolsEnabled/homebrew-tap (brew install toolsenabled/tap/teharness).
# Uses the pinned standalone archives (with bundled OpenJS-notarized Node 24.22.1) so Fleet V6
# works out of the box regardless of any system Node version installed on macOS or Linux.
class Teharness < Formula
  desc "Source-available multi-lead terminal agent harness with Fleet V6, TEVault, and Connect"
  homepage "https://toolsenabled.ai"
  version "0.2.0"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://toolsenabled.ai/download/teharness/0.2.0/TEHarness-0.2.0-macos-arm64.tar.gz"
      sha256 "479a603da71a225c7b7f935c990a0036beed8b2ee01e0ee0944fc23e658c0aee"
    end
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.2.0/TEHarness-0.2.0-macos-x64.tar.gz"
      sha256 "5935210a73274414b0ea9abeabe10686cdf7ab630a3051dd415f06bbcf3b66cf"
    end
  end

  on_linux do
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.2.0/TEHarness-0.2.0-linux-x64.tar.gz"
      sha256 "ec7fa7762e0816da2e7765a7073d032e0dc8880722aeb46779d2199fb60b7422"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/teharness"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teharness --version")
  end
end
