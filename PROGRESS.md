# Progress

**79.99%** of the US/EU v1.0 ROM is disassembled or identified.

| Version | Progress | Written in source | Identified raw data | Unidentified | Unnamed routines |
|---|---|--:|--:|--:|--:|
| US/EU v1.0 | `███████████████████████░░░░░░░` **79.99%** | 66,293 (12.64%) | 353,126 (67.35%) | 104,869 (20.00%) | 883 |
| US/EU v1.1 (Rev A) | `███████████████████████░░░░░░░` **79.97%** | 66,194 (12.62%) | 353,126 (67.35%) | 104,968 (20.02%) | 883 |
| English prototype | `███████████████████████░░░░░░░` **79.98%** | 66,249 (12.63%) | 353,126 (67.35%) | 104,913 (20.01%) | 881 |
| Japanese GB prototype | `███████████████████████░░░░░░░` **79.90%** | 65,784 (12.54%) | 353,126 (67.35%) | 105,378 (20.09%) | 890 |
| Japanese GBC release | `██████████████████████████░░░░` **88.34%** | 541,340 (51.62%) | 385,020 (36.71%) | 122,216 (11.65%) | 894 |

Byte counts, measured by `make progress`.

- **Written in source**: code, tables, scripts and other data spelled out in `src/`. In the Japanese
  GBC ROM this includes nearly half a megabyte of empty space.
- **Identified raw data**: known graphics, maps and similar, labelled but still read from your own ROM.
  The last block in a bank can still include leftover padding.
- **Unidentified**: raw bytes nobody has explained yet.
- **Unnamed routines**: code labels that still have a generated name such as `Func_00_022d`.
