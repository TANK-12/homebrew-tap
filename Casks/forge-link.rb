cask "forge-link" do
  version "0.1.0"
  sha256 "da9681d13bd0198f4df99f6b9eca8dd32c75259d8a42e71047c352eb2578505b"

  url "https://github.com/TANK-12/forge-releases/releases/download/forge-rust-v0.1.0/forge-link-#{version}-macos-universal.dmg"
  name "Forge Link"
  desc "Command-line transport for paired Forge devices"
  homepage "https://github.com/TANK-12/forge-releases/releases/tag/forge-rust-v0.1.0"

  depends_on macos: ">= :ventura"

  binary "forge-link/forge-link"

  caveats <<~EOS
    This build has an ad hoc signature and no Apple notarization.
    The interactive desktop is untested on a physical Mac.
  EOS
end
