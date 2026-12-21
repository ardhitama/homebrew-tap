cask "swift-flac" do
  version "1.0.3"
  sha256 "6f50e3c92ce3c93d342c17144c59725e07c6aea894c113b9c9b1902500f39918"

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
