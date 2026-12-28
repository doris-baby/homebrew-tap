cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "15a47e610d927fd710d70fba9cab117c1cc9e7d40a85ce7c8aac7bf8fedfb9e4",
         intel: "c23428ac44362744c46ee47968c783f06841bfcbe6517e7ff7b04106860f0414"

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
