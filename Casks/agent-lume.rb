cask "agent-lume" do
  version "1.0.1,12"
  sha256 "4757241e57e89ffa504b12f5298e04c58a776fc0b341373482e67875a50a4b57"

  url "https://matthewmerino.com/agent-lume/releases/AgentLume-1.0.1.dmg"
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
