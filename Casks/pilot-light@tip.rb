cask "pilot-light@tip" do
  version :latest
  sha256 :no_check

  url "https://github.com/lightningboltemoji/pilot-light/releases/download/tip/pilot-light-tip.zip"
  name "pilot-light"
  desc "Fix 120 Hz stutter on 5K displays by keeping the GPU awake"
  homepage "https://github.com/lightningboltemoji/pilot-light"

  conflicts_with cask: "lightningboltemoji/tap/pilot-light"
  depends_on arch:  :arm64
  depends_on macos: :tahoe

  binary "pilot-light"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/pilot-light"]
  end

  zap trash: [
    "~/Library/Application Support/pilot-light",
    "~/Library/Logs/pilot-light.log",
  ]

  caveats do
    <<~EOS
      run `pilot-light install` to start the background agent.
      the tip build may be unstable. versioned release is suggested.
    EOS
  end
end
