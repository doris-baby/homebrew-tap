cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.6"
  sha256 arm:   "a6f9a603d62cd464af3e3c828ccb37b57f41a81611e8c80f4d594e2f3e7c5b5e",
         intel: "fe9c1f65c549daf95c890ffc1dfa6cd584ffc3b19b2fa5f7328e37ad2e11eb51"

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
