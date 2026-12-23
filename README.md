# PullHandlesInPlain

[English](#english) | [Česky](#česky)

![Mounted handle / Namontované madlo](images/mounted.jpg)

## English

Second use: [the handle in a lid between two battens](LID_EN.md).

Flush pull handle through a door, for FDM printing. Two halves are pushed into
the cutout from both sides and bolted together with two M3 screws: one half
holds the socket head screws, the other the hex nuts. The opening goes through,
and the trim ring covers the edge of the cutout.

![Preview](output/preview.png)

| Parameter | Default | Meaning |
|---|---|---|
| `door_t` | 18 | door thickness |
| `cut_l`, `cut_w` | 101, 30.5 | length and width of the cutout |
| `cut_r` | 10.25 | corner radius of the cutout |
| `play` | 0.25 | clearance to the cutout on each side |
| `mid_gap` | 1 | gap between the sleeve ends inside the door |

- **Joint:** the sleeves are 1 mm short of meeting, so the screws press the
  trim rings against the door even if the door is up to 1 mm thinner than set.
  A thin tongue on the head half slides into a rebate in the nut half; it centres
  the halves and covers the door edge. Inside the opening a groove about 1 mm
  wide and 1 mm deep remains at the tip of the tongue.
- **Rendering:** `.\render.ps1 -DoorT 18 -CutL 101 -CutW 30.5 -CutR 10.25` writes
  `output/flush_handle_head.stl` and `output/flush_handle_nut.stl`.
- **Hardware:** 2x M3 socket head screw (ISO 4762), 2x M3 hex nut. The screw
  length follows from the door thickness and is printed by OpenSCAD in the
  console; for an 18 mm door M3x20.
- **Printing:** both halves trim ring on the bed, as the STL files are saved, no
  supports. The only overhangs are short bridges in the screw head bore and the
  nut pocket (at most about 6 mm). The rounded ring edge ends in a 45 degree
  slope at the bed. Printed and mounted (photo above).
- **Building:** needs
  [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib). Clone it next
  to this project and add the parent folder to `OPENSCADPATH`.
- `Fusion360/madlo.f3d` - the earlier one-piece snap-in design this one grew
  from.

## Česky

Další použití: [madlo v poklopu mezi dvěma latěmi](LID_CS.md).

Zapuštěné průchozí madlo do dveří pro FDM tisk. Dvě poloviny se zasunou do
výřezu z obou stran a stáhnou dvěma šrouby M3: v jedné jsou hlavy šroubů, ve
druhé šestihranné matice. Otvor je průchozí a příruba zakryje hranu výřezu.

![Náhled](output/preview.png)

| Parametr | Výchozí | Význam |
|---|---|---|
| `door_t` | 18 | síla dveří |
| `cut_l`, `cut_w` | 101, 30,5 | délka a šířka výřezu |
| `cut_r` | 10,25 | poloměr rohů výřezu |
| `play` | 0,25 | vůle k výřezu na každé straně |
| `mid_gap` | 1 | mezera mezi konci pouzder uvnitř dveří |

- **Spoj:** pouzdrům do sebe chybí 1 mm, takže šrouby přitlačí příruby ke
  dveřím, i když jsou dveře až o 1 mm tenčí, než je zadáno. Tenký jazýček na
  polovině s hlavami zajíždí do vybrání v polovině s maticemi; vystředí poloviny
  a zakryje hranu dveří. V otvoru zůstane u konce jazýčku drážka asi 1 mm
  široká a 1 mm hluboká.
- **Render:** `.\render.ps1 -DoorT 18 -CutL 101 -CutW 30.5 -CutR 10.25` vytvoří
  `output/flush_handle_head.stl` a `output/flush_handle_nut.stl`.
- **Spojovací materiál:** 2x šroub M3 s válcovou hlavou (ISO 4762), 2x
  šestihranná matice M3. Délka šroubu vyplývá ze síly dveří a OpenSCAD ji vypíše
  do konzole; pro dveře 18 mm M3x20.
- **Tisk:** obě poloviny přírubou na podložce, jak jsou STL uložené, bez podpěr.
  Jediné převisy jsou krátké mosty v zahloubení pro hlavu a v kapse na matici
  (nejvýš asi 6 mm). Zaoblený okraj příruby končí u podložky zkosením 45 stupňů.
  Vytištěno a namontováno (fotka nahoře).
- **Sestavení:** potřebuje
  [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib). Naklonuj ji
  vedle tohoto projektu a nadřazenou složku přidej do `OPENSCADPATH`.
- `Fusion360/madlo.f3d` - dřívější jednodílný nacvakávací návrh, ze kterého
  madlo vychází.

## License

CC BY-NC-SA 4.0 (Creative Commons Attribution-NonCommercial-ShareAlike), see
`LICENSE`.

CC BY-NC-SA 4.0 (Creative Commons Uveďte původ-Neužívejte komerčně-Zachovejte
licenci), viz `LICENSE`.

## AI Disclosure

Tato dokumentace a repozitář vznikly s pomocí Claude Code (Anthropic).

The documentation and repository were set up with the help of Claude Code
(Anthropic).
