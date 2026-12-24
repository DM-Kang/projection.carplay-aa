package epp;

import java.io.BufferedReader;
import java.io.FileReader;

/**
 * Android Auto's UI density. The wide offer is 1920x720 at 240 dpi. 100% leaves that density
 * alone. A larger percent raises it, so the same pixels draw a larger picture. Read when a video
 * size is offered. scale_mode=0 uses scale_global, anything else uses aa_scale. Index 0..10 is
 * 50%..150%, the same stops as CarPlay. 5, missing or anything else is 100%.
 */
public final class AaScale {
    static final int[] PCT = {50, 60, 70, 80, 90, 100, 110, 120, 130, 140, 150};

    private AaScale() {}

    public static int density(int n) {
        return apply(n, from(chosen(read("scale_mode"), read("scale_global"), read("aa_scale"))));
    }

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

    static double from(String v) {
        return percent(v) / 100.0;
    }

    static int apply(int n, double f) {
        long r = Math.round(n * f);
        if (r < 1) return 1;
        return (int) r;
    }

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
