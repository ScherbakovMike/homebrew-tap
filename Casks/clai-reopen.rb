cask "clai-reopen" do
  arch arm: "arm64", intel: "x64"

  version "0.6.1"
  sha256 arm:   "f70befdd1de92663dec1fa7d6eb5d5ab2a7d5918379b6a24d07e388f71e53dea",
         intel: "9df4a3ba62657c06220869575aea13a82f4f2afc53bf9eff3ee96fb68ea03801"

  url "https://github.com/ScherbakovMike/clai-reopen/releases/download/v#{version}/clai-reopen-#{version}-macos-#{arch}.zip"
  name "clai-reopen"
  desc "Reopen AI coding CLI sessions that were open before a restart"
  homepage "https://scherbakovmike.github.io/clai-reopen/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "clai-reopen/clai-reopen.app"
  binary "clai-reopen/clai-reopen"

  # Close a running clai-reopen, on upgrades too. `signal` needs no Automation permission, unlike `quit`.
  # Start at login stays through upgrades, so its LaunchAgent is only removed by --zap.
  uninstall on_upgrade: :signal,
            signal:     [
              ["TERM", "io.github.clai-reopen"],
              ["TERM", "io.github.clai-reopen.agent"],
            ]

  zap launchctl: "io.github.clai-reopen.agent",
      trash:     "~/Library/Application Support/clai-reopen"

  caveats <<~EOS
    clai-reopen isn't notarized by Apple. If macOS won't open it the first time, open it once, then go
    to System Settings → Privacy & Security and click Open Anyway. Or run:
      xattr -dr com.apple.quarantine "#{appdir}/clai-reopen.app"
  EOS
end
