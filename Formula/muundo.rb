# Rendered by .github/workflows/homebrew.yml in kionowo/muundo on every
# release: the version and the four SHA-256s below are overwritten, so a
# change made here by hand is lost. Edit scripts/release/render-formula.sh in
# kionowo/muundo instead.
class Muundo < Formula
  desc "Typed code graph computed from source: entities, calls, metrics, dependencies"
  homepage "https://docs.muundo.dev/"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "5456e32a7cd9143bdd66f1cb02b450db3b070ad9af9b5057e338753edf371583"
    end
    on_intel do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "6e8be8b2a16291f4c002473a1a9950169bd18d5579670bb22283c31d4405deb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c4a3cd0ed8d388eb60370314ee5ca14f65082d7575c449c4e96a29bf079390ee"
    end
    on_intel do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "038929bc589d85df54315dd11487f95b19150e091045b1d3460fc45eb3143bd7"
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
