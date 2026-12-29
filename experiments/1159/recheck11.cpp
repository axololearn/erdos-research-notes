// Independent exclusion for 13 to 16 affine points in PG(2,11).
// Start from every allowed point, deleting points from overloaded lines.
// This search branches in the opposite direction to once.cpp.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <utility>
#include <vector>
#ifdef NDEBUG
#error "Keep assertions enabled"
#endif

using namespace std;
using Points = __uint128_t;
constexpr int q = 11;
constexpr int maximum = 16;
Points lines[132];
int fourth;
uint64_t calls;

int count(Points a) {
    return __builtin_popcountll(uint64_t(a)) + __builtin_popcountll(uint64_t(a >> 64));
}

int idx(int i, int j) { return q*i + j; }
int intercept(int x, int y, int slope) {
    return slope == q ? x : (y + (q-slope)*x) % q;
}
bool mandatory(int t) { return t >= 2 && t < q && t != fourth; }

bool remove_overloads(Points current, Points removable) {
    ++calls;
    if (count(current) < 13) return false;
    // The cardinality constraint acts like one more overloaded line.
    Points options = removable;
    int worst = max(0, count(current) - maximum);
    for (int t = 0; t <= q; ++t) {
        for (int a = 0; a < q; ++a) {
            Points line = lines[idx(t,a)];
            int occ = count(current & line);
            if (occ == 0 && mandatory(t)) return false;
            int loss = occ - (mandatory(t) ? 4 : 3);
            if (loss > 0 && count(line & removable) < loss) return false;
            if (loss > worst) {
                worst = loss;
                options = line & removable;
            }
        }
    }
    if (worst == 0) return true;
    // Split by the first deletion from the chosen line. Earlier
    // options must remain in current in all later branches.
    while (options) {
        Points x = options & -options;
        options ^= x;
        removable ^= x;
        if (remove_overloads(current ^ x, removable)) return true;
    }
    return false;
}

// Work with admitted intercepts. Maximize the horizontal mask first,
// then the vertical one. The two translations are chosen independently.
int scale[1<<q][q];
vector<int> masks[q+1], canonical[q+1];

void setup() {
    for (int m = 1; m < (1<<q)-1; ++m) {
        int a = __builtin_popcount(m);
        masks[a].push_back(m);
        for (int s = 1; s < q; ++s) {
            for (int d = 0; d < q; ++d) {
                int b = 0;
                for (int j = 0; j < q; ++j)
                    if ((m >> j) & 1) b |= 1 << ((s*j+d)%q);
                scale[m][s] = max(b, scale[m][s]);
            }
        }
        if (scale[m][1] == m) canonical[a].push_back(m);
    }
    for (int x = 0; x < q; ++x)
        for (int y = 0; y < q; ++y)
            for (int t = 0; t <= q; ++t)
                lines[idx(t,intercept(x,y,t))] |= Points(1) << idx(x,y);
    for (auto line : lines) assert(count(line) == q);
}

bool profile_check(int profile, int pairs_expected, int passed_expected) {
    int a = profile/1000, b = profile/100%10, c = profile/10%10, d = profile%10;
    int pairs = 0, passed = 0;
    calls = 0;
    for (int X : canonical[q-a]) for (int Y : canonical[q-b]) {
        int best = 0;
        for (int s = 1; s < q; ++s)
            best = max(best, scale[X][s] + (scale[Y][s] << q));
        if (best != X + (Y << q)) continue;
        ++pairs;
        for (int D : masks[q-c]) {
            vector<pair<int,int>> base;
            for (int x = 0; x < q; ++x) for (int y = 0; y < q; ++y)
                if (((X>>x) & (Y>>y) & (D>>intercept(x,y,1))) & 1)
                    base.emplace_back(x,y);
            if (base.size() < 13) continue;
            for (fourth = 2; fourth < q; ++fourth) {
                Points candidates[q] = {};
                int allowed[132] = {};
                for (auto [x,y] : base) {
                    int h = intercept(x,y,fourth);
                    candidates[h] |= Points(1) << idx(x,y);
                    for (int t = 2; t < q; ++t) if (mandatory(t))
                        allowed[idx(t,intercept(x,y,t))] |= 1<<h;
                }
                // Every mandatory line must retain a candidate after
                // deleting d of the fourth-direction intercepts.
                vector<int> tests;
                bool fail = false;
                for (int t = 2; t < q; ++t) if (mandatory(t))
                    for (int i = 0; i < q; ++i) {
                        int m = allowed[idx(t,i)];
                        if (!m) fail = true;
                        if (__builtin_popcount(m) <= d) tests.push_back(m);
                    }
                if (fail) continue;
                for (int R : masks[q-d]) {
                    bool ok = true;
                    for (int test : tests) if (!(test & R)) { ok = false; break; }
                    if (!ok) continue;
                    Points current = 0;
                    for (int h = 0; h < q; ++h) if ((R>>h) & 1)
                        current |= candidates[h];
                    if (count(current) < 13) continue;
                    ++passed;
                    if (remove_overloads(current,current)) return true;
                }
            }
        }
    }
    cout << profile << " " << pairs << " " << passed << " " << calls << endl;
    assert(pairs == pairs_expected && passed == passed_expected);
    return false;
}

int main() {
    setup();
    if (profile_check(5552,188,5910) || profile_check(5543,188,23284) ||
        profile_check(5444,136,49538) || profile_check(6651,188,16)) {
        cout << "witness" << endl;
        return 1;
    }
    cout << "no solution" << endl;
}
