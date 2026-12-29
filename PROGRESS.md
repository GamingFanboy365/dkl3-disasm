# Progress

**81.94%** of the US/EU v1.0 ROM is converted: written out in the source, or built from a file you can edit.

| Version | Converted | Written in source | Editable files | Copied from ROM, identified | Unidentified | Unnamed routines |
|---|---|--:|--:|--:|--:|--:|
| US/EU v1.0 | `████████████████████████░░░░░░` **81.94%** | 83,828 (15.98%) | 345,777 (65.95%) | 94,683 (18.05%) | 0 (0.00%) | 0 |
| US/EU v1.1 (Rev A) | `████████████████████████░░░░░░` **81.92%** | 83,828 (15.98%) | 345,716 (65.94%) | 94,744 (18.07%) | 0 (0.00%) | 0 |
| English prototype | `████████████████████████░░░░░░` **81.92%** | 83,762 (15.97%) | 345,771 (65.95%) | 94,755 (18.07%) | 0 (0.00%) | 0 |
| Japanese GB prototype | `████████████████████████░░░░░░` **82.83%** | 90,437 (17.24%) | 343,864 (65.58%) | 89,987 (17.16%) | 0 (0.00%) | 0 |
| Japanese GBC release | `███████████████████████████░░░` **90.72%** | 612,263 (58.38%) | 339,033 (32.33%) | 97,280 (9.27%) | 0 (0.00%) | 0 |

Byte counts, measured by `make progress`.

- **Written in source**: code, tables, scripts and other data spelled out in `src/`. In the Japanese
  GBC ROM this includes nearly half a megabyte of empty space.
- **Editable files**: graphics and maps, unpacked from your ROM to PNG and JSON and packed again by `make`.
- **Copied from ROM, identified**: known data that is labelled but not converted yet.
- **Unidentified**: raw bytes nobody has explained yet.
- **Unnamed routines**: code labels that still have a generated name such as `Func_00_022d`.
