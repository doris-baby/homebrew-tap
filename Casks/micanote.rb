cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.8"
  sha256 arm:   "547b7d5357eb3f60c05e15eaa8207b0239ffdf02d083f19b3ff34e74dec449cd",
         intel: "f0139f9b2f1295fdd23bbc4f6b419f142c8ec0c5d32d1ae1a72b93ff1b98ce5c"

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
