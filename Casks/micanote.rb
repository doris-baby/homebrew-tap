cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "8591f6323b7feae5e5c57005f4c5b95c1859904541dfc457bb0b51d17b2c6002",
         intel: "9cbfbb304122810f9094b55a218d7ef7d138ddde9903580a40fdf30ab558b5ab"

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
