cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.2"
  sha256 arm:   "34d7ddf2ab3aa246b23df613883002b10e55b1c2ffd6fd8ddfae2fee51bbeb3d",
         intel: "878572f11db11bc59f596f32a2794c1561d117bc3e6332d1e5dcb647e3b5deed"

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
