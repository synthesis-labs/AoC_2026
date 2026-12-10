import sys
from collections import defaultdict, deque
from math import isqrt

def solve(text, anchors, target):
    g = defaultdict(set)
    for line in text.split():
        a, rest = line.split("-")
        for b in rest.split(","):
            g[int(a)].add(int(b)); g[int(b)].add(int(a))

    def bfs(s):
        d = {s: 0}; q = deque([s])
        while q:
            u = q.popleft()
            for v in g[u]:
                if v not in d:
                    d[v] = d[u] + 1; q.append(v)
        return d

    n = isqrt(len(g)); assert n * n == len(g)
    corners = [v for v in g if len(g[v]) == 2]
    A = corners[0]; dA = bfs(A)
    B = next(c for c in corners if dA[c] == n - 1)   # an adjacent corner
    dB = bfs(B)

    # A=(0,0), B=(0,n-1):  dA=r+c, dB=r+(n-1-c)
    pos = {v: ((dA[v] + dB[v] - (n - 1)) // 2, (dA[v] - dB[v] + n - 1) // 2) for v in g}
    middle = next(v for v, p in pos.items() if p == (n // 2, n // 2))

    # try the 8 rotations/flips, translation fixed by the first anchor
    ids = list(anchors)
    for M in [(a, b, c, d) for a, b, c, d in
              [(1,0,0,1),(1,0,0,-1),(-1,0,0,1),(-1,0,0,-1),
               (0,1,1,0),(0,1,-1,0),(0,-1,1,0),(0,-1,-1,0)]]:
        f = lambda p: (M[0]*p[0] + M[1]*p[1], M[2]*p[0] + M[3]*p[1])
        x0, y0 = f(pos[ids[0]])
        tx, ty = anchors[ids[0]][0] - x0, anchors[ids[0]][1] - y0
        place = lambda v: (f(pos[v])[0] + tx, f(pos[v])[1] + ty)
        if all(place(i) == anchors[i] for i in ids):
            return middle, place(target)

if __name__ == "__main__":
    m, p = solve(open(sys.argv[1]).read(), {1: (47, 30), 2: (29, 59), 3: (56, 35)}, 2026)
    print(m); print(f"{p[0]},{p[1]}")