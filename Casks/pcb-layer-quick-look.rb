cask "pcb-layer-quick-look" do
  version "1.0.0"
  sha256 "d742add96e7d06124aa517bcb24c5dd4781f0eff77c4d05277c5f1ddb391c973"

  url "https://github.com/furkansariboga/pcb-layer-quick-look/releases/download/v#{version}/PCBLayerQuickLook-#{version}.zip"
  name "PCB Layer Quick Look"
  desc "Quick Look preview and thumbnails for Gerber and Excellon files"
  homepage "https://github.com/furkansariboga/pcb-layer-quick-look"

  depends_on :macos

  app "PCB Layer Quick Look.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper refuses to open it
  # while it has the quarantine mark of a download. This removes the mark from
  # this app only, before Homebrew moves it to the Applications folder. It does
  # not change any security setting of the Mac.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/PCB Layer Quick Look.app"]
  end

  uninstall quit: "io.github.furkansariboga.PCBLayerQuickLook"

  zap trash: [
    "~/Library/Application Scripts/io.github.furkansariboga.PCBLayerQuickLook.*",
    "~/Library/Containers/io.github.furkansariboga.PCBLayerQuickLook.*",
    "~/Library/Preferences/io.github.furkansariboga.PCBLayerQuickLook.plist",
  ]

  caveats <<~EOS
    Open the app once now, and once after each update. macOS finds its Quick Look
    extension only then:
      open "#{appdir}/PCB Layer Quick Look.app"

    The app is not notarized by Apple. This cask removed the quarantine mark
    from this app, so Gatekeeper does not check it when it opens. No other app
    and no security setting is changed.
  EOS
end
