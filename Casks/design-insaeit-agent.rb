cask "design-insaeit-agent" do
  version "0.1.23"
  sha256 "2a595cac2fc9a6afadbd85dbee4f0a47e5be1494e2c7803ff2b0d8783497c29e" # replaced by scripts/release-macos.sh

  url "https://github.com/vineeth-arch/di-coding-agent/releases/download/v#{version}/Design-Insaeit-Agent-#{version}-arm64.dmg"
  name "Design Insaeit Agent"
  desc "Desktop coding agent"
  homepage "https://github.com/vineeth-arch/di-coding-agent"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Design Insaeit Agent.app"

  # Builds are ad-hoc signed (no Apple Developer ID), so drop the quarantine flag Gatekeeper would block on.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Design Insaeit Agent.app"],
        chdir:        "{{appdir}}",
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Design Insaeit Agent",
    "~/Library/Caches/com.designinsaeit.dicoding",
    "~/Library/Preferences/com.designinsaeit.dicoding.plist",
    "~/Library/Saved Application State/com.designinsaeit.dicoding.savedState",
  ]
end
