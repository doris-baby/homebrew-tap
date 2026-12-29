cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "fc1398b81a8405094e65292056b0d207b243ed3dfb6463a43aa48ccc165cacce",
         intel: "2372630263cd26796818f424ea97db22ab2a3ae614899088db2bfbfbcff4d1ad"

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
