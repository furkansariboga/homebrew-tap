cask "mesh-quick-look" do
  version "1.0.1"
  sha256 "d209aa05ea61e1219695933d800805ae63dfb4aa356193b573528a41ef93c489"

  url "https://github.com/furkansariboga/mesh-quick-look/releases/download/v#{version}/MeshQuickLook-#{version}.zip"
  name "Mesh Quick Look"
  desc "Quick Look preview and thumbnails for simulation meshes and results"
  homepage "https://github.com/furkansariboga/mesh-quick-look"

  depends_on :macos

  app "Mesh Quick Look.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper refuses to open it
  # while it has the quarantine mark of a download. This removes the mark from
  # this app only, before Homebrew moves it to the Applications folder. It does
  # not change any security setting of the Mac.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Mesh Quick Look.app"]
  end

  uninstall quit: "io.github.furkansariboga.MeshQuickLook"

  zap trash: [
    "~/Library/Application Scripts/io.github.furkansariboga.MeshQuickLook.*",
    "~/Library/Containers/io.github.furkansariboga.MeshQuickLook.*",
    "~/Library/Preferences/io.github.furkansariboga.MeshQuickLook.plist",
  ]

  caveats <<~EOS
    Open the app once now, and once after each update. macOS finds its Quick Look
    extension only then:
      open "#{appdir}/Mesh Quick Look.app"

    The app is not notarized by Apple. This cask removed the quarantine mark
    from this app, so Gatekeeper does not check it when it opens. No other app
    and no security setting is changed.
  EOS
end
