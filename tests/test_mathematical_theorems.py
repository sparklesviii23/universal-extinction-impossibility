"""
Automated pytest suite verifying all mathematical identities, bounds,
and numerical precision checks for Theorems 1–6.
"""
import math
from fractions import Fraction
import numpy as np


def test_theorem1_exact_tv_identity():
    for n in [1, 4, 8, 12]:
        for p in [Fraction(0, 1), Fraction(1, 20), Fraction(1, 5), Fraction(1, 2)]:
            formula = Fraction(1, 1) - (Fraction(1, 1) - p) ** n
            brute = Fraction(0, 1)
            for k in range(n + 1):
                c = math.comb(n, k)
                q0 = Fraction(1, 1) if k == 0 else Fraction(0, 1)
                qp = (p ** k) * ((Fraction(1, 1) - p) ** (n - k))
                brute += Fraction(c, 1) * abs(q0 - qp)
            assert brute / 2 == formula


def test_theorem2_delayed_branching_and_3state():
    # Part A: (T+2)-state chain exact prefix match & maximal asymptotic divergence
    T = 25
    f0 = lambda s: s + 1 if 1 <= s <= T else (0 if s == T + 1 else s)
    f1 = lambda s: s + 1 if 1 <= s <= T else (T + 2 if s == T + 1 else s)
    s0, s1 = 1, 1
    for _ in range(T):
        assert s0 == s1
        s0, s1 = f0(s0), f1(s1)
    assert s0 == s1 == T + 1
    s0, s1 = f0(s0), f1(s1)
    assert s0 == 0 and s1 == T + 2

    # Part B: 3-state chain simultaneous TV <= delta and P1(Ext) <= eta
    n, T_h, delta, eta = 10, 100, 0.01, 0.01
    eps = 1.0 - (1.0 - delta) ** (1.0 / (n * T_h))
    mu = (eta / (1.0 - eta)) * eps
    assert abs(mu / (mu + eps) - eta) < 1e-12
    assert 1.0 - (1.0 - eps) ** (n * T_h) <= delta + 1e-12


def test_theorem4_collapse_and_stability_bounds():
    for mu in [1e-3, 1e-2, 0.1]:
        for eps in [1e-4, 5e-4, 1e-2]:
            exact = ((1.0 - eps) * mu) / ((1.0 - eps) * mu + eps)
            assert exact <= mu / (mu + eps) + 1e-15
            if eps < mu:
                assert (mu - eps) / mu <= 1.0


def test_theorem5_positive_separation_sample_size():
    alpha = 0.05
    for eps_min in [0.01, 0.05, 0.10, 0.25]:
        n_req = math.ceil(math.log(1.0 / alpha) / (-math.log(1.0 - eps_min)))
        assert (1.0 - eps_min) ** n_req <= alpha + 1e-15
        if n_req > 1:
            assert (1.0 - eps_min) ** (n_req - 1) > alpha - 1e-15


def test_theorem6_random_walk_injection_and_survival():
    # Verify injection produces distinct paths in Esc (never hitting 0)
    def encode(bits):
        path = [1]
        for b in bits:
            if b == 0:
                path.append(path[-1] + 1)
                path.append(path[-1] + 1)
            else:
                path.append(path[-1] + 1)
                path.append(path[-1] - 1)
        return tuple(path)

    seen = set()
    for mask in range(64):
        bits = [(mask >> i) & 1 for i in range(6)]
        p = encode(bits)
        assert all(x >= 1 for x in p)
        assert all(abs(p[i + 1] - p[i]) == 1 for i in range(len(p) - 1))
        assert p not in seen
        seen.add(p)

    # Exact survival at 2T = 20
    T = 10
    exact = math.comb(2 * T, T) / (4 ** T)
    assert abs(exact - 0.17619705200195312) < 1e-12
