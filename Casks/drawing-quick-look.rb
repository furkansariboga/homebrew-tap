cask "drawing-quick-look" do
  version "1.0.2"
  sha256 "c67efe8cc07835684fb26582846e8ac6b6b2e89c82776a6d769f56e3e7d323ba"

  url "https://github.com/furkansariboga/drawing-quick-look/releases/download/v#{version}/DrawingQuickLook-#{version}.zip"
  name "Drawing Quick Look"
  desc "Quick Look preview and thumbnails for DXF drawings"
  homepage "https://github.com/furkansariboga/drawing-quick-look"

  depends_on :macos

  app "Drawing Quick Look.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper refuses to open it
  # while it has the quarantine mark of a download. This removes the mark from
  # this app only, before Homebrew moves it to the Applications folder. It does
  # not change any security setting of the Mac.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Drawing Quick Look.app"]
  end

  uninstall quit: "io.github.furkansariboga.DrawingQuickLook"

  zap trash: [
    "~/Library/Application Scripts/io.github.furkansariboga.DrawingQuickLook.*",
    "~/Library/Containers/io.github.furkansariboga.DrawingQuickLook.*",
    "~/Library/Preferences/io.github.furkansariboga.DrawingQuickLook.plist",
  ]

  caveats <<~EOS
    Open the app once now, and once after each update. macOS finds its Quick Look
    extension only then:
      open "#{appdir}/Drawing Quick Look.app"

    The app is not notarized by Apple. This cask removed the quarantine mark
    from this app, so Gatekeeper does not check it when it opens. No other app
    and no security setting is changed.
  EOS
end
