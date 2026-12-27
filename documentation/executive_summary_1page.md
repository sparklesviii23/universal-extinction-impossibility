# One-Page Executive Summary

**Title:** On the Existence and Impossibility of Universal Extinction Guarantees in Stochastic Adaptive Systems  
**Date:** December 27, 2026

## Central Finding
**Universal extinction guarantees ($\PP_{\mathrm{real}}(\mathsf{Ext}) = 1$) cannot be mathematically established from finite observations and incomplete structural knowledge of a stochastic adaptive system.** Finite data can *falsify* universal extinction (upon observing an escape) and can produce *one-sided upper confidence bounds* on finite-horizon escape probability, but cannot distinguish exact zero probability from arbitrarily rare or delayed escape mechanisms.

## Six Core Mathematical Results
1. **Exact Finite-Sample Testing Ceiling (Theorem 1):** $d_{\mathrm{TV}}(\mathrm{Bern}(0)^{\otimes n}, \mathrm{Bern}(p)^{\otimes n}) = 1 - (1 - p)^n$. Any uniformly level-$\alpha$ test of $H_0: p > 0$ vs $H_1: p = 0$ has power $\le \alpha$; zero observed escapes in $n$ trials only certifies $p \le 1 - \alpha^{1/n} > 0$.
2. **Finite-Horizon Indistinguishability with Maximally Divergent Asymptotics (Theorem 2):** Both (A) $(T+2)$-state delayed-branching Markov chains with **exact zero TV distance** ($d_{\mathrm{TV}} = 0$, $\Phi = 1$ vs $\Phi = 0$) and (B) **fixed 3-state homogeneous Markov chains** achieving $d_{\mathrm{TV}} \le \delta$ and $|\Phi(P^{(0)}) - \Phi(P^{(1)})| \ge 1 - \eta$ for arbitrary $\delta, \eta > 0$.
3. **Cylinder-TV Closure Impossibility — Fixed & Sequential (Theorem 3):** Whenever $\PP^* \in \mathcal{P}_1$ lies in the cylinder-TV closure of $\mathcal{P}_0$, neither fixed-horizon nor adaptive stopping-time tests can exceed trivial power $\alpha$, and $\Phi(\PP)$ is discontinuous at $\PP^*$.
4. **Model-Misspecification Collapse & Stability Envelope (Theorem 4):** Under per-step $\varepsilon$-TV kernel contamination, real-world extinction obeys $\max(0, \frac{\mu-\varepsilon}{\mu}) \le \PP_{\mathrm{real}}(\mathsf{Ext}) \le \frac{\mu}{\mu+\varepsilon}$. Even 99.9% per-step model accuracy ($\varepsilon = 10^{-3}$) collapses extinction to $<10\%$ whenever $\mu \le 10^{-4}$.
5. **Sharp Positive Characterization (Theorem 5):** Finite-sample certification becomes possible **if and only if** one imposes *both* (S1) a closed-support finite-horizon witness and (S2) a known minimum escape rate $\varepsilon_{\min} > 0$ (yielding $n \ge \lceil \ln(1/\alpha)/(-\ln(1-\varepsilon_{\min})) \rceil$). Counterexamples prove both axioms are non-redundant.
6. **Probability-Zero Escape $\neq$ Structural Impossibility (Theorem 6):** On the 1D symmetric simple random walk, $\PP(\mathsf{Ext}) = 1$ coexists with an **uncountable** escape set ($|\mathsf{Esc}| = 2^{\aleph_0}$) and $\EE[\tau_E] = \infty$.

## Verification Status
- **Python & `pytest`:** All numerical, exact-rational (`fractions.Fraction`), and Monte Carlo verifications executed on purely abstract systems (`5/5` tests passing).
- **Lean 4 (v4.36.0):** 8 core theorems formally compiled with **zero errors, zero warnings, zero `sorryAx`**, and standard core axioms only (`formal_verification/UniversalExtinctionImpossibility.lean`).
- **LaTeX PDF:** Compiled cleanly via `tectonic` (`manuscript/manuscript.pdf`).
