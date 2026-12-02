class Muxbay < Formula
  desc "Multi-agent terminal & chat cockpit for Claude Code, Codex, Gemini, and Pi"
  homepage "https://dataweave-labs.github.io/muxbay/"
  url "https://registry.npmjs.org/muxbay/-/muxbay-0.6.0.tgz"
  sha256 "c135c6780c122c90426027c3f4b9c21f2820c4703a3bba6c43c810a29430cc1e"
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
