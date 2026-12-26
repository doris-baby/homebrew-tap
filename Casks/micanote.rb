cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "6b2383a28e8757165a4211136ca09f2c9c9f890311fc820a88e97141ac88c80a",
         intel: "2a0654f7b6174258d44d4104e05ee056d1e0d2fd9330c1d057a627194cd14c37"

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
