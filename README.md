# homebrew-muundo

Homebrew tap for [Muundo](https://docs.muundo.dev/), a typed code graph computed
from source, on macOS (Apple Silicon and Intel) and Linux (ARM64 and x86-64).

```sh
brew install kionowo/muundo/muundo
```

This installs the three commands of a release: `muundo` (the command line),
`muundo-server` (the HTTP server) and `muundo-mcp` (the MCP server for AI
agents). Homebrew checks each archive against the SHA-256 pinned in
`Formula/muundo.rb`, which matches the `.sha256` published beside it on the
[release](https://github.com/kionowo/muundo/releases).

The formula is generated. [`muundo`'s release workflow](https://github.com/kionowo/muundo/blob/main/.github/workflows/homebrew.yml)
renders it from `scripts/release/render-formula.sh` for every published release
and commits it here, so a change made by hand to `Formula/muundo.rb` is
overwritten. Open issues and pull requests against
[kionowo/muundo](https://github.com/kionowo/muundo).