cask "drafter" do
  version "0.1.8"
  sha256 "363384006cb1661009b18461fca6122eb84df6c8a9029c1a229077a9f9897062"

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
