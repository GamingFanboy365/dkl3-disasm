# Progress

**99.25%** of the US/EU v1.0 ROM is disassembled or identified.

| Version | Progress | Written in source | Identified raw data | Unidentified | Unnamed routines |
|---|---|--:|--:|--:|--:|
| US/EU v1.0 | `█████████████████████████████░` **99.25%** | 68,562 (13.07%) | 451,838 (86.18%) | 3,888 (0.74%) | 62 |
| US/EU v1.1 (Rev A) | `█████████████████████████████░` **97.97%** | 68,562 (13.07%) | 445,113 (84.89%) | 10,613 (2.02%) | 62 |
| English prototype | `█████████████████████████████░` **99.25%** | 68,496 (13.06%) | 451,902 (86.19%) | 3,890 (0.74%) | 62 |
| Japanese GB prototype | `████████████████████████████░░` **96.04%** | 71,687 (13.67%) | 431,850 (82.36%) | 20,751 (3.95%) | 96 |
| Japanese GBC release | `████████████████████████████░░` **95.85%** | 554,347 (52.86%) | 450,787 (42.99%) | 43,442 (4.14%) | 130 |

Byte counts, measured by `make progress`.

- **Written in source**: code, tables, scripts and other data spelled out in `src/`. In the Japanese
  GBC ROM this includes nearly half a megabyte of empty space.
- **Identified raw data**: known graphics, maps and similar, labelled but still read from your own ROM.
  The last block in a bank can still include leftover padding.
- **Unidentified**: raw bytes nobody has explained yet.
- **Unnamed routines**: code labels that still have a generated name such as `Func_00_022d`.
