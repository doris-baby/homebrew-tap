cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.7"
  sha256 arm:   "5087d0c98582d5b661d03589656ee476fc56b0985551fa1a46b9b937f0f129f9",
         intel: "62487d031847ac960400f9e2a5bb6533f67a5870ad06649155862ee446f5efb8"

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
