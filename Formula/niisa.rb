# Written by packaging/homebrew/formula.sh for niisa 0.2.2.
class Niisa < Formula
  desc "In-memory planning engine for AI agents, served over MCP"
  homepage "https://github.com/niisa-io/niisa"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/niisa-io/niisa/releases/download/v0.2.2/niisa-aarch64-apple-darwin.tar.gz"
      sha256 "fc7bc0744b69c15500e3249927ac580fb3ed65a28f78f90edc380d0ef49980db"
    end
    on_intel do
      url "https://github.com/niisa-io/niisa/releases/download/v0.2.2/niisa-x86_64-apple-darwin.tar.gz"
      sha256 "f405149289a18868cbffe0837c6de05dfd793100f9d99afdc73cd833b7dd0676"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/niisa-io/niisa/releases/download/v0.2.2/niisa-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7ee16c222f68881907076cbf9a1ffeafc64cc52dd983e1456b3e8a5e0f02b40"
    end
    on_arm do
      url "https://github.com/niisa-io/niisa/releases/download/v0.2.2/niisa-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4cfeb6a7753410aefdcc45bd829939ea505ca9932d9cb1b7d6109cc831fcd55f"
    end
  end

  def install
    bin.install "niisa"
    prefix.install "LICENSE", "NOTICE", "THIRD-PARTY-NOTICES.txt", "README.md"
  end

  test do
    assert_match "niisa 0.2.2", shell_output("#{bin}/niisa --version")
  end
end
