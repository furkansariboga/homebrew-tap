cask "circuit-quick-look" do
  version "1.0.0"
  sha256 "d02aa2165f68d846385f2a0e706e5d4075a016b95b86662128c2577da0f44087"

  url "https://github.com/furkansariboga/circuit-quick-look/releases/download/v#{version}/CircuitQuickLook-#{version}.zip"
  name "Circuit Quick Look"
  desc "Quick Look preview and thumbnails for KiCad files"
  homepage "https://github.com/furkansariboga/circuit-quick-look"

  depends_on :macos

  app "Circuit Quick Look.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper refuses to open it
  # while it has the quarantine mark of a download. This removes the mark from
  # this app only, before Homebrew moves it to the Applications folder. It does
  # not change any security setting of the Mac.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Circuit Quick Look.app"]
  end

  uninstall quit: "io.github.furkansariboga.CircuitQuickLook"

  zap trash: [
    "~/Library/Application Scripts/io.github.furkansariboga.CircuitQuickLook.*",
    "~/Library/Containers/io.github.furkansariboga.CircuitQuickLook.*",
    "~/Library/Preferences/io.github.furkansariboga.CircuitQuickLook.plist",
  ]

  caveats <<~EOS
    Open the app once now, and once after each update. macOS finds its Quick Look
    extension only then:
      open "#{appdir}/Circuit Quick Look.app"

    The app is not notarized by Apple. This cask removed the quarantine mark
    from this app, so Gatekeeper does not check it when it opens. No other app
    and no security setting is changed.
  EOS
end
