# Rendered by .github/workflows/homebrew.yml in kionowo/muundo on every
# release: the version and the four SHA-256s below are overwritten, so a
# change made here by hand is lost. Edit scripts/release/render-formula.sh in
# kionowo/muundo instead.
class Muundo < Formula
  desc "Typed code graph computed from source: entities, calls, metrics, dependencies"
  homepage "https://docs.muundo.dev/"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "3063314870d33e6ccb755c030c33b908243c8c64da15c18b7a5f5e0c90f813fd"
    end
    on_intel do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "ebf4fafc7f7ce5e658754f9988b2f2a8c30e7c6fb7284158e92e7b33e3dc7369"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31bf296075b279b43a162ae852bd150f81f806610135fdbc50db811d6529a6b4"
    end
    on_intel do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c23918a8f167db0f39877b36f9312caccf70a2335135cb301d8fffe936a99ccc"
    end
  end

  def install
    bin.install "muundo", "muundo-server", "muundo-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/muundo --version")
    assert_match "Muundo", shell_output("#{bin}/muundo info")
  end
end
