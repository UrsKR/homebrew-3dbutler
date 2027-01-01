cask "3dbutler" do
  version "1.6.0"
  sha256 arm:          "74b2819d78ef475fbda6506ed47030b013415d4027a0beb4c5a876b877833de5",
         intel:        "74b2819d78ef475fbda6506ed47030b013415d4027a0beb4c5a876b877833de5",
         x86_64_linux: "547d68bcb13ee0e7f332763beada9f31b5952c00a82219f427df0f4725c24c67"

  on_macos do
    url "https://github.com/UrsKR/3dbutler/releases/download/v#{version}/3D-Butler-#{version}.dmg"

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
  on_linux do
    url "https://github.com/UrsKR/3dbutler/releases/download/v#{version}/3D-Butler-#{version}-x86_64.flatpak"

    depends_on arch: :x86_64
    container type: :naked

    # Homebrew has no stanza for a Flatpak, so the system's flatpak installs the file. An installed copy, also one
    # installed by hand, is removed first: flatpak refuses to install the same version again. The settings stay.
    installer script: {
      executable: "/bin/sh",
      args:       [
        "-euc",
        <<~SH,
          if ! command -v flatpak >/dev/null; then
            echo "3D Butler needs Flatpak. Install the package flatpak of your distribution first." >&2
            exit 1
          fi
          flatpak uninstall --user --noninteractive io.github.urskr.threedbutler-app 2>/dev/null || true
          flatpak install --user --noninteractive "$1"
        SH
        "sh",
        "#{staged_path}/3D-Butler-#{version}-x86_64.flatpak",
      ],
    }

    # Not must_succeed: it may have been removed with flatpak already.
    uninstall script: {
      executable:   "flatpak",
      args:         ["uninstall", "--user", "--noninteractive", "io.github.urskr.threedbutler-app"],
      must_succeed: false,
    }

    zap trash: "~/.var/app/io.github.urskr.threedbutler-app"
  end

  name "3D Butler"
  desc "Locally run manager for 3D printing models"
  homepage "https://github.com/UrsKR/3dbutler"

  livecheck do
    url :url
    strategy :github_latest
  end
end
