cask "callmate-au" do
  version "0.1.0"
  sha256 "36979bc1b756b996e1c51ea4d18b7485eeba2bcba38bca8f0399bd2c508fc71f"

  url "https://github.com/TANK-12/forge-releases/releases/download/forge-rust-v0.1.0/callmate-#{version}-macos-universal.dmg"
  name "CallMate AU"
  desc "Offline phone receptionist simulator for Australian trades"
  homepage "https://github.com/TANK-12/forge-releases/releases/tag/forge-rust-v0.1.0"

  depends_on macos: ">= :ventura"

  binary "callmate/callmate"

  caveats <<~EOS
    This build has an ad hoc signature and no Apple notarization.
    The interactive desktop is untested on a physical Mac.
  EOS
end
