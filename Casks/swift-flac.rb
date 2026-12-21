cask "swift-flac" do
  version "1.0.2"
  sha256 "825dd92dcbd23e852f4ee5c57b737acd90f88d5a76f79be9eab6aea6ec6c00b5"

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
