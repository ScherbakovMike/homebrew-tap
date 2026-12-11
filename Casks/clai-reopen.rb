cask "clai-reopen" do
  arch arm: "arm64", intel: "x64"

  version "0.6.2"
  sha256 arm:   "3faf45eaa567cacd088ab9a792c36a71b4ff520df841890ec57d95c07b408395",
         intel: "6a277e1cee6468833b2c5b0b9b7183ea91132bd0a0b08bc60d1fd35b797fbbe8"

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
