cask "gcode-quick-look" do
  version "1.0.1"
  sha256 "3be2ccabc38f3f38ee7a8615e9fc80b03354b2d55dd24abbca55bad4c664dcb1"

  url "https://github.com/furkansariboga/gcode-quick-look/releases/download/v#{version}/GCodeQuickLook-#{version}.zip"
  name "G-code Quick Look"
  desc "Quick Look preview and thumbnails for G-code tool paths"
  homepage "https://github.com/furkansariboga/gcode-quick-look"

  depends_on :macos

  app "G-code Quick Look.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper refuses to open it
  # while it has the quarantine mark of a download. This removes the mark from
  # this app only, before Homebrew moves it to the Applications folder. It does
  # not change any security setting of the Mac.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/G-code Quick Look.app"]
  end

  uninstall quit: "io.github.furkansariboga.GCodeQuickLook"

  zap trash: [
    "~/Library/Application Scripts/io.github.furkansariboga.GCodeQuickLook.*",
    "~/Library/Containers/io.github.furkansariboga.GCodeQuickLook.*",
    "~/Library/Preferences/io.github.furkansariboga.GCodeQuickLook.plist",
  ]

  caveats <<~EOS
    Open the app once now, and once after each update. macOS finds its Quick Look
    extension only then:
      open "#{appdir}/G-code Quick Look.app"

    The app is not notarized by Apple. This cask removed the quarantine mark
    from this app, so Gatekeeper does not check it when it opens. No other app
    and no security setting is changed.
  EOS
end
