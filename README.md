# Homebrew tap

[Türkçe](#türkçe)

| Cask | What it is |
| --- | --- |
| `cad-quick-look` | [CAD Quick Look](https://github.com/furkansariboga/cad-quick-look): zoom, move and rotate STEP, IGES, BREP, STL, 3MF, OBJ and other CAD files in macOS Quick Look |

## Install

```bash
brew install --cask furkansariboga/tap/cad-quick-look
```

```bash
open "/Applications/CAD Quick Look.app"
```

Open the app once, as above, and once after each update. macOS finds the Quick
Look extension only then. After that, select a CAD file in Finder and press Space.

With the full name, Homebrew trusts only this cask, not the whole tap.

Homebrew does not run on macOS 10.15. There, use the zip from the
[releases](https://github.com/furkansariboga/cad-quick-look/releases).

## The app is not notarized

Notarization needs a paid Apple Developer account, and this app does not have
one. The app has an ad-hoc signature, which does not say who made it.

macOS puts a quarantine mark on downloads, and Gatekeeper refuses to open a
marked app that is not notarized. The cask removes this mark from CAD Quick Look
during the installation:

```bash
xattr -dr com.apple.quarantine "CAD Quick Look.app"
```

- Gatekeeper then does not check this app, so you trust this repository and
  the app's [source code](https://github.com/furkansariboga/cad-quick-look) instead.
- Homebrew still checks that the download has the SHA-256 written in the cask.
- Gatekeeper stays on. No other app and no security setting changes.

If you do not want this, do not use the cask. Download the zip from the
[releases](https://github.com/furkansariboga/cad-quick-look/releases) and allow
the app in System Settings > Privacy & Security.

## Update and uninstall

```bash
brew upgrade --cask cad-quick-look
```

Then open the app once, or the preview does not come back.

```bash
brew uninstall --cask cad-quick-look
```

If you turned on the switch for STL, OBJ and PLY in the app, turn it off before
you uninstall. If the app is already gone, this gives these files back to
Apple's viewer:

```bash
pluginkit -e default -i com.apple.HydraQLPreviewExtension
```

## Türkçe

**Kurulum:**

```bash
brew install --cask furkansariboga/tap/cad-quick-look
```

```bash
open "/Applications/CAD Quick Look.app"
```

Uygulamayı yukarıdaki gibi bir kez açın, her güncellemeden sonra da bir kez açın.
macOS, Quick Look eklentisini ancak o zaman bulur. Sonra Finder'da bir CAD dosyası seçip boşluk tuşuna basın.

Homebrew macOS 10.15'te çalışmaz. Bu sürümde
[zip dosyasını](https://github.com/furkansariboga/cad-quick-look/releases) kullanın.

**Uygulama Apple tarafından onaylanmış (notarized) değildir.** Bu onay için
ücretli Apple Developer hesabı gerekir. macOS, indirilen dosyalara bir karantina
işareti koyar ve Gatekeeper, onaysız uygulamayı bu işaret varken açmaz. Cask,
kurulum sırasında bu işareti yalnızca CAD Quick Look'tan kaldırır. Bu nedenle
Gatekeeper bu uygulamayı denetlemez; bu depoya ve uygulamanın açık kaynak koduna
güvenmiş olursunuz. Homebrew, indirilen dosyanın SHA-256 değerini yine denetler.
Gatekeeper açık kalır, başka hiçbir uygulama veya güvenlik ayarı değişmez.

Bunu istemiyorsanız zip dosyasını indirin ve uygulamaya Sistem Ayarları >
Gizlilik ve Güvenlik bölümünden izin verin.

**Güncelleme:** `brew upgrade --cask cad-quick-look`. Ardından uygulamayı bir kez
açın, yoksa önizleme geri gelmez.

**Kaldırma:** `brew uninstall --cask cad-quick-look`

Uygulamada STL, OBJ ve PLY seçeneğini açtıysanız kaldırmadan önce kapatın.
Uygulamayı zaten kaldırdıysanız şu komut bu dosyaları Apple'ın görüntüleyicisine
geri verir:

```bash
pluginkit -e default -i com.apple.HydraQLPreviewExtension
```
