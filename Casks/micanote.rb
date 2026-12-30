cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.9"
  sha256 arm:   "4f23d3cd65e720264e06e3fa8bd19c81122e6916fb19ddf6816703b08974a047",
         intel: "bb937bccf0f4527d1f774e81f011f0c58b0222c05a733caacae6d639c078c853"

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
