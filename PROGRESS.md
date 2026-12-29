# Progress

**80.32%** of the US/EU v1.0 ROM is disassembled or identified.

| Version | Progress | Written in source | Identified raw data | Unidentified | Unnamed routines |
|---|---|--:|--:|--:|--:|
| US/EU v1.0 | `████████████████████████░░░░░░` **80.32%** | 66,396 (12.66%) | 354,729 (67.65%) | 103,163 (19.67%) | 690 |
| US/EU v1.1 (Rev A) | `████████████████████████░░░░░░` **80.30%** | 66,297 (12.64%) | 354,729 (67.65%) | 103,262 (19.69%) | 690 |
| English prototype | `████████████████████████░░░░░░` **80.31%** | 66,352 (12.65%) | 354,748 (67.66%) | 103,188 (19.68%) | 688 |
| Japanese GB prototype | `███████████████████████░░░░░░░` **79.97%** | 65,887 (12.56%) | 353,400 (67.40%) | 105,001 (20.02%) | 699 |
| Japanese GBC release | `██████████████████████████░░░░` **88.34%** | 541,354 (51.62%) | 385,020 (36.71%) | 122,202 (11.65%) | 705 |

Byte counts, measured by `make progress`.

- **Written in source**: code, tables, scripts and other data spelled out in `src/`. In the Japanese
  GBC ROM this includes nearly half a megabyte of empty space.
- **Identified raw data**: known graphics, maps and similar, labelled but still read from your own ROM.
  The last block in a bank can still include leftover padding.
- **Unidentified**: raw bytes nobody has explained yet.
- **Unnamed routines**: code labels that still have a generated name such as `Func_00_022d`.
