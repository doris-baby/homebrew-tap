cask "micanote" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.5"
  sha256 arm:   "d155b5d3d3393591f9815f36d44e44d1187a15e5a9a9d91d37d2a6b713af89c2",
         intel: "c22132102c5c5733a9a9bce6afba1ee2326c88c8240e330bff0107d90993d154"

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
