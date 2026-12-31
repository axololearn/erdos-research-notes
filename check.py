"""Run each finite check with assertions enabled from a clean checkout."""
from pathlib import Path
import subprocess
import sys
import tempfile
import shutil
import hashlib
ROOT = Path(__file__).resolve().parent

def main():
    if not __debug__ or sys.version_info < (3,10):
        raise SystemExit("Use Python >=3.10 without -O")
    scripts = [
        '635/powers',
        '635/band',
        '25/copiers',
        '25/choose',
        '461/jordan',
        '635/alternating',
        '635/minimum',
        '635/root',
        '25/faces',
        '25/fibers',
        '25/profiles',
        '25/restrictions',
        '677/menores',
        '677/polos',
        '677/conicas',
        '677/resto',
        '677/reciprocidad',
        '677/criticos',
        '749/doce',
        '749/coronas',
        '273/bases',
        '1206/margenes',
        '749/modulos',
        '749/producto',
        '749/traslados',
        '317/umbrales',
        '317/constante',
        '317/extremos',
        '357/fases',
        '1200/retardo',
        '85/carga',
        '85/ciclos',
        '85/minimo',
        '85/grupo',
        '357/cyclic',
        '357/bandas_ind',
        '51/transfer',
        '238/components',
        '238/copies',
        '51/caps',
        '719/precio',
        '719/torneos',
        '51/cut',
        '51/box',
        '719/orden',
        '1146/coupling',
        '1210/grados',
        '1146/diagonal',
        '963/progression',
        '1146/blocks',
        '243/classes',
        '243/minima',
        '243/backward',
        '312/check_sampling',
        '312/lotes',
        '312/parejas',
        '312/width',
        '635/interpolation',
        '635/certificate',
        '635/path',
        '635/states',
        '44/lifts',
        '44/trees',
        '261/bloques',
        '616/star',
        '461/modelo',
        '470/salto',
        '470/ocho',
        '470/cinco',
        '470/exceso',
        '64/hexagonos',
        '778/columnas',
        '64/solapados',
        '64/regresos',
        '64/giros',
        '835/derived',
        '64/bandas',
        '64/contactos',
        '64/pentagonos',
        '64/nueve',
        '64/diez',
        '107/control-catorce',
        '107/lado',
        '107/separados',
        '107/testigos',
        '107/treinta-dos-triangulo',
        '149/budgets',
        '149/cliques',
        '149/complete',
        '128/certifica',
        '128/control_doble',
        '128/intervalos',
        '128/noventa_y_cuatro',
        '128/residuo',
        '19/triples',
        '19/fifteen',
        '19/palette',
        '835/cover',
        '835/links',
        '835/orientation',
        '835/pfaffian',
        '835/positive',
        '761/bosques',
        '761/controles',
        '761/esfera',
        '761/ternas',
        '761/umbrales',
        '19/review_extension',
        '295/ternario',
        '295/cortes',
        '475/check',
        '153/check_mesh','195/anidados','195/nueve','600/check_orbits','600/check_diagonals','644/exchange','644/reserve',
        "153/check_shifts","600/check_groups","600/check_lists",
        "153/independent/check_30584","153/independent/alternate",
        "153/check_boxes","153/check_sampling","153/check_missing","153/check_lines","153/check_branches",
        "order195","three_parts195","finite_end195","apex_check195","split_exact195",
        "boundary195","195/check_chains",
        "734/dos_opciones","734/etiquetas","734/mixta","734/triangulos","734/dos_plantillas",
        "864/fibras","864/acarreos","864/singer","864/involuciones","864/momentos","864/doble","864/tercera","864/curvas",
        "153/check_wick",
        "153/extremos/check",
        "195/paired",
        "195/second",
        "734/esquinas",
        "864/rectas",
        "864/reflejos",
        "864/check_tramos",
        "864/energia",
        "153/check_digits",
        "153/check_product",
        "195/transfer",
        "195/mass",
        "864/alturas", "734/binomios", "195/depth", "864/covarianza",
        '600/check_saturation',
        '600/check_template',
        '600/check_extraction',
        '644/amplify',
        '644/fano',
        '644/five',
        '711/colas',
        '711/cocientes',
        '711/extremos',
        '778/potential',
        '600/check_regular',
        '600/check_resistance',
        '711/cortes',
        '711/cuadraticos',
        '711/levantamientos',
        '600/check_double',
        '600/check_degrees',
        '600/check_ratio',
        '644/gamble',
        '644/ordered',
        '711/invertidas',
        '778/degree',
        '600/check_positions',
        '644/affine',
        '711/prueba_ternaria',
        '711/saltos',
        '600/check_growth',
        '600/check_overload',
        '644/helly',
        '711/particion',
        '644/critical',
        '711/multiplicidad',
        '600/check_witness',
        '711/rectangulos',
        '810/order14',
        '810/energy',
        '711/desfase',
        '711/curvas',
        '711/centros',
        '810/check_orbits',
        '810/annuli',
        '711/hiperbola',
        '711/cuadrados_primos',
        '711/arbol_digitos',
        '810/order16',
        '810/lift',
        '810/recheck28',
        '711/unidades',
        '778/token',
        '810/wide',
        '810/squares',
        '810/binary_rows',
        '1159/andre',
        '711/bolas',
        '778/cuarta',
        '778/five',
        '810/laminar',
        '1159/klein'
    ]
    for relative in scripts:
        path = ROOT/"experiments"/(relative+".py")
        print("Running", relative, flush=True)
        out = subprocess.check_output([sys.executable,"-E","-s","-B",str(path)],cwd=ROOT,
                                      encoding="utf8")
        recorded = path.with_suffix(".txt").read_text(encoding="utf8")
        if out.splitlines()!=recorded.splitlines():
            raise SystemExit(f"Output does not match {path.with_suffix('.txt')}. Check precision and Python version.")
        print("  matched",len(out.splitlines()),"lines")
    print("All standard-library checks passed.",flush=True)
    if "--p8" in sys.argv:
        for name in ("band77", "recheck_band77", "permutations77", "affine_bounds", "groups"):
            print("Checking 644 with", name, flush=True)
            subprocess.run([sys.executable, "-B", str(ROOT/"experiments"/"644"/(name+".py"))],
                           cwd=ROOT, check=True)
    else:
        print("Run python3 check.py --p8 with z3-solver to verify the 77/100 bound.")
    if "--k9" in sys.argv:
        compiler=shutil.which("c++") or shutil.which("clang++") or shutil.which("g++")
        if compiler is None:raise SystemExit("Install a C++17 compiler for --k9")
        d=ROOT/"experiments/778"
        cert=d/"certificate9.txt"
        expected="8d17b53281937fd8bdbc6e015b5f609b7d11d51cc619a8838cc1dfb4418b1f6a"
        if hashlib.sha256(cert.read_bytes()).hexdigest()!=expected:
            raise SystemExit("Unexpected K9 certificate hash")
        with tempfile.TemporaryDirectory() as tmp:
            path=Path(tmp)/"check9"
            subprocess.run([compiler,"-std=c++17","-O3",str(d/"check9.cpp"),"-o",str(path)],check=True)
            subprocess.run([str(path),str(cert)],check=True)
            star=Path(tmp)/"laststar"
            subprocess.run([compiler,"-std=c++17","-O3",str(d/"laststar.cpp"),"-o",str(star)],check=True)
            trace=subprocess.check_output([str(star)], encoding="utf8")
            if trace.splitlines()!=(d/"laststar.txt").read_text(encoding="utf8").splitlines():
                raise SystemExit("Mismatch in the last-star enumeration")
            print("Last-star enumeration matched",flush=True)
    else:
        print("The K9 proof has a separate C++ verifier. Run python3 check.py --k9 to include it.")

    if "--810" in sys.argv or "--810-all" in sys.argv:
        compiler=shutil.which("c++") or shutil.which("clang++") or shutil.which("g++")
        if compiler is None:raise SystemExit("Install a C++17 compiler for --810")
        d=ROOT/"experiments/810"
        jobs=[("orders","orders",[]),("odd","odd",[])]
        if "--810-all" in sys.argv:
            jobs.append(("orders","orders-all",["-DALL_ROWS"]))
        with tempfile.TemporaryDirectory() as tmp:
            for name,expected,opts in jobs:
                path=Path(tmp)/expected
                print("Checking 810 with", expected, flush=True)
                subprocess.run([compiler,"-std=c++17","-O3",*opts,str(d/(name+".cpp")),"-o",str(path)],check=True)
                trace=subprocess.check_output([str(path)], encoding="utf8")
                if trace.splitlines()!=(d/(expected+".txt")).read_text(encoding="utf8").splitlines():
                    raise SystemExit("Mismatch in "+expected)
                print("  matched",len(trace.splitlines()),"lines",flush=True)
            for name,opts,sizes in [
                ("signed",[],[20,24]), ("blocks",[],[28]),
                ("blocks",["-DPREFIX_CHECK"],[32]),
                ("blocks",["-DPREFIX_CHECK","-DPROJECT_THREES"],[36]),
                ("models",[],[None])
            ]:
                path=Path(tmp)/name
                subprocess.run([compiler,"-std=c++17","-O3",*opts,str(d/(name+".cpp")),"-o",str(path)],check=True)
                for size in sizes:
                    expected=name+("" if size is None else str(size))
                    print("Checking 810 with",expected,flush=True)
                    args=[] if size is None else [str(size)]
                    trace=subprocess.check_output([str(path),*args],cwd=ROOT,encoding="utf8")
                    if trace.splitlines()!=(d/(expected+".txt")).read_text(encoding="utf8").splitlines():
                        raise SystemExit("Mismatch in "+expected)
                    print("  matched",len(trace.splitlines()),"lines",flush=True)
    else:
        print("For the perfect B-colouring computations use --810 or --810-all.")

    if "--1159" in sys.argv:
        compiler=shutil.which("c++") or shutil.which("clang++") or shutil.which("g++")
        if compiler is None:raise SystemExit("Install a C++17 compiler for --1159")
        d=ROOT/"experiments/1159"
        with tempfile.TemporaryDirectory() as tmp:
            for name in ["once", "all21", "recheck11"]:
                path=Path(tmp)/name
                print("Checking 1159 with", name, flush=True)
                subprocess.run([compiler,"-std=c++17","-O3",str(d/(name+".cpp")),"-o",str(path)],check=True)
                trace=subprocess.check_output([str(path)],cwd=ROOT,encoding="utf8")
                if name!="recheck11":
                    assert trace.splitlines()==(d/(name+".txt")).read_text(encoding="utf8").splitlines()
                else:
                    parts=[line.split()[:3] for line in trace.splitlines()[:-1]]
                    assert parts==[x.split() for x in ("5552 188 5910","5543 188 23284","5444 136 49538","6651 188 16")]
                    assert trace.strip().endswith("no solution")
                print("  matched",len(trace.splitlines()),"lines",flush=True)
    if "--margins" in sys.argv:
        compiler=shutil.which("c++") or shutil.which("clang++") or shutil.which("g++")
        if compiler is None:raise SystemExit("Install a C++17 compiler for --margins")
        d=ROOT/"experiments/778"
        with tempfile.TemporaryDirectory() as tmp:
            path=Path(tmp)/"margenes"
            subprocess.run([compiler,"-std=c++17","-O3",str(d/"margenes.cpp"),"-o",str(path)],check=True)
            for m in range(2,9):
                result=subprocess.check_output([str(path),str(m)],cwd=ROOT,encoding="utf8")
                records=[line.split()[:3] for line in result.splitlines()]
                assert records==[[str(m),"P",str(int(m in (2,3,4,6)))],[str(m),"T",str(int(m in (2,3,4)))]]
                print("  checked both margins for",m,flush=True)

if __name__ == "__main__":
    main()
