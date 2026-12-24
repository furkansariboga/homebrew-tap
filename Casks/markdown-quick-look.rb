cask "markdown-quick-look" do
  version "1.0.0"
  sha256 "5c1259e1ae43e5ebe0b6aa1d1bbc2bb4820fbbf7af4f1e8199934ed462cb169e"

  url "https://github.com/furkansariboga/markdown-quick-look/releases/download/v#{version}/MarkdownQuickLook-#{version}.zip"
  name "Markdown Quick Look"
  desc "Quick Look preview and thumbnails for Markdown files"
  homepage "https://github.com/furkansariboga/markdown-quick-look"

  depends_on :macos

  app "Markdown Quick Look.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper refuses to open it
  # while it has the quarantine mark of a download. This removes the mark from
  # this app only, before Homebrew moves it to the Applications folder. It does
  # not change any security setting of the Mac.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Markdown Quick Look.app"]
  end

  uninstall quit: "io.github.furkansariboga.MarkdownQuickLook"

  zap trash: [
    "~/Library/Application Scripts/io.github.furkansariboga.MarkdownQuickLook.*",
    "~/Library/Containers/io.github.furkansariboga.MarkdownQuickLook.*",
    "~/Library/Preferences/io.github.furkansariboga.MarkdownQuickLook.plist",
  ]

  caveats <<~EOS
    Open the app once now, and once after each update. macOS finds its Quick Look
    extension only then:
      open "#{appdir}/Markdown Quick Look.app"

    The app is not notarized by Apple. This cask removed the quarantine mark
    from this app, so Gatekeeper does not check it when it opens. No other app
    and no security setting is changed.
  EOS
end
