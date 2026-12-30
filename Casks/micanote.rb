cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.4"
  sha256 arm:   "7c01dc13b85239aa6f3c8a511fe1bcc90243a2f795685a547edb9638ba39a123",
         intel: "4249088f8ad398035dd1c7f779d37da23aff451b58a1de1a84eb646cfa35290d"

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
