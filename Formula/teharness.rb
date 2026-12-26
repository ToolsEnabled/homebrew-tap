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
      sha256 "77aea6ce6f6a3f2636abdadfe3ad1852a8d22cb9e4d68b8ceb2d0d00f31c919f"
    end
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.4.0/TEHarness-0.4.0-macos-x64.tar.gz"
      sha256 "0f5d2652560c9b834982da8e038c7ef1768062dc73530900d6317171853cc323"
    end
  end

  on_linux do
    on_intel do
      url "https://toolsenabled.ai/download/teharness/0.4.0/TEHarness-0.4.0-linux-x64.tar.gz"
      sha256 "583dd9f8decd049572a70206929b70ab55e6d03f3a3e351378d7a46d49c6375d"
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
