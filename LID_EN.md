# Flush handle in a lid between two battens

[Česky](LID_CS.md) | [Main README](README.md#english)

The through handle replaces a protruding handle on a hinged lid made of a thin
panel with battens. The batten that carries the old handle is moved up by about
20 mm, and the handle sits in the gap between the two battens. Two filler blocks
close the gap on both sides, so the trim ring rests on a flat surface all round.

![Assembled](images/lid_assembled.png)

![Exploded view](images/lid_exploded.png)

The batten is 19 mm, together with the panel 21.7 mm. The screws that hold the
fillers are not drawn. This application has not been built yet.

## Parts

- Handle: `output/flush_handle_lid_head.stl` and `output/flush_handle_lid_nut.stl`.
- Fillers: `output/filler.stl`, two blocks on one plate (`filler.scad`),
  30.5 mm wide and 19 mm high, with the end shaped to the rounded cutout.
- 2x M3x25 socket head screw and 2x M3 hex nut for the handle.
- 2x wood screw 3 mm for the fillers, at least 10 mm longer than the panel is
  thick and shorter than the panel plus 19 mm (for a 2.7 mm panel 16 mm).

## Sizes

| What | Size |
|---|---|
| Gap between the battens | 30.5 mm |
| Cutout in the panel | 101 x 30.5 mm, corner radius 10.25 mm |
| Handle with trim ring | 110 x 39.6 mm |
| `door_t` | 21.7 mm (batten plus panel, measured at the handle) |

## Printing

No supports. Handle halves with the trim ring on the bed, fillers as saved in
the STL.

For another thickness render the handle again with the new `door_t`. For
21.7 mm the screws are M3x25 and the nut pocket is 3.8 mm deep.

## Assembly

1. Move the batten up. Put both fillers between the battens as spacers, then
   screw the batten down.
2. Cut the opening in the panel (101 x 30.5 mm).
3. Put each filler against an end of the opening and drill the panel through its
   hole.
4. Screw the fillers from behind the panel.
5. Push the two handle halves in from both sides and bolt them together.
