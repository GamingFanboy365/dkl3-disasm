# Progress

**85.06%** of the US/EU v1.0 ROM is converted: written out in the source, or built from a file you can edit.

| Version | Converted | Written in source | Editable files | Copied from ROM, identified | Unidentified | Unnamed routines |
|---|---|--:|--:|--:|--:|--:|
| US/EU v1.0 | `█████████████████████████░░░░░` **85.06%** | 100,205 (19.11%) | 345,777 (65.95%) | 78,306 (14.93%) | 0 (0.00%) | 0 |
| US/EU v1.1 (Rev A) | `█████████████████████████░░░░░` **85.05%** | 100,205 (19.11%) | 345,716 (65.94%) | 78,367 (14.94%) | 0 (0.00%) | 0 |
| English prototype | `█████████████████████████░░░░░` **85.05%** | 100,139 (19.09%) | 345,771 (65.95%) | 78,378 (14.94%) | 0 (0.00%) | 0 |
| Japanese GB prototype | `█████████████████████████░░░░░` **85.96%** | 106,814 (20.37%) | 343,864 (65.58%) | 73,610 (14.03%) | 0 (0.00%) | 0 |
| Japanese GBC release | `███████████████████████████░░░` **92.28%** | 628,640 (59.95%) | 339,033 (32.33%) | 80,903 (7.71%) | 0 (0.00%) | 0 |

Byte counts, measured by `make progress`.

- **Written in source**: code, tables, scripts and other data spelled out in `src/`. In the Japanese
  GBC ROM this includes nearly half a megabyte of empty space.
- **Editable files**: graphics and maps, unpacked from your ROM to PNG and JSON and packed again by `make`.
- **Copied from ROM, identified**: known data that is labelled but not converted yet.
- **Unidentified**: raw bytes nobody has explained yet.
- **Unnamed routines**: code labels that still have a generated name such as `Func_00_022d`.
