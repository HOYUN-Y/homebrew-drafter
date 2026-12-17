cask "drafter" do
  version "0.1.18"
  sha256 "133e64ede4839a44cc614f006a76c8429acc07a01abe773e774ef6f6c319c89b"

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
