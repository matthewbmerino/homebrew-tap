cask "agent-lume" do
  version "1.0.8,19"
  sha256 "b4b5e087e8f81825547e39a5891531629e0eacc9406366e79c21e8122e3af7db"

  url "https://matthewmerino.com/agent-lume/releases/AgentLume-1.0.8.dmg"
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
