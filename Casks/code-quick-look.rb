cask "code-quick-look" do
  version "1.0.0"
  sha256 "d54ae15020d56f36fb67cfe5639d44cd470a105255990c829030759b5a54d7ab"

  url "https://github.com/furkansariboga/code-quick-look/releases/download/v#{version}/CodeQuickLook-#{version}.zip"
  name "Code Quick Look"
  desc "Quick Look preview and thumbnails for source code and config files"
  homepage "https://github.com/furkansariboga/code-quick-look"

  depends_on :macos

  app "Code Quick Look.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper refuses to open it
  # while it has the quarantine mark of a download. This removes the mark from
  # this app only, before Homebrew moves it to the Applications folder. It does
  # not change any security setting of the Mac.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Code Quick Look.app"]
  end

  uninstall quit: "io.github.furkansariboga.CodeQuickLook"

  zap trash: [
    "~/Library/Application Scripts/io.github.furkansariboga.CodeQuickLook.*",
    "~/Library/Containers/io.github.furkansariboga.CodeQuickLook.*",
    "~/Library/Preferences/io.github.furkansariboga.CodeQuickLook.plist",
  ]

  caveats <<~EOS
    Open the app once now, and once after each update. macOS finds its Quick Look
    extension only then:
      open "#{appdir}/Code Quick Look.app"

    The app is not notarized by Apple. This cask removed the quarantine mark
    from this app, so Gatekeeper does not check it when it opens. No other app
    and no security setting is changed.
  EOS
end
