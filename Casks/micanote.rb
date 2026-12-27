cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "16d2ad5ff2a5e01d03701eab639122f4d6e76bcc38a8436b52b17fffe9ab594b",
         intel: "5b6135718c461c34bd2b3a42d5681f4e5754e8c550857cea46df824c2bec45cd"

  url "https://github.com/doris-baby/mica-note/releases/download/v#{version}/MicaNote_#{version}_#{arch}.dmg",
      verified: "github.com/doris-baby/mica-note/"
  name "MicaNote"
  desc "Fast, 100% local-first notes with quiet audio recording and AI takeaways"
  homepage "https://micanote.com/"

  depends_on macos: ">= :ventura"

  app "MicaNote.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/MicaNote.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/MicaNote",
    "~/Library/Caches/com.micanote.app",
    "~/Library/Preferences/com.micanote.app.plist",
  ]
end
