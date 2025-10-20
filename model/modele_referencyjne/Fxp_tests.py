from fxpmath import Fxp

x = Fxp(144.5, False, 19, 8)
x_trans = Fxp(x, signed=False, n_word=11, n_frac=0, rounding='floor')
print(x_trans)