class Muxbay < Formula
  desc "Multi-agent terminal & chat cockpit for Claude Code, Codex, Gemini, and Pi"
  homepage "https://dataweave-labs.github.io/muxbay/"
  url "https://registry.npmjs.org/muxbay/-/muxbay-0.5.1.tgz"
  sha256 "1421a522ffd3b2a98bf737a0e6cad97a3a43207871b423e96617078aec3a74b8"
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
