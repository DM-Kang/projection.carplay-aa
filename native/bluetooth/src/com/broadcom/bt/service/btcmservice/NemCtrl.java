package com.broadcom.bt.service.btcmservice;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.DatagramPacket;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.MulticastSocket;
import java.net.NetworkInterface;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;

/**
 * Wireless CarPlay over Wi-Fi alone. An iPhone that joins a network it knows as a CarPlay network advertises
 * _carplay-ctrl._tcp; the car asks it to start CarPlay with GET /ctrl-int/1/connect, and the phone then opens the
 * AirPlay session itself. The stock CarPlay stack has this client (libCarPlayCore) but Telechips left it out
 * (TccCarPlay_ConnectCarPlay only logs, NOT_SUPPORTED), so a phone that joined the hotspot before Bluetooth came up
 * waited there for nothing.
 * <p>
 * After each car-on this looks for those phones for 10 minutes, every 5 s for the first 2 minutes and every 15 s
 * after, but only while nothing holds the request: the same holds as the Bluetooth path (Wlcp.blocked, held,
 * profile switch, car off, USB, a session, the CarPlay link up or the phone connected over Bluetooth). It asks with its own
 * mDNS query (a legacy unicast query, RFC 6762 6.7, from a port of its own, which the phone answers directly), not
 * NsdManager: NsdService stops mdnsd when its last client goes, and DiPO's AirPlay advertisement runs on that mdnsd.
 * The query also gives the phone's IPv4 address, which needs no interface scope.
 * <p>
 * The request is the one libCarPlayCore's CarPlayControlClient sends: User-Agent AirPlay/320.17.6 and
 * AirPlay-Receiver-Device-ID, the AirPlay device id as a decimal number (TccCarPlayInternal_GetMACAddress: the
 * head unit's Bluetooth address with its first byte set to 0x11). 4 answered requests per car-on, 20 s apart.
 * State is touched on the main thread only; the query and the request run on their own thread.
 */
final class NemCtrl implements Runnable {
    private static final String TAG = "WlcpBridge";
    private static final String[] TYPE = {"_carplay-ctrl", "_tcp", "local"};
    /** Requests the phone answered, per car-on. */
    private static final int MAX_INVITES = 4;
    /** After an answered request, how long the session has to start before asking again. */
    private static final long CHECK_MS = 20000;
    /** First look after car-on, so a Bluetooth start already under way goes first. */
    private static final long FIRST_MS = 8000;
    /** How often to look: FAST_MS for the first FAST_FOR_MS after car-on, then SLOW_MS, until WINDOW_MS. */
    private static final long FAST_MS = 5000;
    private static final long SLOW_MS = 15000;
    private static final long FAST_FOR_MS = 120000;
    private static final long WINDOW_MS = 600000;
    /** Tries per phone when it does not answer the request. */
    private static final int TRIES = 3;

    private static final int T_A = 1;
    private static final int T_PTR = 12;
    private static final int T_SRV = 33;

    private static volatile HfDeviceBTCMService sSvc;
    private static int sGen;
    private static int sCount;
    private static long sOnAt;
    private static String sWhy;
    private static Handler sMain;

    private final int gen;

    private NemCtrl(int gen) {
        this.gen = gen;
    }

    private static synchronized Handler main() {
        if (sMain == null)
            sMain = new Handler(Looper.getMainLooper());
        return sMain;
    }

    /** The phone sppUp last saw (Wlcp$Spp.remember), or null. */
    static String cpPhone(Context c) {
        try {
            return c.getSharedPreferences("nem_wlcp", 0).getString("cp", null);
        } catch (Throwable t) {
            return null;
        }
    }

    /** Wlcp.onVehicleOn (BTCMSystem's thread). */
    static void vehicleOn() {
        try {
            main().post(new On());
        } catch (Throwable t) {
            Log.w(TAG, "CarPlay Wi-Fi", t);
        }
    }

    /** Car on (NemBoot, or ACC ON through vehicleOn): a new budget and a new look. Main thread. */
    static void carOn(HfDeviceBTCMService svc) {
        try {
            if (svc == null) {
                J j = HfDeviceBTCMService.nemJ();
                if (j != null)
                    svc = J.nemSvc(j);
            }
            if (svc != null)
                sSvc = svc;
            sGen++;
            sCount = 0;
            sWhy = null;
            sOnAt = SystemClock.elapsedRealtime();
            main().postDelayed(new NemCtrl(sGen), FIRST_MS);
        } catch (Throwable t) {
            Log.w(TAG, "CarPlay Wi-Fi", t);
        }
    }

    /** Main thread: one look, unless something holds the request. */
    public void run() {
        try {
            if (gen != sGen)
                return;
            long on = SystemClock.elapsedRealtime() - sOnAt;
            if (on > WINDOW_MS || sCount >= MAX_INVITES)
                return;
            String why = hold();
            long dev = why == null ? deviceId() : -1;
            if (why == null && dev < 0)
                why = "no Bluetooth address";
            if (why != null) {
                if (!why.equals(sWhy))
                    Log.i(TAG, "CarPlay Wi-Fi: not asking, " + why);
                sWhy = why;
                next(on < FAST_FOR_MS ? FAST_MS : SLOW_MS);
                return;
            }
            sWhy = null;
            new Thread(new Ask(gen, dev), "NemCtrl").start();
        } catch (Throwable t) {
            Log.w(TAG, "CarPlay Wi-Fi", t);
        }
    }

    private static void next(long ms) {
        main().postDelayed(new NemCtrl(sGen), ms);
    }

    /** Why no request may be sent now, or null. Main thread. */
    private static String hold() {
        HfDeviceBTCMService svc = sSvc;
        if (svc == null)
            return "Bluetooth not ready";
        if (Wlcp.sCarOff || Wlcp.dark())
            return "the car is off";
        if (svc.dK())
            return "a projection session runs";
        if (Wlcp.sComp == 1)
            return "USB CarPlay holds iAP2";
        String cp = cpPhone(svc);
        if (cp == null)
            return "no CarPlay phone known yet (CarPlay over Bluetooth once first)";
        if (svc.btcmIsSppConnectedDevice(cp))
            return "the CarPlay phone's Bluetooth link is up";
        if (Wlcp.held(cp))
            return "CarPlay was ended on the HU";
        if (Wlcp.switching())
            return "the driver profile just changed";
        BluetoothDevice d = svc.as(cp);
        if (d != null && Wlcp.blocked(svc, d))
            return "Bluetooth holds CarPlay for this phone";
        // Bluetooth reaches the phone (handsfree or media up): the CarPlay link follows (Wlcp$Spp). Only trying to
        // connect (btcmIsBusy) is no reason: the reconnect keeps trying while the phone's Bluetooth is off.
        if (d != null) {
            boolean[] up = svc.btcmGetConnectedProfilesAll(d);
            if (up != null)
                for (boolean b : up)
                    if (b)
                        return "the CarPlay phone is connected over Bluetooth";
        }
        return null;
    }

    /** The AirPlay device id as AirPlay-Receiver-Device-ID carries it, or -1. */
    private static long deviceId() {
        try {
            BluetoothAdapter a = BluetoothAdapter.getDefaultAdapter();
            String s = a == null ? null : a.getAddress();
            if (s == null)
                return -1;
            String[] p = s.split(":");
            if (p.length != 6)
                return -1;
            long v = 0x11;
            for (int i = 1; i < 6; i++)
                v = (v << 8) | Integer.parseInt(p[i], 16);
            return v;
        } catch (Throwable t) {
            return -1;
        }
    }

    private static final class On implements Runnable {
        public void run() {
            carOn(null);
        }
    }

    /** Own thread: find the phones, ask each. */
    private static final class Ask implements Runnable {
        private final int gen;
        private final long id;

        Ask(int gen, long id) {
            this.gen = gen;
            this.id = id;
        }

        public void run() {
            int best = 0;
            int found = 0;
            try {
                List<InetSocketAddress> phones = Mdns.find();
                found = phones.size();
                for (InetSocketAddress a : phones) {
                    int st = -1;
                    for (int i = 0; i < TRIES && st < 0; i++) {
                        if (i > 0)
                            SystemClock.sleep(1000);
                        st = send(a.getAddress(), a.getPort(), id);
                    }
                    if (st >= 200 && st < 300)
                        best = st;
                    else if (best == 0)
                        best = st;
                }
            } catch (Throwable t) {
                Log.w(TAG, "CarPlay Wi-Fi", t);
            }
            main().post(new Done(gen, found, best));
        }
    }

    /** Main thread, after a look: count it, and when to look again. */
    private static final class Done implements Runnable {
        private final int gen;
        private final int found;
        private final int status;

        Done(int gen, int found, int status) {
            this.gen = gen;
            this.found = found;
            this.status = status;
        }

        public void run() {
            if (gen != sGen)
                return;
            long on = SystemClock.elapsedRealtime() - sOnAt;
            long again = on < FAST_FOR_MS ? FAST_MS : SLOW_MS;
            if (found > 0 && status >= 200 && status < 300) {
                sCount++;
                Log.i(TAG, "asked the iPhone on the CarPlay Wi-Fi to start CarPlay (HTTP " + status + ", " + sCount
                        + " of " + MAX_INVITES + ")");
                Wlcp.ev("ctrl invite " + status);
                again = CHECK_MS;
            } else if (found > 0) {
                Log.i(TAG, "CarPlay Wi-Fi: the iPhone did not take the request (" + status + ")");
                Wlcp.ev("ctrl invite failed " + status);
            }
            next(again);
        }
    }

    /** One request; the HTTP status, or -1 when the phone did not answer. Not on the main thread. */
    private static int send(InetAddress host, int port, long id) {
        Socket s = new Socket();
        try {
            s.connect(new InetSocketAddress(host, port), 3000);
            s.setSoTimeout(3000);
            String req = "GET /ctrl-int/1/connect HTTP/1.1\r\n"
                    + "Host: " + host.getHostAddress() + ":" + port + "\r\n"
                    + "AirPlay-Receiver-Device-ID: " + id + "\r\n"
                    + "User-Agent: AirPlay/320.17.6\r\n"
                    + "Connection: close\r\n\r\n";
            OutputStream o = s.getOutputStream();
            o.write(req.getBytes("US-ASCII"));
            o.flush();
            BufferedReader r = new BufferedReader(new InputStreamReader(s.getInputStream(), "US-ASCII"));
            String line = r.readLine();
            if (line == null)
                return -1;
            String[] f = line.split(" ");
            return f.length > 1 ? Integer.parseInt(f[1]) : -1;
        } catch (Throwable t) {
            Log.i(TAG, "CarPlay Wi-Fi request to " + host.getHostAddress() + ":" + port + ": " + t);
            return -1;
        } finally {
            try {
                s.close();
            } catch (Throwable t) {
            }
        }
    }

    /**
     * A one-shot mDNS lookup of _carplay-ctrl._tcp.local: PTR, then SRV and A for what the answers left out. Sent
     * from an ephemeral port, so responders answer it by unicast (legacy unicast) and mdnsd is not involved.
     */
    static final class Mdns {
        /** Names are lowercased labels joined by 0x1f, so a dot inside a label stays one label. */
        private static final char SEP = '\u001f';

        private final Map<String, String[]> labels = new HashMap<String, String[]>();
        private final LinkedHashSet<String> instances = new LinkedHashSet<String>();
        private final Map<String, String> srvHost = new HashMap<String, String>();
        private final Map<String, Integer> srvPort = new HashMap<String, Integer>();
        private final Map<String, Inet4Address> addr = new HashMap<String, Inet4Address>();

        static List<InetSocketAddress> find() throws Exception {
            return new Mdns().run();
        }

        private List<InetSocketAddress> run() throws Exception {
            MulticastSocket s = new MulticastSocket();
            try {
                s.setTimeToLive(255);
                NetworkInterface ni = NetworkInterface.getByName("wlan0");
                if (ni != null)
                    s.setNetworkInterface(ni);
                String type = key(TYPE);
                labels.put(type, TYPE);
                for (int round = 0; round < 3; round++) {
                    List<String> qn = new ArrayList<String>();
                    List<Integer> qt = new ArrayList<Integer>();
                    if (round == 0) {
                        qn.add(type);
                        qt.add(T_PTR);
                    }
                    for (String in : instances)
                        if (!srvHost.containsKey(in)) {
                            qn.add(in);
                            qt.add(T_SRV);
                        }
                    for (String h : srvHost.values())
                        if (!addr.containsKey(h) && !qn.contains(h)) {
                            qn.add(h);
                            qt.add(T_A);
                        }
                    if (qn.isEmpty())
                        break;
                    ask(s, qn, qt, round == 0 ? 1500 : 1000);
                    if (round == 0 && instances.isEmpty())
                        break;
                }
            } finally {
                s.close();
            }
            List<InetSocketAddress> out = new ArrayList<InetSocketAddress>();
            for (String in : instances) {
                String h = srvHost.get(in);
                Inet4Address a = h == null ? null : addr.get(h);
                if (a != null)
                    out.add(new InetSocketAddress(a, srvPort.get(in)));
            }
            if (!instances.isEmpty())
                Log.i(TAG, "CarPlay Wi-Fi: " + instances.size() + " iPhone(s) advertise CarPlay, " + out.size()
                        + " with an address");
            return out;
        }

        private void ask(MulticastSocket s, List<String> qn, List<Integer> qt, long waitMs) throws Exception {
            int id = 1 + (int) (SystemClock.elapsedRealtime() & 0x7ffe);
            byte[] q = query(id, qn, qt);
            s.send(new DatagramPacket(q, q.length, InetAddress.getByName("224.0.0.251"), 5353));
            long end = SystemClock.elapsedRealtime() + waitMs;
            byte[] buf = new byte[9000];
            while (true) {
                long left = end - SystemClock.elapsedRealtime();
                if (left <= 0)
                    break;
                s.setSoTimeout((int) left);
                DatagramPacket p = new DatagramPacket(buf, buf.length);
                try {
                    s.receive(p);
                } catch (SocketTimeoutException e) {
                    break;
                }
                try {
                    parse(buf, p.getLength(), id);
                } catch (Throwable t) {
                    // a malformed answer: skip it
                }
            }
        }

        private byte[] query(int id, List<String> qn, List<Integer> qt) throws Exception {
            java.io.ByteArrayOutputStream o = new java.io.ByteArrayOutputStream();
            // header: id, flags 0 (a query), qdcount, an/ns/ar 0
            int[] head = {id >> 8, id, 0, 0, qn.size() >> 8, qn.size(), 0, 0, 0, 0, 0, 0};
            for (int h : head)
                o.write(h);
            for (int i = 0; i < qn.size(); i++) {
                for (String l : labels.get(qn.get(i))) {
                    byte[] lb = l.getBytes("UTF-8");
                    o.write(lb.length);
                    o.write(lb);
                }
                o.write(0);
                int t = qt.get(i);
                o.write(t >> 8);
                o.write(t);
                o.write(0);
                o.write(1);
            }
            return o.toByteArray();
        }

        private static String key(String[] l) {
            StringBuilder b = new StringBuilder();
            for (String s : l) {
                if (b.length() > 0)
                    b.append(SEP);
                b.append(s.toLowerCase());
            }
            return b.toString();
        }

        private static int u16(byte[] b, int p, int len) {
            if (p + 2 > len)
                throw new IllegalArgumentException("short");
            return ((b[p] & 0xff) << 8) | (b[p + 1] & 0xff);
        }

        /** The name at pos[0]; pos[0] moves past it. */
        private String name(byte[] b, int len, int[] pos) throws Exception {
            List<String> l = new ArrayList<String>();
            int p = pos[0];
            boolean jumped = false;
            int hops = 0;
            while (true) {
                if (p >= len)
                    throw new IllegalArgumentException("short");
                int n = b[p] & 0xff;
                if (n == 0) {
                    p++;
                    break;
                }
                if ((n & 0xc0) == 0xc0) {
                    int off = u16(b, p, len) & 0x3fff;
                    if (!jumped)
                        pos[0] = p + 2;
                    jumped = true;
                    if (++hops > 32)
                        throw new IllegalArgumentException("loop");
                    p = off;
                    continue;
                }
                if (p + 1 + n > len)
                    throw new IllegalArgumentException("short");
                l.add(new String(b, p + 1, n, "UTF-8"));
                p += 1 + n;
            }
            if (!jumped)
                pos[0] = p;
            String[] a = l.toArray(new String[l.size()]);
            String k = key(a);
            if (!labels.containsKey(k))
                labels.put(k, a);
            return k;
        }

        private void parse(byte[] b, int len, int id) throws Exception {
            if (len < 12 || u16(b, 0, len) != id || (b[2] & 0x80) == 0)
                return;
            int qd = u16(b, 4, len);
            int rr = u16(b, 6, len) + u16(b, 8, len) + u16(b, 10, len);
            int[] pos = {12};
            for (int i = 0; i < qd; i++) {
                name(b, len, pos);
                pos[0] += 4;
            }
            String type = key(TYPE);
            for (int i = 0; i < rr; i++) {
                String owner = name(b, len, pos);
                int t = u16(b, pos[0], len);
                int rdlen = u16(b, pos[0] + 8, len);
                int rd = pos[0] + 10;
                if (rd + rdlen > len)
                    return;
                if (t == T_PTR && owner.equals(type)) {
                    int[] p = {rd};
                    instances.add(name(b, len, p));
                } else if (t == T_SRV && rdlen >= 7) {
                    int[] p = {rd + 6};
                    srvPort.put(owner, u16(b, rd + 4, len));
                    srvHost.put(owner, name(b, len, p));
                } else if (t == T_A && rdlen == 4) {
                    byte[] a = new byte[4];
                    System.arraycopy(b, rd, a, 0, 4);
                    addr.put(owner, (Inet4Address) InetAddress.getByAddress(a));
                }
                pos[0] = rd + rdlen;
            }
        }
    }
}
