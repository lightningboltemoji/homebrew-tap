cask "dispctl" do
  version "0.1.0"
  sha256 "b7b9fa1f002bf7366b94b013ba30e1fde245640f76c10b03bfaf2d136e23e6ab"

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
