cask "agent-lume" do
  version "1.0.5,16"
  sha256 "51368db022ea18b864646bc6a8ca4c8e253ba98985750334a15746c1486c1238"

  url "https://matthewmerino.com/agent-lume/releases/AgentLume-1.0.5.dmg"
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
