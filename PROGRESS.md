# Progress

**100.00%** of the US/EU v1.0 ROM is converted: written out in the source, built from a file you can edit, or known to be meaningless filler.

| Version | Converted | Written in source | Editable files | Leftover bytes | Copied from ROM, identified | Unidentified | Unnamed routines |
|---|---|--:|--:|--:|--:|--:|--:|
| US/EU v1.0 | `██████████████████████████████` **100.00%** | 117,819 (22.47%) | 363,377 (69.30%) | 43,092 (8.21%) | 0 (0.00%) | 0 (0.00%) | 0 |
| US/EU v1.1 (Rev A) | `██████████████████████████████` **100.00%** | 117,819 (22.47%) | 363,316 (69.29%) | 43,153 (8.23%) | 0 (0.00%) | 0 (0.00%) | 0 |
| English prototype | `██████████████████████████████` **100.00%** | 117,705 (22.45%) | 363,371 (69.30%) | 43,212 (8.24%) | 0 (0.00%) | 0 (0.00%) | 0 |
| Japanese GB prototype | `██████████████████████████████` **100.00%** | 118,090 (22.52%) | 367,272 (70.05%) | 38,926 (7.42%) | 0 (0.00%) | 0 (0.00%) | 0 |
| Japanese GBC release | `██████████████████████████████` **100.00%** | 654,770 (62.44%) | 391,621 (37.34%) | 2,185 (0.20%) | 0 (0.00%) | 0 (0.00%) | 0 |

Byte counts, measured by `make progress`.

- **Written in source**: code, tables, scripts and other data spelled out in `src/`. In the Japanese
  GBC ROM this includes nearly half a megabyte of empty space.
- **Editable files**: graphics and maps, unpacked from your ROM to PNG and JSON and packed again by `make`.
- **Leftover bytes**: random memory contents between and after the real data. They appear nowhere else and
  differ from build to build, so there is nothing to convert.
- **Copied from ROM, identified**: known data that is labelled but not converted yet.
- **Unidentified**: raw bytes nobody has explained yet.
- **Unnamed routines**: code labels that still have a generated name such as `Func_00_022d`.
