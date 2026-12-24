# Homebrew tap

[Türkçe](#türkçe)

Quick Look apps for macOS. Select a file in Finder, press Space, and look at it.

| App | Shows | Install |
| --- | --- | --- |
| [CAD Quick Look](https://github.com/furkansariboga/cad-quick-look) | STEP, IGES, BREP, STL, 3MF, OBJ and other 3D files | `brew install --cask furkansariboga/tap/cad-quick-look` |
| [Drawing Quick Look](https://github.com/furkansariboga/drawing-quick-look) | DXF drawings | `brew install --cask furkansariboga/tap/drawing-quick-look` |
| [FCStd Quick Look](https://github.com/furkansariboga/fcstd-quick-look) | FreeCAD documents (.FCStd) in 3D | `brew install --cask furkansariboga/tap/fcstd-quick-look` |
| [G-code Quick Look](https://github.com/furkansariboga/gcode-quick-look) | G-code tool paths of 3D printing and CNC, in 3D | `brew install --cask furkansariboga/tap/gcode-quick-look` |
| [PCB Layer Quick Look](https://github.com/furkansariboga/pcb-layer-quick-look) | Gerber and Excellon files: layers and drill holes of circuit boards | `brew install --cask furkansariboga/tap/pcb-layer-quick-look` |
| [Data Quick Look](https://github.com/furkansariboga/data-quick-look) | SQLite, Parquet and HDF5 files as tables | `brew install --cask furkansariboga/tap/data-quick-look` |
| [Mesh Quick Look](https://github.com/furkansariboga/mesh-quick-look) | Simulation meshes and results in 3D: VTK, Gmsh and Abaqus input files | `brew install --cask furkansariboga/tap/mesh-quick-look` |
| [Markdown Quick Look](https://github.com/furkansariboga/markdown-quick-look) | Markdown files with tables, code, math and diagrams | `brew install --cask furkansariboga/tap/markdown-quick-look` |
| [Circuit Quick Look](https://github.com/furkansariboga/circuit-quick-look) | KiCad boards, schematics, footprints and symbols | `brew install --cask furkansariboga/tap/circuit-quick-look` |
| [Code Quick Look](https://github.com/furkansariboga/code-quick-look) | Source code and configuration files with colors and line numbers | `brew install --cask furkansariboga/tap/code-quick-look` |

**Open each app once after you install it, and once after each update.** macOS
finds the Quick Look extension only then. For example:

```bash
open "/Applications/CAD Quick Look.app"
```

With the full name, Homebrew trusts only that cask, not the whole tap.

### All apps except CAD Quick Look at once

`asil-preview-toolkit` installs the other nine apps:

```bash
brew trust furkansariboga/tap
```

```bash
brew install --cask furkansariboga/tap/asil-preview-toolkit
```

```bash
open /Applications/*"Quick Look.app"
```

- The first command trusts every cask in this tap, now and later. Homebrew needs
  this, because the set installs other casks. To take it back, run
  `brew untrust furkansariboga/tap`. Homebrew then also stops updating the apps from
  this tap until you trust them again.
- The last command opens every app in Applications whose name ends in "Quick Look".
- `brew upgrade` updates the apps. Then run the last command again.
- `brew uninstall --cask asil-preview-toolkit` removes only the set, and the apps
  stay. Uninstall them by their own names. While the set is installed, Homebrew
  does not uninstall a single app of it.

Homebrew does not run on macOS 10.15. There, use the zip from the releases of
the app.

## The apps are not notarized

Notarization needs a paid Apple Developer account, and these apps do not have
one. They have an ad-hoc signature, which does not say who made them.

macOS puts a quarantine mark on downloads, and Gatekeeper refuses to open a
marked app that is not notarized. Each cask removes this mark from its own app
during the installation, as this command does:

```bash
xattr -dr com.apple.quarantine "CAD Quick Look.app"
```

- Gatekeeper then does not check this app, so you trust this repository and the
  source code of the app instead.
- Homebrew still checks that the download has the SHA-256 written in the cask.
- Gatekeeper stays on. No other app and no security setting changes.

If you do not want this, do not use the cask. Download the zip from the releases
of the app and allow it in System Settings > Privacy & Security.

## Update and uninstall

Use the name of the app that you want:

```bash
brew upgrade --cask cad-quick-look
```

```bash
brew uninstall --cask cad-quick-look
```

After an update, open the app once, or the preview does not come back. During an
update Homebrew can warn that the signer of the app changed. That is normal for
these apps, because they have no Apple Developer signature.

**DXF Quick Look is now Drawing Quick Look.** If you have the old app from this
tap, this command removes it and installs the new one:

```bash
brew install --cask furkansariboga/tap/drawing-quick-look
```

**CAD Quick Look only:** if you turned on the switch for STL, OBJ and PLY in the
app, turn it off before you uninstall. If the app is already gone, this gives
these files back to Apple's viewer:

```bash
pluginkit -e default -i com.apple.HydraQLPreviewExtension
```

**FCStd Quick Look only:** do the same with its switch for FreeCAD's own preview.
If the app is already gone, this gives FreeCAD's preview back:

```bash
pluginkit -e default -i org.freecad.FreeCAD.quicklook.preview
```

## Türkçe

macOS için Quick Look uygulamaları. Finder'da bir dosya seçip boşluk tuşuna basın.

| Uygulama | Gösterdiği dosyalar | Kurulum |
| --- | --- | --- |
| [CAD Quick Look](https://github.com/furkansariboga/cad-quick-look) | STEP, IGES, BREP, STL, 3MF, OBJ ve başka 3D dosyalar | `brew install --cask furkansariboga/tap/cad-quick-look` |
| [Drawing Quick Look](https://github.com/furkansariboga/drawing-quick-look) | DXF çizimleri | `brew install --cask furkansariboga/tap/drawing-quick-look` |
| [FCStd Quick Look](https://github.com/furkansariboga/fcstd-quick-look) | FreeCAD belgeleri (.FCStd), 3D olarak | `brew install --cask furkansariboga/tap/fcstd-quick-look` |
| [G-code Quick Look](https://github.com/furkansariboga/gcode-quick-look) | 3D baskı ve CNC için G-code takım yolları, 3D olarak | `brew install --cask furkansariboga/tap/gcode-quick-look` |
| [PCB Layer Quick Look](https://github.com/furkansariboga/pcb-layer-quick-look) | Gerber ve Excellon dosyaları: devre kartlarının katmanları ve delikleri | `brew install --cask furkansariboga/tap/pcb-layer-quick-look` |
| [Data Quick Look](https://github.com/furkansariboga/data-quick-look) | SQLite, Parquet ve HDF5 dosyaları, tablo olarak | `brew install --cask furkansariboga/tap/data-quick-look` |
| [Mesh Quick Look](https://github.com/furkansariboga/mesh-quick-look) | Analiz ağları ve sonuçları, 3D olarak: VTK, Gmsh ve Abaqus girdi dosyaları | `brew install --cask furkansariboga/tap/mesh-quick-look` |
| [Markdown Quick Look](https://github.com/furkansariboga/markdown-quick-look) | Markdown dosyaları: tablo, kod, matematik ve diyagramlarla | `brew install --cask furkansariboga/tap/markdown-quick-look` |
| [Circuit Quick Look](https://github.com/furkansariboga/circuit-quick-look) | KiCad kartları, şemaları, footprint ve sembolleri | `brew install --cask furkansariboga/tap/circuit-quick-look` |
| [Code Quick Look](https://github.com/furkansariboga/code-quick-look) | Kaynak kodu ve yapılandırma dosyaları, renkler ve satır numaralarıyla | `brew install --cask furkansariboga/tap/code-quick-look` |

**Her uygulamayı kurduktan sonra ve her güncellemeden sonra bir kez açın.** macOS,
Quick Look eklentisini ancak o zaman bulur. Örneğin:

```bash
open "/Applications/CAD Quick Look.app"
```

### CAD Quick Look dışındaki uygulamaların hepsi birden

`asil-preview-toolkit` diğer dokuz uygulamayı kurar:

```bash
brew trust furkansariboga/tap
```

```bash
brew install --cask furkansariboga/tap/asil-preview-toolkit
```

```bash
open /Applications/*"Quick Look.app"
```

- İlk komut bu tap'teki şimdiki ve gelecekteki bütün cask'lere güvenir. Paket
  başka cask'leri kurduğu için Homebrew bunu ister. Geri almak için
  `brew untrust furkansariboga/tap` komutunu çalıştırın. O zaman yeniden güvenene
  kadar Homebrew bu tap'teki uygulamaları güncellemez.
- Son komut, Uygulamalar klasöründe adı "Quick Look" ile biten bütün uygulamaları açar.
- `brew upgrade` uygulamaları günceller. Ardından son komutu yeniden çalıştırın.
- `brew uninstall --cask asil-preview-toolkit` yalnızca paketi kaldırır, uygulamalar
  kalır. Onları kendi adlarıyla kaldırın. Paket kuruluyken Homebrew içindeki tek bir
  uygulamayı kaldırmaz.

Homebrew macOS 10.15'te çalışmaz. Bu sürümde uygulamanın sürümler sayfasındaki
zip dosyasını kullanın.

**Uygulamalar Apple tarafından onaylanmış (notarized) değildir.** Bu onay için
ücretli Apple Developer hesabı gerekir. macOS, indirilen dosyalara bir karantina
işareti koyar ve Gatekeeper, onaysız uygulamayı bu işaret varken açmaz. Her cask,
kurulum sırasında bu işareti yalnızca kendi uygulamasından kaldırır. Bu nedenle
Gatekeeper bu uygulamayı denetlemez; bu depoya ve uygulamanın açık kaynak koduna
güvenmiş olursunuz. Homebrew, indirilen dosyanın SHA-256 değerini yine denetler.
Gatekeeper açık kalır, başka hiçbir uygulama veya güvenlik ayarı değişmez.

Bunu istemiyorsanız zip dosyasını indirin ve uygulamaya Sistem Ayarları >
Gizlilik ve Güvenlik bölümünden izin verin.

**Güncelleme ve kaldırma:** istediğiniz uygulamanın adını yazın.

```bash
brew upgrade --cask cad-quick-look
```

```bash
brew uninstall --cask cad-quick-look
```

Güncellemeden sonra uygulamayı bir kez açın, yoksa önizleme geri gelmez. Homebrew
güncelleme sırasında uygulamanın imzasının değiştiğini söyleyebilir. Apple Developer
imzası olmayan bu uygulamalarda bu normaldir.

**DXF Quick Look'un yeni adı Drawing Quick Look.** Eski uygulamayı bu tap'ten
kurduysanız şu komut onu kaldırır ve yenisini kurar:

```bash
brew install --cask furkansariboga/tap/drawing-quick-look
```

**Yalnızca CAD Quick Look için:** uygulamada STL, OBJ ve PLY seçeneğini açtıysanız
kaldırmadan önce kapatın. Uygulamayı zaten kaldırdıysanız şu komut bu dosyaları
Apple'ın görüntüleyicisine geri verir:

```bash
pluginkit -e default -i com.apple.HydraQLPreviewExtension
```

**Yalnızca FCStd Quick Look için:** FreeCAD'in kendi önizlemesiyle ilgili seçeneği
açtıysanız onu da kaldırmadan önce kapatın. Uygulamayı zaten kaldırdıysanız şu
komut FreeCAD'in önizlemesini geri verir:

```bash
pluginkit -e default -i org.freecad.FreeCAD.quicklook.preview
```
