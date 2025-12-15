import sys

import hy
import example

if __name__ == "__main__":
  print(f"Hy version: {hy.__version__}")
  ret = example.main()
  print(f"App return code: {ret}")
  sys.exit(ret)
