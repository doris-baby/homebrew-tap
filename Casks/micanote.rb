cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.8"
  sha256 arm:   "7abe9dd1e966cedaee6c798b75177ccd45f7fb78021f9979dc4e8e5eff3dd429",
         intel: "3cdd4a32700ee30c2e51f0cfbdea63260b4b69817af16569e4bd8e84c80f3218"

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
