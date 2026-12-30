cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.7"
  sha256 arm:   "9c810a6f5ec8524de64be3c4a37d32d90462e213613256b642b314de256a3c48",
         intel: "a2d8d06c19a7b2319e505e1389b8696613ea06165e3b6c458bb5d7dd08a341b3"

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
