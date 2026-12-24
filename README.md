# Wireless CarPlay and Improved Android Auto

Wireless CarPlay and a steadier Android Auto.

A [NEMESIS](https://github.com/xwtk/hmg_nemesis) package (`id=projection.carplay-aa`) for the Gen5W head unit. Install it from the NEMESIS Package Store.

## External USB Wi-Fi

For cars without the factory Wi-Fi module, or to use a USB adapter instead of it. The driver and the hotspot are the
adapter package's job; this package only gives the phone the hotspot's name and passphrase, and depends on no particular
adapter package.

### For adapter package developers

CarPlay decides by the interface's name whether a phone came in over Wi-Fi (`SocketGetInterfaceInfo` in the stock
`libCarPlayCoreUtils.so`): `wlan0` and `tether` are Wi-Fi, `rndis0` and `ncm0` are USB, and any other name, such as
`rtwlan0`, is a wired connection, where the sound stays on the phone. So there are two ways to make an adapter work:

| | Be the car's own Wi-Fi | Run your own hotspot |
|---|---|---|
| Interface | `wlan0` | `tether` |
| Hotspot and DHCP | Android's | yours |
| Tell this package | nothing | write `external-ap` (below) |
| `Projection Network` | `Auto` or `Built-in` | `Auto` without a `wlan0`, else `External adapter` |

The second way, from the adapter package's root service:

1. Name the interface `tether` while it is still down, for example `ip link set rtwlan0 name tether` before its first
   `up`. If the car already has a `tether` of its own, leave it alone and write no `external-ap`.
2. Start a WPA2 hotspot on it and give the phone an address. Any subnet will do that the car does not use.
   `wireless.projection` 2.0.10 or later opens the firewall for CarPlay on `tether`.
3. When the hotspot is up, write `/data/nemesis/epp/external-ap`, root-owned, mode `0600`. If `/data/nemesis/epp` does not
   exist, no projection package is installed and there is nothing to write.
4. Remove the file when the adapter is unplugged, the hotspot stops, the service starts after a reboot, and in your
   package's `preuninstall`.

```
connection=tether
hotspot=<hotspot name>
password=<WPA2 passphrase>
```

```sh
F=/data/nemesis/epp/external-ap
( umask 077
  { print -r -- "connection=tether"
    print -r -- "hotspot=$SSID"
    print -r -- "password=$PSK"; } > $F.tmp ) && mv $F.tmp $F
```

Write a temporary file and rename it, as above: a check that reads a half-written file takes it for invalid and drops
the adapter until the next one. `connection` must be exactly `tether`; any other or missing value is invalid
configuration. One pair of quotes around a value is ignored. The service here checks every 10 seconds, so no restart is
needed after a change. An add-on's app code runs as uid `system` and cannot write the file; a root service or
postinstall can. The service sets mode `600` again before it applies new credentials.

To check it, look at `Projection Network` on Enhanced Phone Projection's Status tab, and in the log at the line with
`transportType` when CarPlay starts: it must not say `Wired`. The naming rule is read from the stock library; `tether` has
not been tried on a car yet.

### How it works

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

The car tells the iPhone how large the picture is in millimetres: the panel's width and height, or with
split screen on, 0.67 of the width (the 1280-wide stream on a 1920-wide panel). Custom Scaling divides
all of them by the chosen percent, in steps of 10% from 50% to 150%. 100% reports the panel as it is.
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
`scale_global`. Otherwise each phone keeps `aa_scale` and `carplay_scale`. The index is 0..10 for 50%..150%.
Up to 1.0.24 it was 0..6 for 70%..130%. The install script moves a saved index up two, once, and writes
`scale_stops=11` in the settings file to say so.

## Bluetooth Java sources

`native/bluetooth/src/` holds the Java of the Bluetooth classes the package adds as a whole (`NemBoot`);
`native/bluetooth/stubs/` has compile-only signatures of the stock and smali classes they call.
`native/bluetooth/build.sh` compiles them (javac, d8 `--min-api 17`) and writes their smali, which goes into the
patched Bluetooth tree the pack is made from.

## Tests

`bash native/tests/extnet_test.sh` (host only, needs `mksh`: `svc/extnet.sh` against a fake external-ap/adapter and `app_process`, and the switch scripts; CI runs it through `.github/package-test.sh`).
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
