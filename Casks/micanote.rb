cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.6"
  sha256 arm:   "f3ab225313be0652cd96fc509b30321a7d36305a16a9f483b7c85e1cb17eb2cf",
         intel: "b34563ec47fc4f7bf14143eab969db53b3cfb8c1c005da44c2149223608e7e73"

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
