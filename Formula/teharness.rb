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
      sha256 "02adbc0f65e58e8a9e852dd2f324897a7f53d7782301d4e9da87865095cb8bd4"
    end
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.4.0/TEHarness-0.4.0-macos-x64.tar.gz"
      sha256 "eceb5592c052c62b9b303f8b6366d1af1ade74f31bb27e4f74f94a0aeda30189"
    end
  end

  on_linux do
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.4.0/TEHarness-0.4.0-linux-x64.tar.gz"
      sha256 "fcedbc7aa7082125db76a30c7384e915201e77a5cac2396a4b35b39a93335315"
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
