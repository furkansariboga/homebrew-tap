cask "data-quick-look" do
  version "1.0.0"
  sha256 "70807c566118cb20b5a524137f43d4235c51fb12229836a7f0fe5386f392f091"

  url "https://github.com/furkansariboga/data-quick-look/releases/download/v#{version}/DataQuickLook-#{version}.zip"
  name "Data Quick Look"
  desc "Quick Look preview for SQLite, Parquet and HDF5 files"
  homepage "https://github.com/furkansariboga/data-quick-look"

  depends_on :macos

  app "Data Quick Look.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper refuses to open it
  # while it has the quarantine mark of a download. This removes the mark from
  # this app only, before Homebrew moves it to the Applications folder. It does
  # not change any security setting of the Mac.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Data Quick Look.app"]
  end

  uninstall quit: "io.github.furkansariboga.DataQuickLook"

  zap trash: [
    "~/Library/Application Scripts/io.github.furkansariboga.DataQuickLook.*",
    "~/Library/Containers/io.github.furkansariboga.DataQuickLook.*",
    "~/Library/Preferences/io.github.furkansariboga.DataQuickLook.plist",
  ]

  caveats <<~EOS
    Open the app once now, and once after each update. macOS finds its Quick Look
    extension only then:
      open "#{appdir}/Data Quick Look.app"

    The app is not notarized by Apple. This cask removed the quarantine mark
    from this app, so Gatekeeper does not check it when it opens. No other app
    and no security setting is changed.
  EOS
end
