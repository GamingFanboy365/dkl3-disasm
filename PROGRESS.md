# Progress

**86.19%** of the US/EU v1.0 ROM is disassembled or identified.

| Version | Progress | Written in source | Identified raw data | Unidentified | Unnamed routines |
|---|---|--:|--:|--:|--:|
| US/EU v1.0 | `█████████████████████████░░░░░` **86.19%** | 68,496 (13.06%) | 383,406 (73.12%) | 72,386 (13.80%) | 564 |
| US/EU v1.1 (Rev A) | `█████████████████████████░░░░░` **83.44%** | 68,496 (13.06%) | 368,970 (70.37%) | 86,822 (16.55%) | 564 |
| English prototype | `█████████████████████████░░░░░` **86.18%** | 68,430 (13.05%) | 383,406 (73.12%) | 72,452 (13.81%) | 562 |
| Japanese GB prototype | `████████████████████████░░░░░░` **83.05%** | 66,746 (12.73%) | 368,691 (70.32%) | 88,851 (16.94%) | 573 |
| Japanese GBC release | `██████████████████████████░░░░` **89.82%** | 543,118 (51.79%) | 398,720 (38.02%) | 106,738 (10.17%) | 590 |

Byte counts, measured by `make progress`.

- **Written in source**: code, tables, scripts and other data spelled out in `src/`. In the Japanese
  GBC ROM this includes nearly half a megabyte of empty space.
- **Identified raw data**: known graphics, maps and similar, labelled but still read from your own ROM.
  The last block in a bank can still include leftover padding.
- **Unidentified**: raw bytes nobody has explained yet.
- **Unnamed routines**: code labels that still have a generated name such as `Func_00_022d`.
