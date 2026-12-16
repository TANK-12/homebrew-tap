cask "forge-rust" do
  version "0.1.2"
  sha256 "3a905739694c156fa66ab65b088a20cd353f4fa2f032aee4619cbd3cdf87530b"

  url "https://github.com/TANK-12/forge-releases/releases/download/forge-rust-v#{version}/Forge-Rust-#{version}-macos-universal.dmg"
  name "Forge Rust"
  desc "Local desktop workspace for files, notes, media and creative tools"
  homepage "https://github.com/TANK-12/forge-releases/releases/tag/forge-rust-v0.1.2"

  depends_on macos: :ventura

  app "Forge Rust.app"
  binary "forge-rust"

  # macOS reports a symlink as the executable path. Launch from the bundle
  # so the command finds the same Resources folder as the desktop app.
  if self.class.method_defined?(:preflight_steps)
    preflight_steps do
      run "/bin/bash",
          args: [
            "-c",
            <<~'SH',
              set -eu
              printf '#!/bin/bash\nexec %q "$@"\n' "$1" > "$2"
              /bin/chmod 0755 "$2"
            SH
            "forge-rust",
            "{{appdir}}/Forge Rust.app/Contents/MacOS/forge-rust",
            "{{staged_path}}/forge-rust",
          ]
    end
  else
    preflight do
      require "shellwords"
      program = "#{appdir}/Forge Rust.app/Contents/MacOS/forge-rust"
      launcher = staged_path/"forge-rust"
      launcher.write <<~SH
        #!/bin/sh
        exec #{Shellwords.escape(program)} "$@"
      SH
      launcher.chmod 0755
    end
  end

  caveats <<~EOS
    This build is unsigned by a Developer ID and has no Apple notarization.
    The interactive desktop is untested on a physical Mac.
    Uninstalling keeps your documents and settings.
  EOS
end
