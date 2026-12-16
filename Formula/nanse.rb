# This file is generated automatically by the CLI release workflow.
# Do not edit by hand — changes will be overwritten on the next release.
class Nanse < Formula
  desc "nanse local tool connector — run AI agent tools on your machine"
  homepage "https://nanse.ai"
  version "0.1.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nanse-ai/cli/releases/download/cli-v0.1.4/nanse-aarch64-apple-darwin"
      sha256 "f3f2b7dc4fd80c1bc3fc7baf1005c2b6e19102b83e597d9ebea74dc4edce1267"
    else
      url "https://github.com/nanse-ai/cli/releases/download/cli-v0.1.4/nanse-x86_64-apple-darwin"
      sha256 "d2696cd6303a72398ab2e6e81ea371496db74c51d91e08f081abd26b25436d79"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/nanse-ai/cli/releases/download/cli-v0.1.4/nanse-x86_64-unknown-linux-gnu"
      sha256 "3eab08e15b58cf4c00990b593b335ac354577915eb39406933786ca864bd7db0"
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
