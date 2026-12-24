cask "fcstd-quick-look" do
  version "1.0.0"
  sha256 "00182bd8bd57777906026ae463e357b90ef7068effedf290546c5c51031038fb"

  url "https://github.com/furkansariboga/fcstd-quick-look/releases/download/v#{version}/FCStdQuickLook-#{version}.zip"
  name "FCStd Quick Look"
  desc "Quick Look preview and thumbnails for FreeCAD documents"
  homepage "https://github.com/furkansariboga/fcstd-quick-look"

  depends_on :macos

  app "FCStd Quick Look.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper refuses to open it
  # while it has the quarantine mark of a download. This removes the mark from
  # this app only, before Homebrew moves it to the Applications folder. It does
  # not change any security setting of the Mac.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/FCStd Quick Look.app"]
  end

  uninstall quit: "io.github.furkansariboga.FCStdQuickLook"

  zap trash: [
    "~/Library/Application Scripts/io.github.furkansariboga.FCStdQuickLook.*",
    "~/Library/Containers/io.github.furkansariboga.FCStdQuickLook.*",
    "~/Library/Preferences/io.github.furkansariboga.FCStdQuickLook.plist",
  ]

  caveats <<~EOS
    Open the app once now, and once after each update. macOS finds its Quick Look
    extension only then:
      open "#{appdir}/FCStd Quick Look.app"

    The app is not notarized by Apple. This cask removed the quarantine mark
    from this app, so Gatekeeper does not check it when it opens. No other app
    and no security setting is changed.

    If you turn on the switch for FreeCAD's own preview in the app, turn it off
    before you uninstall. This gives FreeCAD's preview back.
  EOS
end
