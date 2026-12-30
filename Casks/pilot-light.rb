cask "pilot-light" do
  version "0.1.0"
  sha256 "cde97b473aebd340ce0d20119035de558c05a2a3d92db2b0b2713d0307ada502"

  url "https://github.com/lightningboltemoji/pilot-light/releases/download/v#{version}/pilot-light-#{version}.zip"
  name "pilot-light"
  desc "Fix 120 Hz stutter on external 5K displays with M5 Pro, Max and Ultra"
  homepage "https://github.com/lightningboltemoji/pilot-light"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "lightningboltemoji/tap/pilot-light@tip"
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
    EOS
  end
end
