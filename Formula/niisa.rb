# Written by packaging/homebrew/formula.sh for niisa 0.2.1.
class Niisa < Formula
  desc "In-memory planning engine for AI agents, served over MCP"
  homepage "https://github.com/niisa-io/niisa"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/niisa-io/niisa/releases/download/v0.2.1/niisa-aarch64-apple-darwin.tar.gz"
      sha256 "97bd4ee90355e056a421b3dd38b29a48f2464831ce3cf30ea09c8190b6ed18f2"
    end
    on_intel do
      url "https://github.com/niisa-io/niisa/releases/download/v0.2.1/niisa-x86_64-apple-darwin.tar.gz"
      sha256 "ed4435b57346af8607732673bbf80a92b517c529a477fff3057c9aaeb0b05867"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/niisa-io/niisa/releases/download/v0.2.1/niisa-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1893992429c68150f0d908efe6d29eb6c5d23b39ab9bde21ab8ce3cc5a7aceb8"
    end
    on_arm do
      url "https://github.com/niisa-io/niisa/releases/download/v0.2.1/niisa-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b81ac1d8b2b3c33b5742b73ed9b0385046333bd26c2d7d671d55ab2db772a0e6"
    end
  end

  def install
    bin.install "niisa"
    prefix.install "LICENSE", "NOTICE", "THIRD-PARTY-NOTICES.txt", "README.md"
  end

  test do
    assert_match "niisa 0.2.1", shell_output("#{bin}/niisa --version")
  end
end
