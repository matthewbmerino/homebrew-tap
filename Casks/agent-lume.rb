cask "agent-lume" do
  version "1.0.9,20"
  sha256 "78650d4c326eaeb195a8b73b391fa6364683109346f722367b791f7e89bb878f"

  url "https://matthewmerino.com/agent-lume/releases/AgentLume-1.0.9.dmg"
  name "Agent Lume"
  desc "Quiet ambient lighting for AI coding agents on macOS"
  homepage "https://matthewmerino.com/agent-lume/"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Agent Lume.app"

  uninstall quit: "com.matthewmerino.agentlume"

  zap trash: [
    "~/.agent-lume",
    "~/Library/Application Support/Agent Lume",
    "~/Library/Caches/com.matthewmerino.agentlume",
    "~/Library/Preferences/com.matthewmerino.agentlume.plist",
  ]
end
