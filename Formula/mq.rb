class Mq < Formula
  desc "jq for Markdown and Context files"
  homepage "https://github.com/muqsitnawaz/mq#readme"
  url "https://github.com/muqsitnawaz/mq/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d5558cd419c8d46bdc958064cb97f963d1ea793866414c025906ec15033512ed"
  license "MIT"
  head "https://github.com/muqsitnawaz/mq.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"mq")
  end

  test do
    output = shell_output("#{bin}/mq 2>&1", 1)
    assert_match "Usage: mq", output
  end
end
