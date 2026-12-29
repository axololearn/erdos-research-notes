// Filter LRAT hints to strict RUP steps. Check output again using rup.cpp.
#ifdef NDEBUG
#error Compile with assertions enabled.
#endif
#include <cassert>
#include <fstream>
#include <iostream>
#include <string>
#include <utility>
#include <vector>
using namespace std;

static int getInt(istream& f) {
    int x;
    assert(f >> x);
    return x;
}
static vector<int> readClause(istream& f, int n) {
    vector<int> c;
    for (int x; (x=getInt(f)); ) {
        assert(-n <= x && x <= n);
        c.push_back(x);
    }
    return c;
}

int main(int argc, char **argv) {
    assert(argc==3);
    ifstream cnf(argv[1]), proof(argv[2]);
    string a,b;
    assert((cnf >> a >> b) && a=="p" && b=="cnf");
    int n=getInt(cnf), m=getInt(cnf);
    assert(0<n && n<100000 && 0<m && m<10000000);
    vector<vector<int>> db(1);
    for (int i=0; i<m; ++i) db.push_back(readClause(cnf,n));
    assert((cnf >> ws).eof());
    vector<int> mark(2*n+1);
    for (;;) {
        int id=getInt(proof);
        if ((proof >> ws).peek()=='d') {
            proof.ignore();
            while (getInt(proof)) {}
            continue;
        }
        assert(id>0 && size_t(id)==db.size());
        auto clause=readClause(proof,n);
        for (int lit:clause) mark[n-lit]=id;
        cout << id << ' ';
        for (int lit : clause) cout << lit << ' ';
        cout << "0 ";
        vector<int> hints;
        for (int j; (j=getInt(proof)); ) {
            assert(0<j && j<id);
            hints.push_back(j);
        }
        bool conflict=false, changed=true;
        while (!conflict && changed) {
            changed=false;
            for (int j : hints) {
                bool skip=false;
                int unit=0;
                for (int lit : db[j]) {
                    if (mark[n-lit]==id) continue;
                    if (mark[n+lit]==id || (unit && unit!=lit)) {
                        skip=true;
                        break;
                    }
                    unit=lit;
                }
                if (skip) continue;
                cout << j << ' ';
                if (!unit) {
                    conflict=true;
                    break;
                }
                mark[n+unit]=id;
                changed=true;
            }
        }
        cout << "0\n";
        if (!conflict) cerr << "failed " << id << endl;
        assert(conflict);
        if (clause.empty()) {
            cerr << "RUP, empty clause at " << id << '\n';
            return 0;
        }
        db.push_back(std::move(clause));
    }
}
