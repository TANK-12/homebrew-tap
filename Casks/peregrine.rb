cask "peregrine" do
  version "0.2.0"
  sha256 "0669341cdc962329253e60cd8abc9c341fe29755615175017431368703d348d0"

  url "https://github.com/TANK-12/forge-releases/releases/download/forge-rust-v0.1.0/peregrine-#{version}-macos-universal.dmg"
  name "Peregrine"
  desc "Game profiles, settings backups and performance tips"
  homepage "https://github.com/TANK-12/forge-releases/releases/tag/forge-rust-v0.1.0"

  depends_on macos: ">= :ventura"

  app "Peregrine.app"
  binary "#{appdir}/Peregrine.app/Contents/MacOS/peregrine-cli"

  caveats <<~EOS
    This build has an ad hoc signature and no Apple notarization.
    The interactive desktop is untested on a physical Mac.
  EOS
end
