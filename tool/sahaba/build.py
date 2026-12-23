# out/*.json -> assets/sahaba/sahaba.json (run check.py first)
import os, subprocess, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.exit(subprocess.run([sys.executable, '../prophets/build.py'], cwd=HERE, env=os.environ | {'BOOK_DIR': HERE}).returncode)
