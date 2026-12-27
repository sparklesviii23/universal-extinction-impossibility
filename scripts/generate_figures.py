#!/usr/bin/env python3
"""
generate_figures.py
Generates 4 publication-quality domain-independent mathematical figures (PNG + PDF)
for the LaTeX manuscript from verified computational outputs.
"""
import json
import math
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

BASE = Path("universal-extinction-impossibility")
RESULTS = BASE / "results"
FIG = BASE / "figures"
FIG.mkdir(exist_ok=True)

plt.rcParams.update({
    "font.family": "DejaVu Sans",
    "font.size": 9.5,
    "axes.titlesize": 10.5,
    "axes.titleweight": "bold",
    "axes.labelsize": 9.5,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "figure.dpi": 300,
    "savefig.dpi": 300,
    "savefig.bbox": "tight",
})

NAVY = "#1B365D"
TEAL = "#008080"
CORAL = "#D95F02"
CRIMSON = "#B22222"
SLATE = "#4A5568"

res = json.loads((RESULTS / "verification_results.json").read_text())


def make_fig1_tv_and_ci():
    fig, axes = plt.subplots(1, 2, figsize=(11.5, 4.4))

    # Panel A: Exact TV distance d_TV(Bern(0)^n, Bern(p)^n) = 1 - (1-p)^n
    ax = axes[0]
    p_grid = np.logspace(-4, -0.5, 300)
    for n, col in [(10, SLATE), (50, TEAL), (200, NAVY), (1000, CORAL)]:
        tv = 1.0 - (1.0 - p_grid) ** n
        ax.plot(p_grid, tv, lw=2.0, color=col, label=f"$n = {n}$")
    ax.axhline(0.05, color=CRIMSON, ls="--", lw=1.1, label=r"$\delta = 0.05$ indistinguishability")
    ax.set_xscale("log")
    ax.set_xlabel(r"True Escape Probability $p$ (log scale)")
    ax.set_ylabel(r"$d_{\mathrm{TV}}(\mathrm{Bern}(0)^{\otimes n}, \mathrm{Bern}(p)^{\otimes n})$")
    ax.set_title("A. Exact Finite-Sample Total Variation Ceiling (Thm. 1)")
    ax.legend(fontsize=8, loc="upper left")
    ax.grid(alpha=0.25, which="both")

    # Panel B: Clopper-Pearson vs Naive Wald 95% Coverage at n = 50
    ax = axes[1]
    ci = res["theorem1_bernoulli_and_ci"]["ci_coverage_n50"]
    ps = [r["p_true"] for r in ci]
    cp = [r["clopper_pearson_95_coverage"] for r in ci]
    wd = [r["naive_wald_95_coverage"] for r in ci]
    z0 = [r["pct_zero_observations"] for r in ci]

    x = np.arange(len(ps))
    w = 0.28
    ax.bar(x - w, cp, width=w, color=TEAL, label="Clopper–Pearson 95% CI")
    ax.bar(x, wd, width=w, color=CRIMSON, label="Naive Wald 95% CI (fails at $k=0$)")
    ax.bar(x + w, z0, width=w, color=SLATE, alpha=0.55, label="Empirical absence ($k=0$) rate")
    ax.axhline(95.0, color=NAVY, ls="--", lw=1.1, label="Nominal 95% coverage")
    ax.set_xticks(x)
    ax.set_xticklabels([f"{p:.3f}" for p in ps])
    ax.set_xlabel(r"True Event Probability $p$ ($n = 50$ trials)")
    ax.set_ylabel("Percentage (%)")
    ax.set_ylim(0, 112)
    ax.set_title("B. Empirical Absence vs. Confidence Interval Coverage")
    ax.legend(fontsize=7.6, loc="lower right")

    plt.tight_layout()
    fig.savefig(FIG / "fig1_tv_and_ci_coverage.png")
    fig.savefig(FIG / "fig1_tv_and_ci_coverage.pdf")
    plt.close(fig)


def make_fig2_3state_markov():
    fig, axes = plt.subplots(1, 2, figsize=(11.5, 4.4))

    # Panel A: 3-state chain asymptotic extinction P1(Ext) = mu/(mu+eps) vs finite-horizon TV
    ax = axes[0]
    nT = 1000
    eps_grid = np.logspace(-7, -2.5, 300)
    tv_bound = 1.0 - (1.0 - eps_grid) ** nT
    for ratio, col in [(0.01, CRIMSON), (0.05, CORAL), (0.20, TEAL), (1.0, NAVY)]:
        mu_grid = ratio * eps_grid
        p_ext = mu_grid / (mu_grid + eps_grid)
        ax.plot(tv_bound, p_ext, lw=2.0, color=col, label=rf"$\mu / \varepsilon = {ratio}$ ($P^{{(1)}}(\mathrm{{Ext}})={ratio/(1+ratio):.3f}$)")
    ax.set_xscale("log")
    ax.set_xlim(1e-4, 1.0)
    ax.set_ylim(-0.02, 1.05)
    ax.axhline(1.0, color="black", ls=":", lw=1.2, label=r"$P^{(0)}(\mathrm{Ext}) = 1$ (almost-sure)")
    ax.set_xlabel(r"Finite-Horizon Indistinguishability Bound $d_{\mathrm{TV}} \leq 1-(1-\varepsilon)^{nT}$ ($nT=1000$)")
    ax.set_ylabel(r"Asymptotic Extinction Probability $\Phi(P^{(1)})$")
    ax.set_title("A. Fixed 3-State Markov Chain Divergence (Thm. 2B)")
    ax.legend(fontsize=7.6, loc="center left")
    ax.grid(alpha=0.25, which="both")

    # Panel B: Positive separation sample size n_req vs eps_min (Thm. 5)
    ax = axes[1]
    eps_min_grid = np.logspace(-4, -0.5, 250)
    for alpha, col in [(0.05, NAVY), (0.01, TEAL), (0.001, CRIMSON)]:
        n_req = np.ceil(np.log(1.0 / alpha) / (-np.log(1.0 - eps_min_grid)))
        ax.plot(eps_min_grid, n_req, lw=2.0, color=col, label=rf"$\alpha = {alpha}$")
    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlabel(r"Assumed Minimum Escape Probability $\varepsilon_{\min}$")
    ax.set_ylabel(r"Required Independent Replicates $n_{\min}$")
    ax.set_title("B. Sample Complexity Under Positive Separation (Thm. 5)")
    ax.legend(fontsize=8.2, loc="upper right")
    ax.grid(alpha=0.25, which="both")

    plt.tight_layout()
    fig.savefig(FIG / "fig2_3state_markov_and_separation.png")
    fig.savefig(FIG / "fig2_3state_markov_and_separation.pdf")
    plt.close(fig)


def make_fig3_misspecification_collapse():
    fig, ax = plt.subplots(figsize=(7.6, 4.6))
    ratios = np.logspace(-3, 3, 400)
    # Worst-case collapse upper bound mu/(mu+eps) = r/(r+1)
    upper = ratios / (ratios + 1.0)
    # Positive stability lower bound max(0, (r-1)/r)
    lower = np.maximum(0.0, (ratios - 1.0) / ratios)

    ax.plot(ratios, upper, color=CRIMSON, lw=2.3, label=r"Worst-case collapse upper bound: $\mu / (\mu + \varepsilon)$")
    ax.plot(ratios, lower, color=TEAL, lw=2.3, ls="--", label=r"Positive stability lower bound: $\max(0,\, (\mu - \varepsilon)/\mu)$")
    ax.fill_between(ratios, lower, upper, color=SLATE, alpha=0.14, label="Admissible real-world extinction envelope")

    # Overlay exact numerical grid points from verification_results.json
    grid = res["theorem4_misspecification_collapse"]
    ax.scatter([g["ratio_mu_over_eps"] for g in grid],
               [g["worst_case_p_ext"] for g in grid],
               color=NAVY, s=26, zorder=4, label="Exact kernel contamination checks (n = 16)")

    ax.axvline(1.0, color="black", ls=":", lw=1.1)
    ax.text(1.15, 0.12, r"Critical regime $\mu = \varepsilon$", fontsize=8.5)
    ax.set_xscale("log")
    ax.set_xlabel(r"Extinction-to-Misspecification Ratio $\mu / \varepsilon$ (log scale)")
    ax.set_ylabel(r"Real-World Extinction Probability $P_{\mathrm{real}}(\mathrm{Ext})$")
    ax.set_title(r"Model-Misspecification Collapse vs. Stability Envelope (Theorem 4)")
    ax.legend(fontsize=8.2, loc="upper left")
    ax.grid(alpha=0.25, which="both")

    fig.savefig(FIG / "fig3_misspecification_collapse.png")
    fig.savefig(FIG / "fig3_misspecification_collapse.pdf")
    plt.close(fig)


def make_fig4_random_walk():
    fig, ax = plt.subplots(figsize=(7.6, 4.5))
    rw = res["theorem6_random_walk_survival"]
    T_vals = np.array([r["steps_2T"] for r in rw])
    exact = np.array([r["surv_exact"] for r in rw])
    stir = np.array([r["surv_stirling"] for r in rw])
    mc = np.array([r["surv_mc_20000"] for r in rw])

    ax.plot(T_vals, exact, "-o", color=NAVY, lw=2.0, markersize=5, label=r"Exact survival $\binom{2T}{T} 4^{-T}$")
    ax.plot(T_vals, stir, "--", color=CORAL, lw=1.8, label=r"Stirling asymptotic $(\pi T)^{-1/2}$")
    ax.scatter(T_vals, mc, color=TEAL, marker="D", s=40, zorder=4, label="Monte Carlo (20,000 walks)")

    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlabel(r"Finite Horizon $2T$ (log scale)")
    ax.set_ylabel(r"Survival Probability $P(\tau_E > 2T)$ (log scale)")
    ax.set_title(r"1D Symmetric Random Walk: $P(\mathrm{Ext}) = 1$, yet $|\mathrm{Esc}| = 2^{\aleph_0}$ & $E[\tau_E] = \infty$ (Thm. 6)")
    ax.legend(fontsize=8.3, loc="lower left")
    ax.grid(alpha=0.25, which="both")

    fig.savefig(FIG / "fig4_random_walk_survival.png")
    fig.savefig(FIG / "fig4_random_walk_survival.pdf")
    plt.close(fig)


if __name__ == "__main__":
    make_fig1_tv_and_ci()
    make_fig2_3state_markov()
    make_fig3_misspecification_collapse()
    make_fig4_random_walk()
    print("All 4 mathematical figures (PNG + PDF) generated cleanly.")
