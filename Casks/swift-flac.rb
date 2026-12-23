cask "swift-flac" do
  version "1.0.4"
  sha256 "dc8e515ecac7f651e2b396113f3711728fdf54f081249247761b99e544ab6d7d"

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
