cask "drafter" do
  version "0.1.0"
  sha256 "225be43d753ca01b5c9bf3fe07eb41d942dbf4107e730bf75198f9ff28ff86ac"

  url "https://github.com/HOYUN-Y/drafter-releases/releases/download/v#{version}/Drafter-#{version}.dmg"
  name "Drafter"
  desc "Local editor for Markdown, text, and rich text documents"
  homepage "https://github.com/HOYUN-Y/drafter-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Drafter.app"

  caveats <<~EOS
    macOS may request approval on first launch. Drafter uses ad-hoc signing
    and is distributed without Apple notarization.
  EOS
end
