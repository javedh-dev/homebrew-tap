cask "toaddeck" do
  version "0.1.0"
  sha256 "d17029c7b0db81e6abcc47b816a01bc97947f6c9e84251266f485899a6c86f88"

  url "https://github.com/javedh-dev/ToadDeck/releases/download/v#{version}/ToadDeck-#{version}.zip"
  name "ToadDeck"
  desc "Give your mouse's extra buttons new jobs"
  homepage "https://github.com/javedh-dev/ToadDeck"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ToadDeck.app"

  # ToadDeck isn't notarized (that needs a paid Apple developer account), so without this macOS
  # would block the first launch. Only this app's quarantine flag is removed.
  postflight_steps do
    run "/usr/bin/xattr", args:           ["-dr", "com.apple.quarantine", "{{appdir}}/ToadDeck.app"],
                          writable_paths: ["{{appdir}}/ToadDeck.app"]
  end

  uninstall quit: "dev.toaddeck.app"

  zap trash: [
    "~/Library/Application Support/ToadDeck",
    "~/Library/Preferences/dev.toaddeck.app.plist",
  ]
end
