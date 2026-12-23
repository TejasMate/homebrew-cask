cask "rustyfiles" do
  version "1.3.3"
  sha256 "2eb37b17ee1fa37c5e135ab15f0eb3c0a3222ea50c767823c18d51df6bfcf53e"

  url "https://github.com/gelenmedya/rustyfiles/releases/download/v#{version}/rustyfiles-mac.dmg"
  name "rustyfiles"
  desc "File manager written in Rust"
  homepage "https://github.com/gelenmedya/rustyfiles"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "rustyfiles.app"

  zap trash: [
        "~/Library/Application Support/rustyfiles",
        "~/Library/Caches/velopack/rustyfiles",
        "~/Library/Logs/rustyfiles",
        "~/Library/Preferences/com.rustyfiles.mac.plist",
      ],
      rmdir: "~/Library/Caches/velopack"
end
