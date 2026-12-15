cask "forge-rust" do
  version "0.1.0"
  sha256 "9935f5cceba7f2c7be67c53311ae77b799a44d142a9b3248c665427867e61e5a"

  url "https://github.com/TANK-12/forge-releases/releases/download/forge-rust-v#{version}/Forge-Rust-#{version}-macos-universal.dmg"
  name "Forge Rust"
  desc "Local desktop workspace for files, notes, media and creative tools"
  homepage "https://github.com/TANK-12/forge-releases/releases/tag/forge-rust-v0.1.0"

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
