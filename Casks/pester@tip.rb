cask "pester@tip" do
  version :latest
  sha256 :no_check

  url "https://github.com/lightningboltemoji/pester/releases/download/tip/pester-tip.zip"
  name "pester"
  desc "Keep the Wi-Fi radio awake by pinging your router"
  homepage "https://github.com/lightningboltemoji/pester"

  conflicts_with cask: "lightningboltemoji/tap/pester"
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
      the tip build may be unstable. versioned release is suggested.
    EOS
  end
end
