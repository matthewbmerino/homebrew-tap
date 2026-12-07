cask "agent-lume" do
  version "1.0.0,11"
  sha256 "857a18c481687889e3e929584b591b7a3bff9706e38e42667724f556bd895da9"

  url "https://matthewmerino.com/agent-lume/releases/AgentLume-1.0.0.dmg"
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
