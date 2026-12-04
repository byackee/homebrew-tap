class Muxbay < Formula
  desc "Multi-agent terminal & chat cockpit for Claude Code, Codex, Gemini, and Pi"
  homepage "https://dataweave-labs.github.io/muxbay/"
  url "https://registry.npmjs.org/muxbay/-/muxbay-0.8.0.tgz"
  sha256 "52896d60c791a44ab74fe875795f0d50431fc53a33583890aecc2d6132e21040"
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
