cask "biko@tip" do
  version :latest
  sha256 :no_check

  url "https://github.com/lightningboltemoji/biko/releases/download/tip/biko-tip.zip"
  name "bikō"
  desc "End-to-end encrypted Markdown notes (tip)"
  homepage "https://github.com/lightningboltemoji/biko"

  conflicts_with cask: "lightningboltemoji/tap/biko"
  depends_on arch:  :arm64
  depends_on macos: :tahoe

  app "Biko.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Biko.app"]
  end

  uninstall quit: "zip.tanner.biko"

  zap trash: [
    "~/Library/Application Support/Biko",
    "~/Library/Caches/zip.tanner.biko",
    "~/Library/Containers/zip.tanner.biko.ShareExtension",
    "~/Library/HTTPStorages/zip.tanner.biko",
    "~/Library/Preferences/zip.tanner.biko.plist",
    "~/Library/Saved Application State/zip.tanner.biko.savedState",
  ]

  caveats do
    <<~EOS
      the tip build may be unstable. versioned release is suggested.
    EOS
  end
end
