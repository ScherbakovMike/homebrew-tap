cask "clai-reopen" do
  arch arm: "arm64", intel: "x64"

  version "0.6.3"
  sha256 arm:   "f232e4d2bf64e8c6d5c1a6443603668270c135a2bbb3c0aeb1b68f744a3bdf75",
         intel: "b3063201030864c65fc2013f0cebe555ef7bb4e3a41acf35a67dce05f7b6805c"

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
