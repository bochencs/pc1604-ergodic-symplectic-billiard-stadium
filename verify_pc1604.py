#!/usr/bin/env python3
"""Exact stadium chord and tangent checks. Run with python3 -I -B."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import isqrt


def check(p, msg):
    if not p:
        raise AssertionError(msg)


class Root:
    """a + b sqrt(r) with r a positive nonsquare rational."""
    def __init__(self, a, b, r):
        self.a, self.b, self.r = a, b, r

    def coeff(self, x):
        if isinstance(x, Root):
            check(self.r == x.r, "mixed fields")
            return x.a, x.b
        return Q(x), Q(0)

    def __add__(self, x):
        c,d = self.coeff(x)
        return Root(self.a+c, self.b+d, self.r)

    __radd__ = __add__

    def __neg__(self):
        return Root(-self.a, -self.b, self.r)

    def __sub__(self, x):
        return self + (-x)

    def __rsub__(self, x):
        return -self + x

    def __mul__(self, x):
        c,d = self.coeff(x)
        return Root(self.a*c + self.b*d*self.r, self.b*c+self.a*d, self.r)

    __rmul__ = __mul__

    def __rtruediv__(self, x):
        norm = self.a*self.a-self.b*self.b*self.r
        return Root(self.a/norm, -self.b/norm, self.r)*x

    def __truediv__(self, x):
        return self*(Q(1)/x)

    def __eq__(self, x):
        return (self.a,self.b) == self.coeff(x)

    def sign(self):
        a,b,r = self.a,self.b,self.r
        if not b:
            return (a > 0)-(a < 0)
        if b < 0:
            return -(-self).sign()
        return 1 if a >= 0 or b*b*r > a*a else -1

    def __lt__(self, x):
        return (self-x).sign() < 0

    def __gt__(self, x):
        return (self-x).sign() > 0


def root(r):
    t = Q(isqrt(r.numerator),isqrt(r.denominator))
    return t if t*t == r else Root(Q(0),Q(1),r)


# A vertex stores x, y, outward normal, and a side label.
def tangent(p):
    return -p[3], p[2]


def sine(p,q):
    return p[2]*q[3]-p[3]*q[2]


def arc(p):
    return p[4] in ("L","R")


def exit_ray(p,q):
    dx,dy = tangent(q)
    x,y = p[:2]
    for h in (-1,1):
        if dy*h > 0:
            ell = (h-y)/dy
            X = x+ell*dx
            if -1 <= X <= 1 and ell > 0:
                return ell,(X,Q(h),Q(0),Q(h),"J" if abs(X)==1 else "F")
    for h in (-1,1):
        dot = dx*(x-h)+dy*y
        disc = dot*dot+1-(x-h)*(x-h)-y*y
        if disc <= 0:
            continue
        ell = -dot+root(disc)
        X,Y = x+ell*dx,y+ell*dy
        if ell > 0 and (X-h)*h > 0:
            return ell,(X,Y,X-h,Y,"R" if h==1 else "L")
    raise AssertionError("missing exit")


def coords(p,q,x,y):
    b = sine(p,q)
    if not arc(q):
        return x,b*y
    if not arc(p):
        return y,-b*x
    return y,b*(y-x)


def investigate(p,q,counts,transitions,failures):
    b = sine(p,q)
    if not b > 0:
        return
    ell,r = exit_ray(p,q)
    e = sine(q,r)
    check(ell > 0 and e > 0, "transversality")
    check(r[2]*r[2]+r[3]*r[3] == 1, "unit exit normal")
    dx,dy = tangent(q)
    check(r[0]-p[0] == ell*dx and r[1]-p[1] == ell*dy, "oriented chord")
    check(ell-b-e == ((r[0]-r[2])-(p[0]-p[2]))*dx, "projection")
    check(not ell-b-e < 0, "center displacement")
    if p[4] == "J" or r[4] == "J":
        check(arc(q) and ell > b and ell > e, "strict cut signs")
        counts["join chords"] += 1
        return
    kind = "".join("A" if arc(s) else "F" for s in (p,q,r))
    counts[kind] += 1
    if isinstance(ell,Root):
        counts["irrational"] += 1
    if kind == "AAA":
        transitions.add(p[4]+q[4]+r[4])
    if arc(q):
        k = ell-int(arc(p))*b-int(arc(r))*e
        d = Q(1)/e if arc(r) else Q(0)
        check(not k < 0, "negative kick")
        check((k == 0) == (kind == "AAA" and p[4]==r[4]), "zero kick")
    else:
        check(b == e and p[1] == r[1] and p[0] == -r[0], "flat reflection")
    # Differentiate the ray using its normal at the exit.
    cols = []
    for x,y in ((Q(1),Q(0)),(Q(0),Q(1))):
        vx = x*tangent(p)[0] - ell*int(arc(q))*y*q[2]
        vy = x*tangent(p)[1] - ell*int(arc(q))*y*q[3]
        dl = -(vx*r[2]+vy*r[3])/(dx*r[2]+dy*r[3])
        z = (vx+dl*dx)*tangent(r)[0]+(vy+dl*dy)*tangent(r)[1]
        check(b*x + e*z == int(arc(q))*ell*y, "Jacobi equation")
        u,v = coords(p,q,x,y)
        U,V = coords(q,r,y,z)
        if arc(q):
            check(V == v+k*u and U == u+d*V, "shear product")
            if V != v+(k+1)*u:
                failures.add("wrong kick")
            if U != u-d*V:
                failures.add("reversed drift")
        else:
            check((U,V) == (-u,-v), "flat sign")
            if (U,V) != (u,v):
                failures.add("wrong flat sign")
        cols.append((U,V))
    check(cols[0][0]*cols[1][1]-cols[1][0]*cols[0][1] == b, "area")


def boundary():
    params = sorted({Q(i,j) for j in range(1,6) for i in range(1-j,j)}
                    | {s*(1-Q(1,10**10)) for s in (-1,1)})
    for h in (-1,1):
        for t in params:
            nx,ny = h*(1-t*t)/(1+t*t),2*t/(1+t*t)
            yield h+nx,ny,nx,ny,"R" if h == 1 else "L"
        for x in [Q(-1),Q(-2,3),Q(0),Q(1,2),Q(1)]:
            yield x,Q(h),Q(0),Q(h),"J" if abs(x)==1 else "F"


def words():
    # Include zero kicks, long drifts, zero drifts, and both axes.
    alphabet = [(Q(0),Q(1)), (Q(1,7),Q(0)), (Q(2),Q(10**6))]
    n = 0
    for seq in product(alphabet, repeat=6):
        for a,b in [(1,0), (0,1), (2,3)]:
            kick = Q(1,11)
            u,v = Q(a), b+kick*a
            for k,d in seq:
                old = u*v
                v += k*u
                u += d*v
                check(u*v >= old, "monotonicity")
            check(u*v >= sum(d for _,d in seq)*kick**2*(a*a+b*b), "growth")
            for k,d in reversed(seq):
                u -= d*v
                v -= k*u
            check((u,v-kick*u) == (a,b), "reverse product")
            n += 1
    return n


def main():
    pts = list(boundary())
    counts, transitions, failures = Counter(), set(), set()
    for p,q in product(pts,repeat=2):
        if q[4] != "J":
            investigate(p,q,counts,transitions,failures)
    check(all(counts[s] for s in ("AAA","AAF","AFA","FAA","FAF",
                                  "join chords","irrational")), "branch coverage")
    check({"RRL","RLL","LLR","LRR"} <= transitions, "triangle connectivity")
    check(len(failures) == 3, "mutations were missed")
    print("Exact chord checks", dict(sorted(counts.items())))
    print("Observed cap transitions", sorted(transitions))
    print("Exact itinerary tests", words())
    print("Rejected controls", sorted(failures))
    print("PASS (finite tests only)")


if __name__ == "__main__":
    main()
