cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "88459b4879739aa0de30159dbae66bcaf0c7524ea0c77f5863ba802cbbff82d0",
         intel: "e3356d32b3b5fbef61d7cf99a874b3d0c5baf2356356225ba9aa1d402f065ffc"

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
