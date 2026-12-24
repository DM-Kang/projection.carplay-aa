package epp;

import java.io.BufferedReader;
import java.io.FileReader;

/**
 * The physical size DiPO tells the iPhone the CarPlay picture has. updateLCDPhysicalSize (e/a/i.nb) stores
 * three sizes in mm: the panel's width, its split-screen width (0.67 of it) and its height. Each goes
 * through mm(). 100% keeps them. A larger percent reports a smaller panel, so CarPlay draws larger.
 * Read once, the first time DiPO's process asks.
 * /data/nemesis/epp/settings: scale_mode=0 uses scale_global, anything else uses carplay_scale.
 * Index 0..10 is 50%..150%. 5, missing or anything else is 100%.
 */
public final class CarPlayScale {
    /** same stops as AaScale and the Custom Scaling row */
    static final int[] PCT = {50, 60, 70, 80, 90, 100, 110, 120, 130, 140, 150};
    private static final int P = percent(chosen(read("scale_mode"), read("scale_global"), read("carplay_scale")));

    private CarPlayScale() {}

    public static int mm(int v) {
        return mm(v, P);
    }

    /** v mm as reported at p percent, rounded. 100% is v itself. */
    static int mm(int v, int p) {
        return p == 100 ? v : (v * 100 + p / 2) / p;
    }

    /** Global uses scale_global. Otherwise, or when that line is missing, the phone's own index. */
    static String chosen(String mode, String global, String own) {
        if ("0".equals(mode) && global != null) return global;
        return own;
    }

    static int percent(String v) {
        if (v != null) // no line is the usual case: it must not depend on what parseInt does with null
            try {
                int i = Integer.parseInt(v);
                if (i >= 0 && i < PCT.length) return PCT[i];
            } catch (NumberFormatException e) {
                // not an index: stock
            }
        return 100;
    }

    /** the key's value, or null without one */
    private static String read(String key) {
        BufferedReader r = null;
        try {
            r = new BufferedReader(new FileReader("/data/nemesis/epp/settings"));
            for (String l; (l = r.readLine()) != null;)
                if (l.startsWith(key + "="))
                    return l.substring(key.length() + 1).trim();
        } catch (Exception e) {
            // no file yet, or unreadable: stock
        } finally {
            if (r != null)
                try {
                    r.close();
                } catch (Exception e) {
                }
        }
        return null;
    }
}
