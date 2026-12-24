# Attribution

- `native/converter.c` (`files/libCarPlayConverter.so`) is adapted from `leafiaaac.c` in
  [hmgapi-wireless-cp-aa](https://github.com/Open-HMG/hmgapi-wireless-cp-aa) (`wireless-carplay-aa/native/leafiaaac`),
  by VysseCodes and contributors, AGPL-3.0. Modified for NEMESIS from 2026-11-07 (restructured, LivePatch loading,
  codec concealment and input checks); this repository's history lists the changes.
- `native/livepatch/view_area.c` and `view_area.S` (in `bin/livepatch`) are adapted from ferretfritter's `screen.c` and `screen.S`
  (projection.carplay-aa#38), which come from cp-climate's `hooks.c` and `seg.S`, GPL-3.0-or-later. Modified for this package from
  2026-12-24. Based on LIVI by Lasse Heitgres (https://github.com/f-io/LIVI): the view area's layout.
- The manufacturer's applications, libraries and firmware are not part of this package.
