class Muxbay < Formula
  desc "Multi-agent terminal & chat cockpit for Claude Code, Codex, Gemini, and Pi"
  homepage "https://dataweave-labs.github.io/muxbay/"
  url "https://registry.npmjs.org/muxbay/-/muxbay-0.4.5.tgz"
  sha256 "7ca1ebf8e0f0f28737140857ac6358071217bf0e081c3a821292e82e6827132e"
  license "MIT"

  depends_on "node"
  depends_on "tmux"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "Usage: purplemux", shell_output("#{bin}/muxbay help")
  end
end
