class AgentLume < Formula
  desc "Screen-edge glow when an AI agent finishes, needs approval, or fails"
  homepage "https://github.com/matthewbmerino/agent-lume"
  version "1.4.0"
  url "https://github.com/matthewbmerino/agent-lume/releases/download/v1.4.0/agent-lume-macos-arm64.tar.gz"
  sha256 "8b3584af723df4bf3cfbafc7b04b437ee71d60c4503a9161ea2e43efb7767b94"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "agent-lume"
  end

  def caveats
    <<~EOS
      Wire hooks for your installed AI agents automatically:
        agent-lume setup

      Switch between calm (top-level only) and lively (all agents):
        agent-lume mode calm
        agent-lume mode lively

      Preview all brand auras:
        agent-lume showcase
    EOS
  end

  test do
    assert_match "agent-lume 1.4.0", shell_output("#{bin}/agent-lume version")
    assert_match "agent=approval", shell_output("#{bin}/agent-lume notify --agent approval --dry-run")
    assert_match "mode=calm", shell_output("#{bin}/agent-lume notify --agent claude --dry-run")
  end
end
