cask "forge-rust" do
  version "0.1.4"
  sha256 "dbc4eb65b143a5ee79a9c2f9ba55c16b81d87c250e040e2d8c693d0143bc3be8"

  url "https://github.com/TANK-12/forge-releases/releases/download/forge-rust-v#{version}/Forge-Rust-#{version}-macos-universal.dmg"
  name "Forge Rust"
  desc "One fast native Rust desktop hosting 125+ built-in local apps"
  homepage "https://openzenith.app/forge-rust.html"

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

  if self.class.method_defined?(:postflight_steps)
    postflight_steps do
      run "/bin/sh",
          args: [
            "-c",
            '/usr/bin/xattr -dr com.apple.quarantine "$1" 2>/dev/null || true',
            "sh",
            "{{appdir}}/Forge Rust.app",
          ]
    end
  else
    postflight do
      system_command "/usr/bin/xattr",
                     args: ["-dr", "com.apple.quarantine", "#{appdir}/Forge Rust.app"],
                     must_succeed: false
    end
  end

  caveats <<~EOS
    Forge Rust is ad-hoc signed without an Apple Developer ID or notarization.
    This cask clears Apple quarantine from Forge Rust.app after install and upgrade.
    Uninstalling keeps your documents and settings.
  EOS
end
