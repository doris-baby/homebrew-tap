cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "917e0f4956bb991a8a71c286feae712f766c34d53630d863ab53e5bf92afd446",
         intel: "74c9263d8ec8989b698462dccb7ae5cbdbe47122c9849507d7a70b3a7fa698fa"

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
