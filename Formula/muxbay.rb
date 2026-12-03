class Muxbay < Formula
  desc "Multi-agent terminal & chat cockpit for Claude Code, Codex, Gemini, and Pi"
  homepage "https://dataweave-labs.github.io/muxbay/"
  url "https://registry.npmjs.org/muxbay/-/muxbay-0.7.0.tgz"
  sha256 "f4ea92508a641368438094d53c7bb15c87f401417cb5f7102416066cd3ccbddc"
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
