cask "asil-preview-toolkit" do
  version "1.1.0"
  sha256 "b3dcf888f51261be6aa1e30924846702043f7b9d67355a4e0f4a7b440aba2528"

  url "https://github.com/furkansariboga/homebrew-tap/releases/download/asil-preview-toolkit-#{version}/asil-preview-toolkit-#{version}.txt"
  name "Asil Preview Toolkit"
  desc "Set of nine Quick Look apps for engineering, data and text files"
  homepage "https://github.com/furkansariboga/homebrew-tap"

  livecheck do
    url :url
    regex(/^asil-preview-toolkit[._-]v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on cask: [
    "furkansariboga/tap/circuit-quick-look",
    "furkansariboga/tap/code-quick-look",
    "furkansariboga/tap/data-quick-look",
    "furkansariboga/tap/drawing-quick-look",
    "furkansariboga/tap/fcstd-quick-look",
    "furkansariboga/tap/gcode-quick-look",
    "furkansariboga/tap/markdown-quick-look",
    "furkansariboga/tap/mesh-quick-look",
    "furkansariboga/tap/pcb-layer-quick-look",
  ]
  depends_on :macos

  # The download is a text file. The set only installs the casks above.
  stage_only true

  caveats <<~EOS
    Open each app once now, and once after each update. macOS finds their Quick
    Look extensions only then. This opens all of them:
      open #{appdir}/*"Quick Look.app"

    The apps are not notarized by Apple. Their casks removed the quarantine mark
    from these apps, so Gatekeeper does not check them when they open. No other
    app and no security setting is changed.

    If you uninstall this set, the apps stay. Uninstall them by their own names.
  EOS
end
