cask "agent-lume" do
  version "1.0.7,18"
  sha256 "74d79982166b06c51b01622838e7c00a7cc866ee3e37d3f642b7cbd1df172756"

  url "https://matthewmerino.com/agent-lume/releases/AgentLume-1.0.7.dmg"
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
