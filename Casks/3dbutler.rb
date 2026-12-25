cask "3dbutler" do
  version "1.2.0"
  sha256 "976600d7e3447249d7d082151467254cb0571ca023bb547f99ff9498edec1217"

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
