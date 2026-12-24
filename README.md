# Wireless CarPlay and Improved Android Auto

Wireless CarPlay and a steadier Android Auto.

A [NEMESIS](https://github.com/xwtk/hmg_nemesis) package (`id=projection.carplay-aa`) for the Gen5W head unit. Install it from the NEMESIS Package Store.

## External USB Wi-Fi

For cars without the factory Wi-Fi module, the package also accepts a hotspot from an external USB adapter. The
`Projection Network` switch in the Enhanced Phone Projection app selects `Auto`, `Built-in`, or `External adapter`.
`Auto` uses the built-in module when `wlan0` exists and otherwise the external adapter's `rtwlan0`.

`svc/extnet.sh` reads the external hotspot's SSID and PSK from the HKG package's `hotspot.conf` and calls EWF's
`NemAp extsync` (wireless.projection 2.0.7 or later). That copies them into the native `ConnectivitySSID` and
`ConnectivityPSK`, so iAP2 keeps using `WifiManager` and no extra iAP2 patch is needed. It also updates the
projection entry in `softap.conf` when the vendor store keeps two networks there. Entry 0 (the owner's hotspot)
is left alone.

With `External adapter` explicitly selected, a missing adapter or invalid hotspot/EWF configuration records
`external-unavailable adapter` or `external-unavailable config`; a local state-write or `NemAp extsync` failure
records `external-unavailable sync`. The service clears its temporary/cache files so a later check retries the
sync, and these failures avoid an automatic native restore. Adapter/config status says settings were left
unchanged; sync status says retrying because `extsync` may already have applied credentials before a later local
state write fails. An `external <interface> <ssid>` marker is active only while that interface exists; a missing
or unreadable marker means waiting for the initial sync. Recovery replaces the failure marker with the normal
external marker. This is not strict External-only credential enforcement: `Auto` remains the fallback-friendly
choice when the external hotspot may disappear.

## Wireless CarPlay connect log

Bluetooth and DiPO write one line per wireless CarPlay step (CarPlay link up or down, CarPlay link or Bluetooth
connect started, iAP2 offered, iAP2 up or down, waiting for AirPlay, AP cycled, session started or ended, CarPlay
offered again, Bluetooth started with the car on) to the events log buffer, which keeps a whole drive; the main buffer
turns over in about a minute on these units. Read it after a failed start:

```sh
adb logcat -b events -v time -d | grep 1313164544
```

## Custom Scaling

The car tells the iPhone how large the picture is in millimetres: the panel's width and height, or with
split screen on, 0.67 of the width (the 1280-wide stream on a 1920-wide panel). Custom Scaling divides
all of them by the chosen percent, in steps of 10% from 70% to 130%. 100% reports the panel as it is.
A larger percent reports a smaller panel, so CarPlay draws larger. DiPO reads the setting when it
starts, for a wired session and a wireless one, so a change needs a head unit restart.

At any size other than 100%, the car also describes the screen to the iPhone as one full-screen view area with
the dock at the side. In the car tests so far, CarPlay followed the size only with one. This part is in
`libCarPlayCore` (`native/livepatch/view_area.c`); the log line `CarPlay Scale: view area added to /info` shows
it ran. With CarPlay Ultra, which describes the screen itself, that description is kept.

Up to 1.0.24 only the split-screen width was scaled, so full-screen CarPlay did not change. To check a
unit, look for `updateLCDPhysicalSize()` in the log when CarPlay starts: `physical_width_ssoff` and
`physical_width_sson` are the scaled sizes, `lcdInfo[4]` is the panel's own width.

Android Auto uses the same stops. The wide offer is 1920×720 at 240 dpi. 100% leaves that density
alone, and a larger percent raises it. `HKMC_GPM` reads it when it offers a video size, for both transports.

Enhanced Phone Projection 4.1.1 shows one Custom Scaling row. Global stores `scale_mode=0` and
`scale_global`. Otherwise each phone keeps `aa_scale` and `carplay_scale`. The index is 0..6 for 70%..130%.

## Bluetooth Java sources

`native/bluetooth/src/` holds the Java of the Bluetooth classes the package adds as a whole (`NemBoot`);
`native/bluetooth/stubs/` has compile-only signatures of the stock and smali classes they call.
`native/bluetooth/build.sh` compiles them (javac, d8 `--min-api 17`) and writes their smali, which goes into the
patched Bluetooth tree the pack is made from.

## Tests

`bash native/tests/extnet_test.sh` (host only, needs `mksh`: `svc/extnet.sh` against a fake external hotspot and `app_process`, and the switch scripts; CI runs it through `.github/package-test.sh`).
`bash native/tests/scale_test.sh` checks the CarPlay size steps, and that the packed smali has every method the patch calls.
`python3 -I native/tests/view_test.py` runs the view area's code on a PC, and with `UNIVERSAL=<dir with tgt/<build>/system/lib>` checks
that the patch fits every stock `libCarPlayCore.so` there.
`bash native/tests/aa_test.sh` checks the Android Auto density steps against 240 dpi, including the packed smali.

## Building

- Package zip: `python3 tools/make_nemesis_package.py <this folder> -o projection.carplay-aa.zip` from the NEMESIS repository.
- LivePatch packs (`files/porter/`) are made with the NEMESIS porter (`porter/`, `tools/porter.sh`). The stock head-unit
  apps they are made from belong to the manufacturer and are not published (`native/porter/` stays out of git).
- Not in git: `files/libCarPlayConverter.so`, built from `native/converter.c` by `.github/package-build.sh` (NDK r27d, API 21, then `native/livepatch/strip_gnu_dynamic.py`; CI and releases run it). Add it before packaging by hand.

## History

Moved out of [hmg_nemesis](https://github.com/xwtk/hmg_nemesis) (`NEMESIS Source/packages/projection.carplay-aa`) at commit `41ae0bc`, with its history. Older history
(before the `Sources/` to `NEMESIS Source/` move on 2026-11-15) is in that repository.

## License

AGPL-3.0: see `LICENSE` and `NOTICE.md`.
