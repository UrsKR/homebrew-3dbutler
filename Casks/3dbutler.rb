cask "3dbutler" do
  version "1.5.0"
  sha256 "14ba72d27bac6bca0066b37461b1e8f4cf18ea8d22cb6d7e3204ceccc6d40c3f"

  url "https://github.com/UrsKR/3dbutler/releases/download/v#{version}/3D-Butler-#{version}.dmg"
  name "3D Butler"
  desc "Locally run manager for 3D printing models"
  homepage "https://github.com/UrsKR/3dbutler"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "3D Butler.app"

  zap trash: [
    "~/Library/Application Support/3DButler",
    "~/Library/Caches/3DButler",
    "~/Library/Caches/io.github.urskr.threedbutler-app",
    "~/Library/HTTPStorages/io.github.urskr.threedbutler-app.binarycookies",
    "~/Library/WebKit/io.github.urskr.threedbutler-app",
  ]

  caveats <<~EOS
    3D Butler is unsigned. On first launch, macOS refuses to open it:
    open System Settings > Privacy & Security and click "Open Anyway" once.
  EOS
end
