# This file is generated automatically by the CLI release workflow.
# Do not edit by hand — changes will be overwritten on the next release.
class Nanse < Formula
  desc "nanse local tool connector — run AI agent tools on your machine"
  homepage "https://nanse.ai"
  version "0.1.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nanse-ai/cli/releases/download/cli-v0.1.5/nanse-aarch64-apple-darwin"
      sha256 "b4dbf77aa8f02d21d46650053abd7da8c274bb0d484081c7366819f15e9d1269"
    else
      url "https://github.com/nanse-ai/cli/releases/download/cli-v0.1.5/nanse-x86_64-apple-darwin"
      sha256 "c0e85e47f8b96b029303173c291afa6afd05be91a94bede847ca32960865aa90"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/nanse-ai/cli/releases/download/cli-v0.1.5/nanse-x86_64-unknown-linux-gnu"
      sha256 "eb7f06b26071bb35d0cf708cda1d07b1cbb50dbe49b33ee2465a13b5787e2020"
    end
  end

  def install
    # The release asset is a bare binary named for its target triple, and Homebrew
    # stages it under that name — so install it under the name users type.
    bin.install Dir["nanse-*"].first => "nanse"
  end

  test do
    assert_match "nanse", shell_output("#{bin}/nanse --version")
  end
end
