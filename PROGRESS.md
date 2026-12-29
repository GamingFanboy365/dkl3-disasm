# Progress

**100.00%** of the US/EU v1.0 ROM is identified: every byte counted here is either source or a named block of data.

| Version | Progress | Written in source | Identified raw data | Unidentified | Unnamed routines |
|---|---|--:|--:|--:|--:|
| US/EU v1.0 | `██████████████████████████████` **100.00%** | 83,828 (15.98%) | 440,460 (84.01%) | 0 (0.00%) | 0 |
| US/EU v1.1 (Rev A) | `██████████████████████████████` **100.00%** | 83,828 (15.98%) | 440,460 (84.01%) | 0 (0.00%) | 0 |
| English prototype | `██████████████████████████████` **100.00%** | 83,762 (15.97%) | 440,526 (84.02%) | 0 (0.00%) | 0 |
| Japanese GB prototype | `██████████████████████████████` **100.00%** | 90,437 (17.24%) | 433,851 (82.75%) | 0 (0.00%) | 0 |
| Japanese GBC release | `██████████████████████████████` **100.00%** | 612,263 (58.38%) | 436,313 (41.61%) | 0 (0.00%) | 0 |

Byte counts, measured by `make progress`.

- **Written in source**: code, tables, scripts and other data spelled out in `src/`. In the Japanese
  GBC ROM this includes nearly half a megabyte of empty space.
- **Identified raw data**: known graphics, maps and similar, labelled but still read from your own ROM.
  The last block in a bank can still include leftover padding.
- **Unidentified**: raw bytes nobody has explained yet.
- **Unnamed routines**: code labels that still have a generated name such as `Func_00_022d`.
