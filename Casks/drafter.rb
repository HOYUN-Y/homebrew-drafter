cask "drafter" do
  version "0.1.11"
  sha256 "a7fdedb89e103aaf6b9a0e89d92581807bd4304a21209e4237224a8c528057d2"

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
