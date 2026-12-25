# Rendered by .github/workflows/homebrew.yml in kionowo/muundo on every
# release: the version and the four SHA-256s below are overwritten, so a
# change made here by hand is lost. Edit scripts/release/render-formula.sh in
# kionowo/muundo instead.
class Muundo < Formula
  desc "Typed code graph computed from source: entities, calls, metrics, dependencies"
  homepage "https://docs.muundo.dev/"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "87ada6723ce93f2945beee836046a95b8746107674b20100e2eaa773160f95bf"
    end
    on_intel do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "40e085ce586a60e5cbaa7cdc30bbf11b722d989e5ea6d30830608e0eb817b40c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e90e6c025d6f84828c29396e8c98d77760e4307c6010017ecdf6f9efb56f36a0"
    end
    on_intel do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "267ab542f94934d76bfb0d8a120d09ee5a2284813166680eabbf09c699f8bb12"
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
