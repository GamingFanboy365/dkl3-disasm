# Progress

**98.98%** of the US/EU v1.0 ROM is disassembled or identified.

| Version | Progress | Written in source | Identified raw data | Unidentified | Unnamed routines |
|---|---|--:|--:|--:|--:|
| US/EU v1.0 | `█████████████████████████████░` **98.98%** | 68,562 (13.07%) | 450,413 (85.90%) | 5,313 (1.01%) | 62 |
| US/EU v1.1 (Rev A) | `█████████████████████████████░` **97.70%** | 68,562 (13.07%) | 443,705 (84.63%) | 12,021 (2.29%) | 62 |
| English prototype | `█████████████████████████████░` **98.98%** | 68,496 (13.06%) | 450,460 (85.91%) | 5,332 (1.01%) | 62 |
| Japanese GB prototype | `████████████████████████████░░` **94.97%** | 71,687 (13.67%) | 426,272 (81.30%) | 26,329 (5.02%) | 96 |
| Japanese GBC release | `████████████████████████████░░` **95.88%** | 555,438 (52.97%) | 450,004 (42.91%) | 43,134 (4.11%) | 130 |

Byte counts, measured by `make progress`.

- **Written in source**: code, tables, scripts and other data spelled out in `src/`. In the Japanese
  GBC ROM this includes nearly half a megabyte of empty space.
- **Identified raw data**: known graphics, maps and similar, labelled but still read from your own ROM.
  The last block in a bank can still include leftover padding.
- **Unidentified**: raw bytes nobody has explained yet.
- **Unnamed routines**: code labels that still have a generated name such as `Func_00_022d`.
