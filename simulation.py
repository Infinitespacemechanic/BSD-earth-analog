from math import pi
lean = pi/3 - 1
assert lean > 0
def rank_returns(houses):
    free=[h for h in houses if h["marked"] and not h.get("bonded",False)]
    return len(free), len(free)  # same filter: HOLE derivation
print("lean", lean)
print("houses124", rank_returns([{"marked":True},{"marked":False,"bonded":True},{"marked":False,"bonded":True}]))
print("freeThree", rank_returns([{"marked":True}]*3))
print("host rank 1, inside count 3")
