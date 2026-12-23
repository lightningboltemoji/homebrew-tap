cask "pester" do
  version "0.1.0"
  sha256 "5aeae18c4839e765a1c1c703fe7f34f90dcb8b96ea936479f05c7020c451d372"

  url "https://github.com/lightningboltemoji/pester/releases/download/v#{version}/pester-#{version}.zip"
  name "pester"
  desc "Keep the Wi-Fi radio awake by pinging your router"
  homepage "https://github.com/lightningboltemoji/pester"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "lightningboltemoji/tap/pester@tip"
  depends_on arch:  :arm64
  depends_on macos: :ventura

  binary "pester"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/pester"]
  end

  zap trash: [
    "~/.config/pester",
    "~/Library/Application Support/pester",
    "~/Library/Logs/pester.log",
  ]

  caveats do
    <<~EOS
      run `pester install` to start the background agent.
    EOS
  end
end
