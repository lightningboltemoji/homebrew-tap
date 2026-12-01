cask "dispctl" do
  version "0.1.1"
  sha256 "b9bdb48dc658d265ff25d00d4f81b4382ae9624b64003dd6c2870fcad28e8c1a"

  url "https://github.com/lightningboltemoji/dispctl/releases/download/v#{version}/dispctl-#{version}.zip"
  name "dispctl"
  desc "Switch individual displays on and off"
  homepage "https://github.com/lightningboltemoji/dispctl"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "lightningboltemoji/tap/dispctl@tip"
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
    EOS
  end
end
