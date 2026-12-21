cask "swift-flac" do
  version "1.0.1"
  sha256 "401d4de58f680b2e0ee25eb097cac09c88c0a56a4cd2201e54586123b76e1e6c"

  url "https://github.com/ardhitama/homebrew-tap/releases/download/swift-flac-v#{version}/swift-flac-macos.tar.gz"
  name "SwiftFLAC"
  desc "Lossless RFC 9639 FLAC batch converter app and CLI for Apple Silicon"
  homepage "https://github.com/ardhitama/swift-flac"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "SwiftFLAC.app"
  binary "SwiftFLAC.app/Contents/Helpers/swift-flac"

  uninstall quit: "com.ardhitama.swift-flac"

  zap trash: [
    "~/Library/Application Support/SwiftFLAC",
    "~/Library/Preferences/com.ardhitama.swift-flac.plist",
  ]
end
