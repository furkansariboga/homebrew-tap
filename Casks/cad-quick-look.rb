cask "cad-quick-look" do
  version "1.0.1"
  sha256 "3de14a321917816254987a17d3cd2db19980bf7654d4ba95b4e532f556175c78"

  url "https://github.com/furkansariboga/cad-quick-look/releases/download/v#{version}/CADQuickLook-#{version}.zip"
  name "CAD Quick Look"
  desc "Quick Look preview and thumbnails for CAD and 3D files"
  homepage "https://github.com/furkansariboga/cad-quick-look"

  depends_on :macos

  app "CAD Quick Look.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper refuses to open it
  # while it has the quarantine mark of a download. This removes the mark from
  # this app only, before Homebrew moves it to the Applications folder. It does
  # not change any security setting of the Mac.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/CAD Quick Look.app"]
  end

  uninstall quit: "io.github.furkansariboga.CADQuickLook"

  zap trash: [
    "~/Library/Application Scripts/io.github.furkansariboga.CADQuickLook.*",
    "~/Library/Containers/io.github.furkansariboga.CADQuickLook.*",
    "~/Library/Preferences/io.github.furkansariboga.CADQuickLook.plist",
  ]

  caveats <<~EOS
    Open the app once now, and once after each update. macOS finds its Quick Look
    extension only then:
      open "#{appdir}/CAD Quick Look.app"

    The app is not notarized by Apple. This cask removed the quarantine mark
    from this app, so Gatekeeper does not check it when it opens. No other app
    and no security setting is changed.

    If you turn on the switch for STL, OBJ and PLY in the app, turn it off
    before you uninstall. This gives these files back to Apple's viewer.
  EOS
end
