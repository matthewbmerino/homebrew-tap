cask "agent-lume" do
  version "1.0.2,13"
  sha256 "9ba81e31e7280458bff33bce1eda813ce3e9ff12dcfe0a8aeabd492cb7b24d3f"

  url "https://matthewmerino.com/agent-lume/releases/AgentLume-1.0.2.dmg"
  name "Agent Lume"
  desc "Quiet ambient lighting for AI coding agents on macOS"
  homepage "https://matthewmerino.com/agent-lume/"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Agent Lume.app"

  uninstall quit: "com.matthewmerino.agentlume"

  zap trash: [
    "~/Library/Application Support/Agent Lume",
    "~/Library/Caches/com.matthewmerino.agentlume",
    "~/Library/Preferences/com.matthewmerino.agentlume.plist",
  ]
end
