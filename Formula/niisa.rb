# Written by packaging/homebrew/formula.sh for niisa 0.2.0.
class Niisa < Formula
  desc "In-memory planning engine for AI agents, served over MCP"
  homepage "https://github.com/niisa-io/niisa"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/niisa-io/niisa/releases/download/v0.2.0/niisa-aarch64-apple-darwin.tar.gz"
      sha256 "a23002b00a3de208a14be4207d9ddca8f73bec5fe3fbca6e3c767c85def8d398"
    end
    on_intel do
      url "https://github.com/niisa-io/niisa/releases/download/v0.2.0/niisa-x86_64-apple-darwin.tar.gz"
      sha256 "6abc4e1c10e2e9cf26b046bcc6a0b88cb4147073ff7c7bfa98c5020f23f759a6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/niisa-io/niisa/releases/download/v0.2.0/niisa-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd3e557d1610b4be469301e7ead7c73f135cb4e1ac99137bebc6d3c2445f4d0c"
    end
    on_arm do
      url "https://github.com/niisa-io/niisa/releases/download/v0.2.0/niisa-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d43c1e1ee4d602cb2154b3864a164ab27f0c842cb435bb837ffe62d74fa698e0"
    end
  end

  def install
    bin.install "niisa"
    prefix.install "LICENSE", "NOTICE", "THIRD-PARTY-NOTICES.txt", "README.md"
  end

  test do
    assert_match "niisa 0.2.0", shell_output("#{bin}/niisa --version")
  end
end
