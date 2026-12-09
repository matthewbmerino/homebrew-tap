cask "agent-lume" do
  version "1.0.4,15"
  sha256 "7f00709bff76ace095450118eb200f0c9a48c31148e738b199f18a2780192488"

  url "https://matthewmerino.com/agent-lume/releases/AgentLume-1.0.4.dmg"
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
