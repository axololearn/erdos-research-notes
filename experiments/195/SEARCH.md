# Discovery log for the one-ray certificate

The verification of the theorem uses only Python and the supplied certificate. The C++ programs and Z3 explain how the certificate was found. The search below is optional. Solver heuristics and different builds can produce different traces.

~~~sh
c++ -std=c++17 -O3 ../lag195.cpp -o lag195
c++ -std=c++17 -O3 resolve.cpp -o resolve
./lag195 300 7 2 0 0 1 > one.cnf
z3 -dimacs -st sat.drat.file=one.drat sat.elim_vars=false sat.bce=false sat.ate=false sat.probing=false sat.asymm_branch=false one.cnf
./resolve one.cnf one.drat one.chain
python3 -B check_chains.py one.chain 300 7 2
~~~

The CNF and solver log are intermediate search files. The extractor tries to prove learned clauses by unit propagation under their negations. It traces dependencies backwards from each contradiction and keeps the resulting chain of resolutions. It can ignore an unusable hint. Only steps needed for the final empty clause survive. The checker reconstructs each original axiom and checks the resolution steps directly. The proof file is a decimal text with one row of initial clause indices and further rows giving the chains. Compression uses Python's lzma module and Base64 to keep the files text-only.

From this directory, recover the supplied input as follows.

~~~sh
python3 -B -c "from check_chains import bundle; import sys; sys.stdout.buffer.write(bundle())" > original.chain
~~~
