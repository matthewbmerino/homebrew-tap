cask "agent-lume" do
  version "1.0.6,17"
  sha256 "d89ccf574b71b96b646d47234825bdf8ee24da992a32cc974fc26c05a7c798ee"

  url "https://matthewmerino.com/agent-lume/releases/AgentLume-1.0.6.dmg"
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
