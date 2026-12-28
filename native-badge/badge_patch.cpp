#include <android/log.h>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <dlfcn.h>
#include <initializer_list>
#include <pthread.h>
#include <sys/mman.h>
#include <unistd.h>

// Extends the remaining same-shape Dart `cmp userId,#999` predicates in
// MiuiHome libapp.so (folder-preview / extra badge surfaces) to registered
// clone users, complementing the 5 sites the security wrapper already
// patches. Sites are located by exact 5-word instruction sequences verified
// against the OS4.0.2.0 sample; anything unmatched is left untouched.

extern "C" void miapp_dart_x0();
extern "C" void miapp_dart_x1();
extern "C" void miapp_dart_x2();

extern "C" __attribute__((visibility("hidden"))) int miapp_dart_validate(int64_t id) {
    if (id < 991 || id > 999) return 0;
    if (id == 999) return 1;  // stock xspace; Security fn only knows extras
    using Fn = bool (*)(int32_t);
    static Fn fn = reinterpret_cast<Fn>(
        dlsym(RTLD_DEFAULT, "Security_is_xspace_user_id"));
    return fn ? (fn(static_cast<int32_t>(id)) ? 1 : 0) : 1;
}

struct Site { uint32_t seq[5]; void (*helper)(); };
static const Site kSites[] = {
    {{0xb7f80282,0xf10f9c5f,0x5400024c,0x9140c771,0xf9474231}, miapp_dart_x2},
    {{0xf8473001,0xf10f9c3f,0x910082d0,0x9100c2d1,0x9a910203}, miapp_dart_x1},
    {{0xf8473002,0xf10f9c5f,0x910082d0,0x9100c2d1,0x9a910200}, miapp_dart_x2},
    {{0xf8473002,0xf10f9c5f,0x910082d0,0x9100c2d1,0x9a910203}, miapp_dart_x2},
    {{0xf8407001,0xf10f9c3f,0x5400008d,0x9140b760,0xf9417800}, miapp_dart_x1},
    {{0xf8473020,0xf10f9c1f,0x540004e1,0xf85e03a4,0xf85ff080}, miapp_dart_x0},
    {{0xf8473040,0xf10f9c1f,0x540003c0,0xf85ff040,0xd34c7c00}, miapp_dart_x0},
    {{0xf8473020,0xf10f9c1f,0x54000201,0xf85e83a1,0x97b5af3c}, miapp_dart_x0},
    {{0xf8473080,0xf10f9c1f,0x540003c0,0xf85ff080,0xd34c7c00}, miapp_dart_x0},
};
static constexpr int kCount = sizeof(kSites) / sizeof(kSites[0]);

static bool branch(uintptr_t from, uintptr_t to, uint32_t* out) {
    int64_t delta = static_cast<int64_t>(to) - static_cast<int64_t>(from);
    if ((delta & 3) || delta < -(1LL << 27) || delta >= (1LL << 27)) return false;
    *out = 0x14000000 | (static_cast<uint32_t>(delta / 4) & 0x03ffffff);
    return true;
}

static void* nearby(uintptr_t base, size_t size) {
    uintptr_t aligned = base & ~(size - 1);
    for (uintptr_t distance = size; distance < 0x07000000; distance += size) {
        for (int sign : {1, -1}) {
            auto at = aligned + sign * distance;
            void* p = mmap(reinterpret_cast<void*>(at), size,
                           PROT_READ | PROT_WRITE,
                           MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED_NOREPLACE,
                           -1, 0);
            if (p == MAP_FAILED) continue;
            if (reinterpret_cast<uintptr_t>(p) == at) return p;
            munmap(p, size);
        }
    }
    return nullptr;
}

struct Range { uintptr_t start, end; };

static bool find_libapp(Range* exec, uintptr_t* base) {
    FILE* f = fopen("/proc/self/maps", "r");
    if (!f) return false;
    char line[1024];
    bool found = false;
    while (fgets(line, sizeof(line), f)) {
        if (!strstr(line, "libapp.so")) continue;
        uintptr_t start, end, offset;
        char perms[8] = {};
        if (sscanf(line, "%lx-%lx %7s %lx", &start, &end, perms, &offset) != 4)
            continue;
        if (offset == 0) *base = start;
        if (strchr(perms, 'x')) { *exec = {start, end}; found = true; }
    }
    fclose(f);
    return found && *base;
}

static bool patch_once() {
    Range exec{}; uintptr_t base = 0;
    if (!find_libapp(&exec, &base)) return false;
    uintptr_t hits[kCount] = {};
    int found = 0;
    for (int i = 0; i < kCount; i++) {
        for (uintptr_t at = exec.start; at + 20 <= exec.end; at += 4) {
            if (!memcmp(reinterpret_cast<void*>(at), kSites[i].seq, 20)) {
                if (hits[i]) { hits[i] = 0; break; }  // ambiguous: skip
                hits[i] = at;
            }
        }
        if (hits[i]) found++;
    }
    __android_log_print(ANDROID_LOG_INFO, "MiAppDartBadge",
                        "badge patch extra sites matched %d/%d", found, kCount);
    if (!found) return true;  // libapp mapped but shape changed; don't retry
    size_t pageSize = static_cast<size_t>(sysconf(_SC_PAGESIZE));
    auto code = static_cast<uint32_t*>(nearby(hits[0] ? hits[0] : exec.start, pageSize));
    if (!code) return true;
    uint32_t entry[kCount] = {};
    for (int i = 0; i < kCount; i++) {
        if (!hits[i]) continue;
        auto thunk = code + i * 32;
        uintptr_t pc = reinterpret_cast<uintptr_t>(thunk);
        const uint32_t instructions[] = {
            0xa93f45f0, 0x910003f0, 0xd10041f1, 0x927cee31,
            0x9100023f, 0xa9bf7bf0, 0x58000150, 0xd63f0200,
            0xa8c17bf0, 0x9100021f, 0xa97f45f0, 0,
            0xd503201f, 0xd503201f, 0xd503201f, 0xd503201f};
        memcpy(thunk, instructions, sizeof(instructions));
        auto helper = kSites[i].helper;
        memcpy(thunk + 16, &helper, sizeof(helper));
        uintptr_t cmp = hits[i] + 4;
        if (!branch(pc + 44, cmp + 4, thunk + 11) ||
            !branch(cmp, pc, &entry[i])) { munmap(code, pageSize); return true; }
    }
    __builtin___clear_cache(reinterpret_cast<char*>(code),
                            reinterpret_cast<char*>(code) + pageSize);
    if (mprotect(code, pageSize, PROT_READ | PROT_EXEC)) {
        munmap(code, pageSize); return true;
    }
    int patched = 0;
    for (int i = 0; i < kCount; i++) {
        if (!hits[i]) continue;
        uintptr_t cmp = hits[i] + 4;
        uintptr_t page = cmp & ~(pageSize - 1);
        if (mprotect(reinterpret_cast<void*>(page), pageSize,
                     PROT_READ | PROT_WRITE | PROT_EXEC)) continue;
        __atomic_store_n(reinterpret_cast<uint32_t*>(cmp), entry[i],
                         __ATOMIC_RELEASE);
        __builtin___clear_cache(reinterpret_cast<char*>(cmp),
                                reinterpret_cast<char*>(cmp) + 4);
        mprotect(reinterpret_cast<void*>(page), pageSize,
                 PROT_READ | PROT_EXEC);
        patched++;
    }
    __android_log_print(ANDROID_LOG_INFO, "MiAppDartBadge",
                        "badge patch extra predicates active: %d sites", patched);
    return true;
}

static void* worker(void*) {
    for (int i = 0; i < 600; i++) {
        if (patch_once()) return nullptr;
        usleep(100000);
    }
    __android_log_print(ANDROID_LOG_ERROR, "MiAppDartBadge",
                        "badge patch: libapp.so not mapped after 60s");
    return nullptr;
}

__attribute__((constructor)) static void init() {
    pthread_t t;
    if (!pthread_create(&t, nullptr, worker, nullptr)) pthread_detach(t);
}
