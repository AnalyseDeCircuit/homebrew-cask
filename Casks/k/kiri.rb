cask "kiri" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "efa89acd6fa0223b417a23d36e86eaa3f03c32f5ec348b15ab9a0ac703ef1282",
         intel: "3e5edd4b944a5de487cdecf3c3900e5c072e4744a58cb121817aeb9b6953e03d"

  url "https://github.com/libracoder/kiri/releases/download/v#{version}/Kiri-#{version}-#{arch}.dmg"
  name "Kiri"
  desc "Container runtime that runs Docker images in a Linux VM"
  homepage "https://runkiri.com/"

  auto_updates true
  depends_on macos: :sonoma

  app "Kiri.app"
  binary "#{appdir}/Kiri.app/Contents/MacOS/kiri"

  uninstall launchctl: [
              "dev.kiri.daemon",
              "dev.kiri.docker-socket",
            ],
            quit:      "dev.kiri.app",
            script:    {
              executable: "#{appdir}/Kiri.app/Contents/MacOS/kiri",
              args:       ["setup", "--uninstall"],
            },
            delete:    "~/Library/LaunchAgents/dev.kiri.daemon.plist"

  zap trash: [
        "~/.kiri",
        "~/Library/Application Support/Kiri",
        "~/Library/Caches/dev.kiri.app",
        "~/Library/LaunchAgents/dev.kiri.daemon.plist",
        "~/Library/WebKit/dev.kiri.app",
      ],
      rmdir: "~/Kiri"

  caveats "Open the Kiri app to finish setup."
end
