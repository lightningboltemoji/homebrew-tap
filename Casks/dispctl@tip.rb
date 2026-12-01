cask "dispctl@tip" do
  version :latest
  sha256 :no_check

  url "https://github.com/lightningboltemoji/dispctl/releases/download/tip/dispctl-tip.zip"
  name "dispctl"
  desc "Switch individual displays on and off"
  homepage "https://github.com/lightningboltemoji/dispctl"

  conflicts_with cask: "lightningboltemoji/tap/dispctl"
  depends_on arch:  :arm64
  depends_on macos: :ventura

  binary "dispctl"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/dispctl"]
  end

  uninstall script: {
    executable:   "dispctl",
    args:         ["uninstall"],
    must_succeed: false,
  }

  zap trash: [
    "~/.config/dispctl",
    "~/Library/Application Support/dispctl",
    "~/Library/Logs/dispctl.log",
  ]

  caveats do
    <<~EOS
      run `dispctl install` to start the watchdog.
      the tip build may be unstable. versioned release is suggested.
    EOS
  end
end
