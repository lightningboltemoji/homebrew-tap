cask "biko" do
  version "0.1.2"
  sha256 "f2bf815aaff48597a48268120169948eaacef5936c8f21d581309421e1996587"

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
end
