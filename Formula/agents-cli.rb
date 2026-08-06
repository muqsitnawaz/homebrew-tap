class AgentsCli < Formula
  desc "Install, configure, and run AI coding agents from one CLI"
  homepage "https://agents-cli.sh"
  url "https://registry.npmjs.org/@phnx-labs/agents-cli/-/agents-cli-1.22.27.tgz"
  sha256 "8b300334e11850d71f5aff1292bc14bc6b5c6cc0040cc500cc84a9c6bd32b1e0"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agents --version")
  end
end
