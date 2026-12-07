cask "agent-lume" do
  version "1.0.3,14"
  sha256 "75f5984eab8de104db6aebe54189089d72234913e3bf4d6792929cca45e5665d"

  url "https://matthewmerino.com/agent-lume/releases/AgentLume-1.0.3.dmg"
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
