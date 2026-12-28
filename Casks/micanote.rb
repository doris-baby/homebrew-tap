cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.9"
  sha256 arm:   "01b2b49d00493b7cc0a8ed214176c47c2156790475cf329ff3d6bb414a3f9667",
         intel: "a276ec82b4205508a1ffabb4ce4269e019686d1db800e8982323ef334e12881c"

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
