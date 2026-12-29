cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.3"
  sha256 arm:   "5fa215e24c4cf10022f7932b106224864bb5ec97e41dfafed276610e10af8cf5",
         intel: "8685639bbe72706c524acc5e9f81677e3294f422e0236175b8ceb0fe4be6018c"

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
