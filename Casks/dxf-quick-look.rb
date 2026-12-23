cask "dxf-quick-look" do
  version "1.0.0"
  sha256 "acf4284126a83fa4a11ea9b9571e607f785338bfc96ca255804a0e7e3ddd3b6b"

  url "https://github.com/furkansariboga/dxf-quick-look/releases/download/v#{version}/DXFQuickLook-#{version}.zip"
  name "DXF Quick Look"
  desc "Quick Look preview and thumbnails for DXF drawings"
  homepage "https://github.com/furkansariboga/dxf-quick-look"

  depends_on :macos

  app "DXF Quick Look.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper refuses to open it
  # while it has the quarantine mark of a download. This removes the mark from
  # this app only, before Homebrew moves it to the Applications folder. It does
  # not change any security setting of the Mac.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/DXF Quick Look.app"]
  end

  uninstall quit: "io.github.furkansariboga.DXFQuickLook"

  zap trash: [
    "~/Library/Application Scripts/io.github.furkansariboga.DXFQuickLook.*",
    "~/Library/Containers/io.github.furkansariboga.DXFQuickLook.*",
    "~/Library/Preferences/io.github.furkansariboga.DXFQuickLook.plist",
  ]

  caveats <<~EOS
    Open the app once now, and once after each update. macOS finds its Quick Look
    extension only then:
      open "#{appdir}/DXF Quick Look.app"

    The app is not notarized by Apple. This cask removed the quarantine mark
    from this app, so Gatekeeper does not check it when it opens. No other app
    and no security setting is changed.
  EOS
end
