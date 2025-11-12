import numpy as np
from fxpmath import Fxp

x = Fxp(144.5, False, 19, 8)
x_trans = Fxp(x, signed=False, n_word=11, n_frac=0, rounding='floor')
x_trans.info()
x_trans.resize(signed=False, n_word=15, n_frac=4)
x_trans.info()

vect = np.arange(11, dtype=float)/10
vect_fix = Fxp(vect, signed=False, n_word=11, n_frac=1, rounding='floor')
print(vect)
vect_fix.info()
# vect_fix = vect_fix.resize(signed=False, n_word=15, n_frac=5)
vect_fix = Fxp(vect_fix, signed=False, n_word=15, n_frac=5, rounding='floor')
vect_fix.info()