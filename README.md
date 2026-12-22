# PullHandlesInPlain

[English](#english) | [Česky](#česky)

## English

Flush pull handle for FDM printing: a through sleeve pushed into a cutout, with
a trim ring around it and two snap tongues with a round bead. Opening of the
sleeve 96.5 x 26 mm, outside 100.5 x 30 mm, trim ring 110 x 39.6 mm, total
height 25.1 mm.

![Preview](output/preview.png)

- `flush_handle.scad` - parametric OpenSCAD model, `output/flush_handle.stl`
  is rendered from it by `render.ps1`.
- `Fusion360/madlo.f3d` - the original Fusion 360 design.
- **Printing:** trim ring on the bed, as the STL is saved. The only overhang is
  the underside of the two beads (about 1 mm, about 20 degrees from
  horizontal). Not test printed from this STL yet.
- **Building:** needs
  [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib). Clone it next
  to this project and add the parent folder to `OPENSCADPATH`.

## Česky

Zapuštěné madlo pro FDM tisk: průchozí pouzdro zasunuté do výřezu, s lemovací
přírubou a dvěma západkami s oblou hranou. Otvor pouzdra 96,5 x 26 mm, vnějšek
100,5 x 30 mm, příruba 110 x 39,6 mm, celková výška 25,1 mm.

![Náhled](output/preview.png)

- `flush_handle.scad` - parametrický model v OpenSCADu, `output/flush_handle.stl`
  z něj renderuje `render.ps1`.
- `Fusion360/madlo.f3d` - původní návrh ve Fusion 360.
- **Tisk:** přírubou na podložce, jak je STL uložené. Jediný převis je spodek
  dvou oblých hran (asi 1 mm, asi 20 stupňů od vodorovné). Z tohoto STL zatím
  nebylo zkušebně tištěno.
- **Sestavení:** potřebuje
  [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib). Naklonuj ji
  vedle tohoto projektu a nadřazenou složku přidej do `OPENSCADPATH`.

## License

CC BY-NC-SA 4.0 (Creative Commons Attribution-NonCommercial-ShareAlike), see
`LICENSE`.

CC BY-NC-SA 4.0 (Creative Commons Uveďte původ-Neužívejte komerčně-Zachovejte
licenci), viz `LICENSE`.

## AI Disclosure

Tato dokumentace a repozitář vznikly s pomocí Claude Code (Anthropic).

The documentation and repository were set up with the help of Claude Code
(Anthropic).
