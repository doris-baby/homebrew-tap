cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "25f361cfddf624cf3e47e9cc6af3686b84c8a2008ade2b0658fc2f180e207124",
         intel: "603bb2145fe8e66d44003e87c762febe7bfb399d5d096287ffe262ea1855eb84"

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
