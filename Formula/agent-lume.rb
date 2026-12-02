class AgentLume < Formula
  desc "Screen-edge glow when an AI coding agent finishes, needs approval, or fails"
  homepage "https://github.com/matthewbmerino/agent-lume"
  version "1.1.0"
  url "https://github.com/matthewbmerino/agent-lume/releases/download/v1.1.0/agent-lume-macos-arm64.tar.gz"
  sha256 "922117903cab38d7fa468a258813fa5e48d6c362a152a02765892ceb46c93792"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "agent-lume"
  end

  def caveats
    <<~EOS
      Wire hooks for your installed coding agents automatically:
        agent-lume setup

      Preview all brand auras:
        agent-lume showcase
    EOS
  end

  test do
    assert_match "agent-lume 1.1.0", shell_output("#{bin}/agent-lume version")
    assert_match "agent=approval", shell_output("#{bin}/agent-lume notify --agent approval --dry-run")
  end
end
