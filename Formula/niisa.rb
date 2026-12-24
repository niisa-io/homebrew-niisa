# Written by packaging/homebrew/formula.sh for niisa 0.1.0.
class Niisa < Formula
  desc "In-memory planning engine for AI agents, served over MCP"
  homepage "https://github.com/niisa-io/niisa"
  license "AGPL-3.0-only"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/niisa-io/niisa/releases/download/v0.1.0/niisa-aarch64-apple-darwin.tar.gz"
      sha256 "a39eab7d1bf644110c0f77afb213f4ca48b8b7b165c0661bd7941c50f9178514"
    end
    on_intel do
      url "https://github.com/niisa-io/niisa/releases/download/v0.1.0/niisa-x86_64-apple-darwin.tar.gz"
      sha256 "406277bdd9e81a46ae5030155cb9ff8c42c08a8d65343019f9d13e5410656f9c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/niisa-io/niisa/releases/download/v0.1.0/niisa-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c8d9f490bcfaf204e804f71e37378ede6274235455ccb6a0cb01dd571e73682"
    end
    on_arm do
      url "https://github.com/niisa-io/niisa/releases/download/v0.1.0/niisa-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef5d7a42d38efba0e2b9be776174da84a8de726fe9e424febe9dbfd89f5994ce"
    end
  end

  def install
    bin.install "niisa"
    prefix.install "LICENSE", "NOTICE", "THIRD-PARTY-NOTICES.txt", "README.md"
  end

  test do
    assert_match "niisa 0.1.0", shell_output("#{bin}/niisa --version")
  end
end
