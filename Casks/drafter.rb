cask "drafter" do
  version "0.1.22"
  sha256 "6c4bcce0c0c46b01392f26a43b145553702f906506e55a4503d6689fa5a749e6"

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
