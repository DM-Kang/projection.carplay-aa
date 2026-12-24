/* view_area.c on a PC: a small CFLite, reached through the table as on the unit, and settings files read through sys3.
 * Needs a non-PIE build (the table's offsets are 32-bit). Run by view_test.py. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { STRING = 0x10756, DICT = 1, ARRAY, NUMBER, BOOLEAN };
struct obj {
    unsigned type, refs;
    char s[8]; /* a constant string's text starts here */
    long long v;
    int n;
    const struct obj *k[24], *o[24];
};
typedef const struct obj *O;

int table[20];
void view_area(const void *info);

static const char *settings;
static long pos;
static int logged = -1;
long sys3(long nr, long a, long b, long c)
{
    long n;
    if (nr == 5) {
        pos = 0;
        return settings && !strcmp((const char *)a, "/data/nemesis/epp/settings") ? 7 : -2;
    }
    if (nr == 6)
        return 0;
    n = (long)strlen(settings) - pos;
    n = n < c ? n : c;
    n = n < 5 ? n : 5; /* short reads */
    memcpy((void *)b, settings + pos, (size_t)n);
    pos += n;
    return n;
}

static int keys, values, arrays; /* the callback structs: only their addresses matter */
static void *p_keys = &keys, *p_values = &values, *p_arrays = &arrays;
static struct obj t = {BOOLEAN, 1, "", 1, 0, {0}, {0}}, f = {BOOLEAN, 1, "", 0, 0, {0}, {0}};
static O v_true = &t, v_false = &f; /* kCFLBooleanTrue is a variable that holds the object */
static O *p_true = &v_true, *p_false = &v_false;

static void check(int ok, const char *what)
{
    if (!ok) {
        printf("view_area FAIL: %s\n", what);
        exit(1);
    }
}
static struct obj *new_obj(unsigned type)
{
    struct obj *o = calloc(1, sizeof *o);
    o->type = type;
    o->refs = 1;
    return o;
}
static O retain(O o)
{
    check(o != NULL, "a null object was stored");
    if (o->type != STRING)
        ((struct obj *)o)->refs++;
    return o;
}
static unsigned long type_of(O o) { return o->type; }
static unsigned long dict_type(void) { return DICT; }
static unsigned long array_type(void) { return ARRAY; }
static O get(O d, O k)
{
    int i;
    check(d->type == DICT, "get on a dictionary");
    for (i = 0; i < d->n; i++)
        if (!strcmp(d->k[i]->s, k->s))
            return d->o[i];
    return NULL;
}
static void set(struct obj *d, O k, O v)
{
    int i;
    check(d->type == DICT && k->type == STRING, "set on a dictionary with a string key");
    for (i = 0; i < d->n && strcmp(d->k[i]->s, k->s); i++)
        ;
    d->k[i] = k;
    d->o[i] = retain(v);
    d->n += i == d->n;
}
static void release(O o) { check(o->type != STRING && ((struct obj *)o)->refs-- > 0, "released too often"); }
static int set_int(struct obj *d, O k, long long v)
{
    struct obj *o = new_obj(NUMBER);
    o->v = v;
    set(d, k, o);
    release(o);
    return 0;
}
static long count(O a) { return a->n; }
static O item(O a, long i) { return a->o[i]; }
static O make_array(O alloc, long cap, const void *cb)
{
    check(!alloc && !cap && cb == &arrays, "the array callbacks");
    return new_obj(ARRAY);
}
static O make_dict(O alloc, long cap, const void *k, const void *v)
{
    check(!alloc && !cap && k == &keys && v == &values, "the dictionary callbacks");
    return new_obj(DICT);
}
static void append(struct obj *a, O v)
{
    check(a->type == ARRAY, "append to an array");
    a->o[a->n++] = retain(v);
}
static void apply(O d, void (*fn)(O, O, void *), void *arg)
{
    int i;
    for (i = 0; i < d->n; i++)
        fn(d->k[i], d->o[i], arg);
}
static void log_line(void *cat, const char *fn, int level, const char *fmt, int index)
{
    (void)cat, (void)fn, (void)level, (void)fmt;
    logged = index;
}

#define K(text) ({ static const struct { unsigned type, refs; char s[sizeof(text)]; } k = { STRING, 1, text }; (O)(const void *)&k; })
static char out[2048];
static void show(O o)
{
    int i;
    char *e = out + strlen(out);
    if (o->type == NUMBER)
        sprintf(e, "%lld", o->v);
    else if (o->type == BOOLEAN)
        strcat(out, o->v ? "true" : "false");
    else if (o->type == STRING)
        strcat(out, o->s);
    else {
        strcat(out, o->type == DICT ? "{" : "[");
        for (i = 0; i < o->n; i++) {
            if (i)
                strcat(out, " ");
            if (o->type == DICT)
                sprintf(out + strlen(out), "%s=", o->k[i]->s);
            show(o->o[i]);
        }
        strcat(out, o->type == DICT ? "}" : "]");
    }
}

static struct obj *display(int w, int h)
{
    struct obj *d = new_obj(DICT);
    set_int(d, K("widthPixels"), w);
    set_int(d, K("heightPixels"), h);
    set_int(d, K("widthPhysical"), 304);
    return d;
}

/* /info after view_area with these settings; index: what it logged, -1 = left alone */
static void run(const char *text, O displays, int index, const char *want)
{
    struct obj *info = new_obj(DICT);
    settings = text;
    logged = -1;
    if (displays)
        set(info, K("displays"), displays);
    view_area(info);
    out[0] = 0;
    show(info);
    if (logged != index || (want && strcmp(out, want))) {
        printf("view_area FAIL: settings [%s] logged %d, want %d\n  got  %s\n  want %s\n", text ? text : "none", logged, index, out, want ? want : "");
        exit(1);
    }
}

#define RECT "widthPixels=1920 heightPixels=720 originXPixels=0 originYPixels=0"
#define DISPLAY "widthPixels=1920 heightPixels=720 widthPhysical=304"
#define ADDED " cornerMasks=false viewAreas=[{" RECT " viewAreaStatusBarEdge=2 viewAreaTransitionControl=false" \
    " viewAreaSupportsFocusTransfer=false safeArea={" RECT " drawUIOutsideSafeArea=true}}] initialViewArea=0 adjacentViewAreas=[]"

int main(void)
{
    static const struct { const char *text; int index; } rules[] = {
        {"", -1}, {"carplay_scale=0\n", 0}, {"logging=0\ncarplay_scale=6", 6}, {"carplay_scale=1\r\n", 1}, {"carplay_scale=5\n", -1},
        {"carplay_scale=3\n", 3}, {"carplay_scale=10\n", 10}, {"carplay_scale=10", 10}, {"carplay_scale=10\r\n", 10}, {"carplay_scale=11\n", -1},
        {"carplay_scale=100\n", -1}, {"carplay_scale=1x\n", -1}, {"scale_mode=0\nscale_global=10\ncarplay_scale=1\n", 10},
        {"carplay_scale=7\n", 7}, {"carplay_scale=12\n", -1}, {"carplay_scale=\n", -1}, {"xcarplay_scale=0\ncarplay_scaled=1\n", -1},
        {"carplay_scale=2\ncarplay_scale=6\n", 2}, /* the first line, as CarPlayScale.read */
        {"scale_mode=0\nscale_global=6\ncarplay_scale=1\n", 6}, {"scale_mode=1\nscale_global=6\ncarplay_scale=1\n", 1},
        {"scale_global=6\ncarplay_scale=1\n", 1}, {"scale_mode=0\ncarplay_scale=1\n", 1},
        {"scale_mode=0\nscale_global=x\ncarplay_scale=1\n", -1}, /* a bad global line is 100%, not the phone's own */
    };
    void *to[20] = {&keys, &p_keys, &p_values, &p_arrays, &p_true, &p_false, get, set, set_int, release, count, item, make_array,
                    append, make_dict, apply, type_of, array_type, dict_type, log_line};
    struct obj *one = new_obj(ARRAY), *two = new_obj(ARRAY), *has = new_obj(ARRAY), *none = new_obj(ARRAY), *d;
    unsigned i;
    for (i = 0; i < 20; i++) {
        long off = (char *)to[i] - (char *)table;
        table[i] = (int)off;
        check(table[i] == off, "build with -no-pie");
    }
    append(one, display(1920, 720));
    append(two, display(1920, 720));
    append(two, display(800, 480));
    d = display(1920, 720);
    set(d, K("viewAreas"), none);
    append(has, d);

    run("carplay_scale=1\n", one, 1, "{displays=[{" DISPLAY ADDED "}]}");
    run("carplay_scale=1\n", two, 1, "{displays=[{" DISPLAY ADDED "} {widthPixels=800 heightPixels=480 widthPhysical=304}]}");
    out[0] = 0;
    show(one);
    check(!strcmp(out, "[{" DISPLAY "}]"), "DiPO's own list was changed");
    run("carplay_scale=1\n", has, -1, "{displays=[{" DISPLAY " viewAreas=[]}]}");
    run("carplay_scale=1\n", none, -1, "{displays=[]}");
    run("carplay_scale=1\n", NULL, -1, "{}");
    run(NULL, one, -1, "{displays=[{" DISPLAY "}]}");
    for (i = 0; i < sizeof rules / sizeof rules[0]; i++)
        run(rules[i].text, one, rules[i].index, rules[i].index < 0 ? "{displays=[{" DISPLAY "}]}" : NULL);
    puts("view_area ok");
    return 0;
}
