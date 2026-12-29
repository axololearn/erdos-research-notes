"""Run each finite check with assertions enabled from a clean checkout."""
from pathlib import Path
import subprocess
import sys
ROOT = Path(__file__).resolve().parent

def main():
    if not __debug__ or sys.version_info < (3,10):
        raise SystemExit("Use Python >=3.10 without -O")
    scripts = [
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
        "864/alturas", "734/binomios", "195/depth", "864/covarianza"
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
    print("All finite checks passed.")

if __name__ == "__main__":
    main()
