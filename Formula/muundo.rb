# Rendered by .github/workflows/homebrew.yml in kionowo/muundo on every
# release: the version and the four SHA-256s below are overwritten, so a
# change made here by hand is lost. Edit scripts/release/render-formula.sh in
# kionowo/muundo instead.
class Muundo < Formula
  desc "Typed code graph computed from source: entities, calls, metrics, dependencies"
  homepage "https://docs.muundo.dev/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "c2bf7324f63f9b06ebc5df5da302e71b1e23630b0a26bd7e2531927859885a4e"
    end
    on_intel do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "d4b062af785359d8ddb34153c7ae89ef2f894eba9ed6b476ea7c25f77786cb3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eed1592901264f53c3422229823b99100cd2458be6d1226f5a133a995dd0e2f1"
    end
    on_intel do
      url "https://github.com/kionowo/muundo/releases/download/v#{version}/muundo-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77f024c27b562d570b6d8856cfe78f4862f910fe633ef1ac47142a92179e1629"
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
