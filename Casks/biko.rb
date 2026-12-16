cask "biko" do
  version "0.4.0"
  sha256 "cbd5cf0f75e4f2d2db51f60b8bf2760244e4b0f4d02e08ea9f40fdbb50f42bd0"

  url "https://github.com/lightningboltemoji/biko/releases/download/v#{version}/biko-#{version}.zip"
  name "bikō"
  desc "End-to-end encrypted Markdown notes"
  homepage "https://github.com/lightningboltemoji/biko"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "lightningboltemoji/tap/biko@tip"
  depends_on arch:  :arm64
  depends_on macos: :tahoe

  app "bikō.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/bikō.app"]
  end

  uninstall quit: "zip.tanner.biko"

  zap trash: [
    "~/Library/Application Support/biko",
    "~/Library/Caches/zip.tanner.biko",
    "~/Library/Containers/zip.tanner.biko.ShareExtension",
    "~/Library/HTTPStorages/zip.tanner.biko",
    "~/Library/Preferences/zip.tanner.biko.plist",
    "~/Library/Saved Application State/zip.tanner.biko.savedState",
  ]
end
