# Template for Casks/nacho-viewer.rb in nuncaeslupus/homebrew-tap (S-4 T8).
# channels.yml fills 0.1.12, 33445ba19708b2f03b4c9a513ecda74199bf3a8a785936408de2c2ff505c5477 and Nacho.Viewer_0.1.12_universal.dmg (the Release asset's name) for each release.
cask "nacho-viewer" do
  version "0.1.12"
  sha256 "33445ba19708b2f03b4c9a513ecda74199bf3a8a785936408de2c2ff505c5477"

  url "https://github.com/nuncaeslupus/nacho-viewer/releases/download/v#{version}/Nacho.Viewer_0.1.12_universal.dmg"
  name "Nacho Viewer"
  desc "Markdown viewer and reader, beautifully printed"
  homepage "https://github.com/nuncaeslupus/nacho-viewer"

  # The app updates itself in place.
  auto_updates true

  app "Nacho Viewer.app"

  zap trash: [
    "~/Library/Application Support/io.github.nuncaeslupus.NachoViewer",
    "~/Library/Application Support/nacho-viewer",
    "~/Library/Caches/io.github.nuncaeslupus.NachoViewer",
    "~/Library/WebKit/io.github.nuncaeslupus.NachoViewer",
  ]

  caveats <<~EOS
    Nacho Viewer is not notarized by Apple. If macOS refuses to open it, open
    System Settings > Privacy & Security and click "Open Anyway". macOS may ask
    again after an update.
  EOS
end
