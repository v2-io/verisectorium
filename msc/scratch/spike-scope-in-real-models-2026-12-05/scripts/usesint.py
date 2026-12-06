"""Does a model text use integers? (#, Int, int, sum, or the integer functions.) Comments are ignored.
The first Java version of this test also matched next/prev/max/min, which are util/ordering names;
tables use this stricter test."""
import re
_PAT = re.compile(r'#|\b(Int|int|sum|plus|minus|mul|div|rem|seq|String)\b')
def uses_int(text):
    t = re.sub(r'/\*.*?\*/', ' ', text, flags=re.S)
    t = re.sub(r'//[^\n]*|--[^\n]*', ' ', t)
    return bool(_PAT.search(t))
