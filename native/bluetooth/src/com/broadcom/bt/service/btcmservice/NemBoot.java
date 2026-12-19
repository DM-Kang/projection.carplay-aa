package com.broadcom.bt.service.btcmservice;

import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import com.hkmc.power.MicomPowerManager;

/**
 * The Bluetooth service started (E.e). On a cold boot the car is already on, so the power listener never reports a
 * change to ACC ON and Wlcp.onVehicleOn never runs: the CarPlay link watch (Wlcp$Spp) and the reconnect watchdog
 * were armed only on a warm start or after the first CarPlay link of the boot. Read the power status instead and,
 * with the car on, start what ACC ON starts. Main thread; polls every 2 s for up to a minute while the status is
 * still a boot state.
 */
final class NemBoot implements Runnable {
    private static final String TAG = "WlcpBridge";
    private static boolean sStarted;

    private final HfDeviceBTCMService svc;
    private final MicomPowerManager pm;
    private int n;

    private NemBoot(HfDeviceBTCMService svc, MicomPowerManager pm) {
        this.svc = svc;
        this.pm = pm;
    }

    /** E.e(), once per Bluetooth process. */
    static void start(HfDeviceBTCMService svc, MicomPowerManager pm) {
        try {
            if (svc == null || pm == null)
                return;
            synchronized (NemBoot.class) {
                if (sStarted)
                    return;
                sStarted = true;
            }
            new Handler(Looper.getMainLooper()).post(new NemBoot(svc, pm));
        } catch (Throwable t) {
            Log.w(TAG, "boot check", t);
        }
    }

    public void run() {
        try {
            // MicomPowerConstants: ACCON 0, ADM 2, DELAYMODE 6, PRESYSTEMOFF 7, OFF 0xff; LOGICON 1 and SYSTEMREADY 5 come first.
            int st = pm.getPowerStatus();
            if (st == 0 || st == 2) {
                on(st);
            } else if (st == 6 || st == 7 || st == 0xff) {
                Wlcp.sCarOff = true;
                Log.i(TAG, "Bluetooth started with the car off (power " + st + "): ACC ON arms CarPlay");
            } else if (++n < 30) {
                new Handler(Looper.getMainLooper()).postDelayed(this, 2000);
            } else {
                Log.i(TAG, "Bluetooth started, the car did not come on within a minute (power " + st + ")");
            }
        } catch (Throwable t) {
            Log.w(TAG, "boot check", t);
        }
    }

    private void on(int st) {
        Log.i(TAG, "Bluetooth started with the car on (power " + st + "): CarPlay link watch and reconnect armed");
        Wlcp.ev("boot on");
        Wlcp.Spp.fresh();
        if (cpPhone() != null)
            Wlcp.bootArm(svc);
    }

    /** The phone sppUp last saw (Wlcp$Spp.remember), or null: no CarPlay phone to reconnect yet. */
    private String cpPhone() {
        try {
            return svc.getSharedPreferences("nem_wlcp", 0).getString("cp", null);
        } catch (Throwable t) {
            return null;
        }
    }
}
