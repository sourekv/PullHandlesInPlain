# Zapuštěné madlo v poklopu mezi dvěma latěmi

[English](LID_EN.md) | [Hlavní README](README.md#česky)

Průchozí madlo nahrazuje vystupující madlo na poklopu z tenké desky s latěmi.
Lať, na které je staré madlo, se posune asi o 20 mm nahoru a madlo se usadí do
mezery mezi oběma latěmi. Dvě výplně uzavřou mezeru po stranách, takže příruba
dosedá po celém obvodu na rovnou plochu.

![Sestaveno](images/lid_assembled.png)

![Rozložený pohled](images/lid_exploded.png)

Lať má 19 mm a s deskou dohromady 21,7 mm. Vruty, které drží výplně, v nich
nejsou zakreslené. Tato aplikace zatím nebyla postavena.

## Díly

- Madlo: `output/flush_handle_lid_head.stl` a `output/flush_handle_lid_nut.stl`.
- Výplně: `output/filler.stl`, dva kusy na jedné desce (`filler.scad`), široké
  30,5 mm a vysoké 19 mm, s koncem tvarovaným podle zaobleného výřezu.
- 2x šroub M3x25 s válcovou hlavou a 2x šestihranná matice M3 na madlo.
- 2x vrut 3 mm na výplně, aspoň o 10 mm delší, než je deska silná, a kratší než
  deska plus 19 mm (pro desku 2,7 mm délka 16 mm).

## Rozměry

| Co | Rozměr |
|---|---|
| Mezera mezi latěmi | 30,5 mm |
| Výřez v desce | 101 x 30,5 mm, poloměr rohů 10,25 mm |
| Madlo s přírubou | 110 x 39,6 mm |
| `door_t` | 21,7 mm (lať a deska dohromady, měřeno u madla) |

## Tisk

Bez podpěr. Poloviny madla přírubou na podložce, výplně tak, jak jsou uložené v
STL.

Pro jinou sílu je potřeba madlo vyrenderovat znovu s novou hodnotou `door_t`.
Pro 21,7 mm patří šrouby M3x25, kapsa na matici je hluboká 3,8 mm.

## Montáž

1. Posuňte lať nahoru. Obě výplně vložte mezi latě jako distanční kostky a lať
   přišroubujte.
2. Vyřízněte v desce otvor (101 x 30,5 mm).
3. Každou výplň přiložte ke konci otvoru a skrz její díru provrtejte desku.
4. Výplně přišroubujte zezadu přes desku.
5. Obě poloviny madla zasuňte z obou stran a sešroubujte.
