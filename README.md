# Wireless CarPlay and Improved Android Auto

Wireless CarPlay and a steadier Android Auto.

A [NEMESIS](https://github.com/xwtk/hmg_nemesis) package (`id=projection.carplay-aa`) for the Gen5W head unit. Install it from the NEMESIS Package Store.

## External USB Wi-Fi

For cars without the factory Wi-Fi module, the package also accepts a hotspot from an external USB adapter. The
adapter package brings up an interface named `tether` and writes `/data/nemesis/epp/external-ap`, a root-owned
`0600` file with one `key=value` per line. The name has to be exactly `tether`: CarPlay counts a connection as Wi-Fi
only on `wlan0` or `tether`, and takes any other adapter name, such as `rtwlan0`, for a wired one (from reading the
stock code, not tried on a car yet).

```
connection=tether
hotspot=<hotspot name>
password=<WPA2 passphrase>
```

`/data/nemesis/epp` follows the Enhanced Phone Projection add-on guide conventions (`enhanced.projection`
`ADDONS.md`); `external-ap` is the new NEMESIS-defined contract for this package. The file must be written by the
adapter package's root service or postinstall: EPP add-on app code runs as uid `system` and cannot create
root-owned files in `/data/nemesis/epp`. Write a temporary file in that folder and rename it over `external-ap`: a
check that reads a half-written file takes it for invalid and drops the adapter until the next one. The service
sets mode `600` again before it applies new credentials, and the adapter package removes the file when the adapter
is gone. `connection` must be exactly `tether`; any other or missing value is invalid configuration.

The `Projection Network` switch in the Enhanced Phone Projection app selects `Auto`, `Built-in`, or
`External adapter` (Enhanced Phone Projection 4.1 or later; 4.0 shows a checkbox and cannot select
`External adapter`, but its default `Auto` already uses `tether` on cars without `wlan0`, so no switch change
is needed there). `Auto` uses the built-in module when `wlan0` exists and otherwise `tether`, once Android is up.

`svc/extnet.sh` reads the external adapter's hotspot name and passphrase from `/data/nemesis/epp/external-ap`
and calls EWF's `NemAp extsync` (wireless.projection 2.0.10 or later, which also opens the firewall). That copies them into the native
`ConnectivitySSID` and `ConnectivityPSK`, so iAP2 keeps using `WifiManager` and no extra iAP2 patch is needed. It
also updates the projection entry in `softap.conf` when the vendor store keeps two networks there. Entry 0 (the
owner's hotspot) is left alone.

With `External adapter` explicitly selected, a missing adapter or invalid adapter/EWF configuration records
`external-unavailable adapter` or `external-unavailable config`; a local state-write or `NemAp extsync` failure
records `external-unavailable sync`. The service clears its temporary/cache files so a later check retries the
sync, and these failures keep the retry marker and avoid an automatic native restore. Adapter/config status says
settings were left unchanged; sync status says retrying because `extsync` may already have applied credentials
before a later local state write fails. The `external-pending` marker pauses EWF's built-in sync during that work.
The service writes `external <interface> <ssid>` only after the helper and cache writes succeed. Status reports
the interface as active when it exists and the committed credentials match the adapter's current configuration.
A failed sync or native restore is shown as failed and tried again on the next check, even without `wlan0`.
Before uninstalling, the package makes up to three native restore attempts. If external credentials may still
be applied, a failed restore stops normal removal and preserves recovery state. A forced removal can proceed
with that state left on disk. Without an `external-ap` file, `Auto` ignores `tether`. This is not strict
External-only credential enforcement: `Auto` remains the fallback-friendly choice when the external hotspot may
disappear.

## Wireless CarPlay connect log

Bluetooth and DiPO write one line per wireless CarPlay step (CarPlay link up or down, CarPlay link or Bluetooth
connect started, iAP2 offered, iAP2 up or down, waiting for AirPlay, AP cycled, session started or ended, CarPlay
offered again, Bluetooth started with the car on) to the events log buffer, which keeps a whole drive; the main buffer
turns over in about a minute on these units. Read it after a failed start:

```sh
adb logcat -b events -v time -d | grep 1313164544
```

## Custom Scaling

On a wide screen the car tells the iPhone the picture is 0.67 of the panel's width, which is the
1280-wide stream on a 1920-wide panel. Custom Scaling changes that in steps of 10%, from 70% to 130%.
100% keeps 0.67. A larger percent reports a smaller width, so the picture draws larger. DiPO reads it
when it starts, for a wired session and a wireless one. The width method is not the wireless branch.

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

`bash native/tests/extnet_test.sh` (host only, needs `mksh`: `svc/extnet.sh` against a fake external-ap/adapter and `app_process`, and the switch scripts; CI runs it through `.github/package-test.sh`).
`bash native/tests/scale_test.sh` checks the CarPlay width steps against the stock 0.67, including the packed smali.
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
