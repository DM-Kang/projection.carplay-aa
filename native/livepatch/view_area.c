/* CarPlay Scale, the part in libCarPlayCore: when a size other than 100% is chosen, the main display in the /info answer
 * also gets one full-screen view area with the dock at the side. DiPO scales the display's size in mm (epp/CarPlayScale);
 * by the car tests so far, iOS only draws to that size when a view area is there too. At 100% /info stays as DiPO built it.
 * A display that already has view areas (CarPlay Ultra's bottom dock) is left alone.
 *
 * Adapted from ferretfritter's screen.c (projection.carplay-aa#38), itself from cp-climate's hooks.c, GPL-3.0-or-later.
 * Based on LIVI by Lasse Heitgres (https://github.com/f-io/LIVI): the view area's layout.
 *
 * Runs inside DiPO: no globals, no libc; the library is reached through the table (view_area.S), which livepatch fills. */

/* ---- the setting, read for each answer. The same rules as epp/CarPlayScale. ---- */

/* the value of the first "key=" line: a one or two digit number, 100 for anything else, -1 without the line */
static int setting(const char *b, long n, const char *key)
{
    long i, j, k;
    int v;
    for (i = 0; i < n; i++) {
        if (i && b[i - 1] != '\n')
            continue;
        for (j = i, k = 0; key[k] && j < n && b[j] == key[k]; j++, k++)
            ;
        if (key[k] || j >= n || b[j] != '=')
            continue;
        j++;
        for (v = 0, k = j; j < n && j < k + 2 && b[j] >= '0' && b[j] <= '9'; j++)
            v = v * 10 + b[j] - '0';
        return j == k || (j < n && b[j] > ' ') ? 100 : v;
    }
    return -1;
}

/* 0..10 = 50%..150%; 5, no line and anything else = 100% */
#define STOCK 5
static int scale_index(const char *b, long n)
{
    int v = setting(b, n, "scale_mode") == 0 ? setting(b, n, "scale_global") : -1;
    if (v < 0)
        v = setting(b, n, "carplay_scale");
    return v >= 0 && v <= 10 ? v : STOCK;
}

typedef const void *CF;
extern const int table[] __attribute__((visibility("hidden")));
long sys3(long nr, long a, long b, long c) __attribute__((visibility("hidden")));
#define AT(i) ((void *)((const char *)table + table[i]))
#define FN(i, type) ((type)AT(i))
/* the order of view_calls[] in livepatch.c */
enum { T_LOGCAT, T_KEYS, T_VALUES, T_ARRAYS, T_TRUE, T_FALSE, T_GET, T_SET, T_SET_INT, T_RELEASE, T_COUNT, T_ITEM,
       T_NEW_ARRAY, T_APPEND, T_NEW_DICT, T_APPLY, T_TYPE, T_ARRAY_TYPE, T_DICT_TYPE, T_LOG };

/* a constant CFLite string, as the compiler lays out the library's own */
#define CFS(name, text) static const struct { unsigned type, refs; char s[sizeof(text)]; } name \
    __attribute__((aligned(4))) = { 0x10756u, 0x7fffffffu, text }
CFS(K_displays, "displays");
CFS(K_widthPixels, "widthPixels");
CFS(K_heightPixels, "heightPixels");
CFS(K_originX, "originXPixels");
CFS(K_originY, "originYPixels");
CFS(K_viewAreas, "viewAreas");
CFS(K_initial, "initialViewArea");
CFS(K_adjacent, "adjacentViewAreas");
CFS(K_edge, "viewAreaStatusBarEdge");
CFS(K_transition, "viewAreaTransitionControl");
CFS(K_focus, "viewAreaSupportsFocusTransfer");
CFS(K_safe, "safeArea");
CFS(K_outside, "drawUIOutsideSafeArea");
CFS(K_corners, "cornerMasks");

static CF get(CF d, CF k) { return FN(T_GET, CF (*)(CF, CF))(d, k); }
static void set(CF d, CF k, CF v) { FN(T_SET, void (*)(CF, CF, CF))(d, k, v); }
static void set_int(CF d, CF k, long long v) { FN(T_SET_INT, int (*)(CF, CF, long long))(d, k, v); }
static void release(CF o) { if (o) FN(T_RELEASE, void (*)(CF))(o); }
static int is(CF o, int type) { return o && FN(T_TYPE, unsigned long (*)(CF))(o) == FN(type, unsigned long (*)(void))(); }
static CF new_array(void) { return FN(T_NEW_ARRAY, CF (*)(CF, long, CF))(0, 0, *(CF *)AT(T_ARRAYS)); }
static CF new_dict(void) { return FN(T_NEW_DICT, CF (*)(CF, long, CF, CF))(0, 0, *(CF *)AT(T_KEYS), *(CF *)AT(T_VALUES)); }
static void append(CF a, CF v) { FN(T_APPEND, void (*)(CF, CF))(a, v); }
static void copy_entry(CF key, CF value, void *into) { set((CF)into, key, value); }

static void whole_screen(CF d, CF w, CF h)
{
    set(d, &K_widthPixels, w);
    set(d, &K_heightPixels, h);
    set_int(d, &K_originX, 0);
    set_int(d, &K_originY, 0);
}

static int chosen(void)
{
    char b[4096];
    long n = 0, r, fd = sys3(5, (long)"/data/nemesis/epp/settings", 0, 0); /* open */
    if (fd < 0)
        return STOCK;
    while (n < (long)sizeof b && (r = sys3(3, fd, (long)(b + n), (long)sizeof b - n)) > 0) /* read */
        n += r;
    sys3(6, fd, 0, 0); /* close */
    return scale_index(b, n);
}

/* info: the /info answer. The display list and the display in it are copied, not changed: DiPO may keep them. */
__attribute__((visibility("hidden"))) void view_area(CF info)
{
    CF displays, first, w, h, out, copy, areas, area, safe, adjacent, yes, no;
    long i, n;
    int index = chosen();
    if (index == STOCK || !is(info, T_DICT_TYPE))
        return;
    displays = get(info, &K_displays);
    if (!is(displays, T_ARRAY_TYPE) || (n = FN(T_COUNT, long (*)(CF))(displays)) < 1)
        return;
    first = FN(T_ITEM, CF (*)(CF, long))(displays, 0);
    if (!is(first, T_DICT_TYPE) || get(first, &K_viewAreas))
        return;
    w = get(first, &K_widthPixels);
    h = get(first, &K_heightPixels);
    if (!w || !h)
        return;

    /* a slot holds the variable's address, and the variable holds the object (the callback structs are used in place) */
    yes = **(CF **)AT(T_TRUE);
    no = **(CF **)AT(T_FALSE);
    out = new_array();
    copy = new_dict();
    areas = new_array();
    area = new_dict();
    safe = new_dict();
    adjacent = new_array();
    if (out && copy && areas && area && safe && adjacent && yes && no) {
        whole_screen(area, w, h);
        set_int(area, &K_edge, 2); /* the dock at the side, where it is without a view area */
        set(area, &K_transition, no);
        set(area, &K_focus, no);
        whole_screen(safe, w, h);
        set(safe, &K_outside, yes);
        set(area, &K_safe, safe);
        append(areas, area);
        FN(T_APPLY, void (*)(CF, void (*)(CF, CF, void *), void *))(first, copy_entry, (void *)copy);
        if (!get(copy, &K_corners))
            set(copy, &K_corners, no);
        set(copy, &K_viewAreas, areas);
        set_int(copy, &K_initial, 0);
        set(copy, &K_adjacent, adjacent);
        append(out, copy);
        for (i = 1; i < n; i++)
            append(out, FN(T_ITEM, CF (*)(CF, long))(displays, i));
        set(info, &K_displays, out);
        FN(T_LOG, void (*)(void *, const char *, int, const char *, ...))(AT(T_LOGCAT), "carplay-scale", 50,
            "CarPlay Scale: view area added to /info, setting %d\n", index);
    }
    release(out);
    release(copy);
    release(areas);
    release(area);
    release(safe);
    release(adjacent);
}
