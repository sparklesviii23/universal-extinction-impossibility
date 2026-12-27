# On the Existence and Impossibility of Universal Extinction Guarantees in Stochastic Adaptive Systems

**Author:** Pomirleanu Vlad-Andrei  
**Status:** **Proved / Substantially Solved** *(Six theorems on impossibility & identifiability proved · 8 Lean 4 theorems compiled with 0 `sorry` and 0 custom axioms · Exact-rational & Monte Carlo verification passing 5/5 tests · Full Mathlib infinite-product measure formalization & POMDP minimax bounds still open)*  
**Paper:** [manuscript/manuscript.pdf](manuscript/manuscript.pdf) ([LaTeX source](manuscript/manuscript.tex))  
**Formal Proofs:** [formal_verification/UniversalExtinctionImpossibility.lean](formal_verification/UniversalExtinctionImpossibility.lean) ([compilation & axiom log](formal_verification/lean_compilation_log.txt) — 8 Lean 4 theorems, 0 `sorry`, 0 custom axioms)  
**Verified Literature:** [literature/literature_review.md](literature/literature_review.md) · [literature/verified_bibliography.bib](literature/verified_bibliography.bib)

> **Verdict at a glance — What is proved, disproved, solved, and still open:**
> - **Proved:** Six mathematical theorems—with eight core theorems machine-checked in Lean 4 (`v4.36.0`, zero `sorryAx`)—establish: (1) the exact finite-sample total variation ceiling $d_{\mathrm{TV}}(\mathrm{Bern}(0)^{\otimes n}, \mathrm{Bern}(p)^{\otimes n}) = 1 - (1 - p)^n$ prohibiting nontrivial zero-probability certification; (2) finite-horizon indistinguishability with maximally divergent asymptotics via both exact zero-TV $(T+2)$-state delayed-branching Markov chains (`theorem2A_exact_prefix_match`, `theorem2A_chainExt_extinct`, `theorem2A_chainEsc_never_extinct`) and fixed $3$-state homogeneous Markov chains achieving $d_{\mathrm{TV}} \le \delta$ with $|\Phi(P^{(0)}) - \Phi(P^{(1)})| \ge 1 - \eta$ for arbitrary $\delta, \eta > 0$; (3) fixed-horizon and sequential stopping-time impossibility whenever $\mathbb{P}^*$ lies in the cylinder-TV closure of non-extinctive laws (`theorem3_closure_impossibility`), together with everywhere discontinuity of $\Phi(\mathbb{P}) = \mathbb{P}(\mathsf{Ext})$; (4) the sharp two-sided model-misspecification collapse and stability envelope $\max(0, (\mu-\varepsilon)/\mu) \le \mathbb{P}_{\mathrm{real}}(\mathsf{Ext}) \le \mu/(\mu+\varepsilon)$ under per-step $\varepsilon$-TV kernel contamination (`theorem4_collapse_bound`); (5) a necessary-and-sufficient separation dichotomy proving valid finite-sample certification requires *both* a closed-support finite-horizon witness **(S1)** and a uniform minimum escape rate $\varepsilon_{\min} > 0$ **(S2)** (`theorem5_positive_separation_level`); and (6) an explicit injection $\iota : \{0,1\}^{\mathbb{N}} \hookrightarrow \mathsf{Esc}$ proving that even when $\mathbb{P}(\mathsf{Ext}) = 1$ on the 1D symmetric random walk, $|\mathsf{Esc}| = 2^{\aleph_0}$ (`theorem6_walkEncode_escapes`, `theorem6_walkEncode_injective`) and $\mathbb{E}[\tau_E] = \infty$.
> - **Disproved:** (1) That empirical absence of escape ($k = 0$ in $n$ finite trials) can certify exact zero escape probability or universal extinction; (2) that adaptive/sequential stopping times circumvent cylinder-TV closure impossibility; (3) that arbitrarily high per-step model fidelity ($1 - \varepsilon \to 1$) preserves an extinction proof in an incompletely characterized real-world system (it collapses to $0$ whenever $\mu / \varepsilon \to 0$); and (4) that almost-sure extinction ($\mathbb{P}(\mathsf{Ext}) = 1$) implies structural impossibility of escape ($\mathsf{Esc} = \emptyset$).
> - **Solved:** Complete nine-fold formal taxonomy, six self-contained mathematical proofs with non-redundancy counterexamples, domain-independent Python exact-rational (`fractions.Fraction`) and Monte Carlo verification (`5/5` `pytest` checks passing), 8 compiled Lean 4 theorems, 4 publication-grade figures, and a compiled 7-page LaTeX PDF manuscript.
> - **Still open:** Minimax extinction certification rates in partially observable systems (HMMs/POMDPs), non-Markovian adaptive processes with long-range memory, and full Mathlib `MeasureTheory.Measure` formalization of infinite product spaces and sequential stopping times (detailed in [documentation/open_problems.md](documentation/open_problems.md)).

---

## Summary of the Paper

Claims of "universal inescapability" or "guaranteed extinction" recur across stochastic control, reliability theory, and adaptive dynamical systems whenever finite experiments observe zero escape events or an idealized model proves almost-sure absorption. Building directly on classical impossibility results in mathematical statistics, computability, and formal learning theory—including Bahadur & Savage (1956), Le Cam (1973), Donoho (1988), Good (1953), Diaconis & Freedman (1986), Shah & Peters (2020), Rice (1953), Gold (1967), and Kelly (1996)—this work establishes the exact mathematical boundary separating what finite observations and incomplete models can and cannot certify about infinite-horizon extinction ([manuscript/manuscript.pdf](manuscript/manuscript.pdf)).

### Main Findings

1. **Exact Finite-Sample Testing Ceiling (Theorem 1):** $d_{\mathrm{TV}}(\mathrm{Bern}(0)^{\otimes n}, \mathrm{Bern}(p)^{\otimes n}) = 1 - (1 - p)^n$. Any uniformly level-$\alpha$ test of $H_0: p > 0$ vs $H_1: p = 0$ has power $\le \alpha$. At $n = 50$ and $p = 0.01$, empirical absence ($k = 0$) occurs in **61.05%** of experiments; naive Wald 95% intervals collapse to **38.95%** coverage, while exact Clopper–Pearson yields only a one-sided upper bound $p \le 0.05816$.
2. **Indistinguishable Finite Prefixes with Opposite Asymptotics (Theorem 2):** Both $(T+2)$-state delayed-branching Markov chains ($d_{\mathrm{TV}} = 0$, $\Phi = 1$ vs $\Phi = 0$) and **fixed $3$-state homogeneous Markov chains** ($d_{\mathrm{TV}} \le \delta$, $\Phi = 1$ vs $\Phi = \eta$ for arbitrary $\delta, \eta > 0$) defeat finite-horizon discrimination.
3. **Fixed-Horizon & Sequential Closure Impossibility (Theorem 3):** Whenever $\mathbb{P}^* \in \mathcal{P}_1 \cap \overline{\mathcal{P}_0}^{\mathrm{cyl}}$, neither fixed-horizon nor adaptive stopping-time tests can exceed trivial power $\alpha$, and the extinction functional $\Phi(\mathbb{P})$ is discontinuous at $\mathbb{P}^*$.
4. **Sharp $\varepsilon$-Kernel Contamination Collapse Envelope (Theorem 4):** Under per-step $\varepsilon$-TV kernel misspecification, real-world extinction obeys $\max(0, (\mu-\varepsilon)/\mu) \le \mathbb{P}_{\mathrm{real}}(\mathsf{Ext}) \le \mu/(\mu+\varepsilon)$. Even 95%–99.9% per-step fidelity collapses extinction toward $0$ whenever $\mu \ll \varepsilon$.
5. **Necessary & Sufficient Structural Dichotomy (Theorem 5):** Finite-sample extinction certification becomes possible *if and only if* one imposes both **(S1)** a closed-support finite-horizon witness and **(S2)** a uniform minimum escape rate $\varepsilon_{\min} > 0$, requiring $n \ge \lceil \ln(1/\alpha)/(-\ln(1-\varepsilon_{\min})) \rceil$. Dropping either axiom restores impossibility.
6. **Almost-Sure Extinction $\neq$ Structural Impossibility (Theorem 6):** On the 1D symmetric simple random walk absorbed at $0$, $\mathbb{P}(\mathsf{Ext}) = 1$ coexists with an uncountable escape set ($|\mathsf{Esc}| = 2^{\aleph_0}$) and $\mathbb{E}[\tau_E] = \infty$.

---

## Prior Field Contributions Built Upon

| Research Group / Author | Landmark Study | What This Study Built Upon |
| :--- | :--- | :--- |
| **Bahadur & Savage (1956)** | [*Ann. Math. Stat.* 27(4):1115–1122](https://doi.org/10.1214/aoms/1177728077) | Nonexistence of uniformly valid nonparametric tests under rare tail perturbations |
| **Le Cam (1973)** | [*Ann. Stat.* 1(1):38–53](https://doi.org/10.1214/aos/1176342309) | Two-point total variation minimax testing lower bound |
| **Donoho (1988)** | [*Ann. Stat.* 16(4):1390–1420](https://doi.org/10.1214/aos/1176351045) | One-sided inference for discontinuous / semicontinuous statistical functionals |
| **Good (1953)** | [*Biometrika* 40(3–4):237–264](https://doi.org/10.1093/biomet/40.3-4.237) | Missing-mass theory for unseen events in finite samples |
| **Diaconis & Freedman (1986)** | [*Ann. Stat.* 14(1):1–26](https://doi.org/10.1214/aos/1176349830) | Nonparametric inconsistency of Bayesian posteriors |
| **Shah & Peters (2020)** | [*Ann. Stat.* 48(3):1514–1538](https://doi.org/10.1214/19-aos1857) | Closure-based hardness of conditional independence testing |
| **Athreya & Ney (1972) · Meyn & Tweedie (2009)** | *Branching Processes* · *Markov Chains and Stochastic Stability* | Extinction theory, critical recurrence, and Markov kernel perturbation |
| **Rice (1953) · Gold (1967) · Kelly (1996)** | *Trans. AMS* · *Inf. Control* · *Logic of Reliable Inquiry* | Computability-theoretic and formal learning-theoretic limits of universal verification |

---

## Visual Overview

### 1. Exact Finite-Sample Total Variation Ceiling and Confidence Interval Coverage (Theorem 1)
![Exact finite-sample TV ceiling and CI coverage](figures/fig1_tv_and_ci_coverage.png)

### 2. Fixed 3-State Markov Chain Divergence (Theorem 2B) and Sample Complexity Under Separation (Theorem 5)
![Fixed 3-state Markov divergence and sample complexity](figures/fig2_3state_markov_and_separation.png)

### 3. Model-Misspecification Collapse vs. Stability Envelope (Theorem 4)
![Model-misspecification collapse envelope](figures/fig3_misspecification_collapse.png)

### 4. 1D Symmetric Random Walk: Almost-Sure Extinction with Uncountable Escape Set (Theorem 6)
![1D symmetric random walk survival](figures/fig4_random_walk_survival.png)

---

## Folder Contents

| Path | Contents |
| :--- | :--- |
| `manuscript/manuscript.pdf`, `manuscript/manuscript.tex` | Compiled 7-page publication-ready PDF and LaTeX source |
| `formal_verification/UniversalExtinctionImpossibility.lean`, `lean_compilation_log.txt` | 8 machine-checked Lean 4 (`v4.36.0`) theorems (0 `sorryAx`, standard axioms only) |
| `theory/formal_foundations.md`, `proofs/complete_proofs.md` | Nine-fold taxonomy, explicit assumptions, complete proofs & non-redundancy counterexamples |
| `scripts/verify_theorems.py`, `scripts/generate_figures.py` | Domain-independent exact-rational & Monte Carlo verification and figure generation |
| `tests/test_mathematical_theorems.py`, `results/pytest_log.txt` | Automated `pytest` suite (`5/5` passing) and frozen numerical outputs |
| `figures/fig1`–`fig4.{png,pdf}` | All four publication figures in 300 DPI PNG and vector PDF |
| `literature/literature_review.md`, `verified_bibliography.bib` | Verified bibliography (arXiv, OpenAlex, Crossref DOIs) |
| `presentation/presentation_10min.md` | 10-minute academic presentation (8 slides with timing) |
| `documentation/` | Adversarial referee review, novelty assessment, 1-page executive summary, plain-language guide, and open problems |
| `SHA256SUMS.txt` | Cryptographic SHA-256 integrity manifest for all tracked files |

---

## Verification and Reproduction

```bash
# 1. Verify cryptographic SHA-256 integrity of all tracked files:
shasum -a 256 -c SHA256SUMS.txt

# 2. Run exact-rational & Monte Carlo verification + pytest suite:
uv run --with numpy --with scipy python scripts/verify_theorems.py
uv run --with pytest --with numpy pytest -v tests/test_mathematical_theorems.py

# 3. Verify all 8 Lean 4 theorems (zero external dependencies beyond Lean 4.36):
lean formal_verification/UniversalExtinctionImpossibility.lean

# 4. Recompile the LaTeX manuscript PDF:
(cd manuscript && tectonic manuscript.tex)
```

---

## Credit and reuse

If you build on this work, please credit **Pomirleanu Vlad-Andrei** and cite the manuscript or the specific formal proof/file you used.

© 2026 **Pomirleanu Vlad-Andrei** · [MIT License for code and formal proofs](LICENSE) · [CC BY 4.0 for original text and figures](https://creativecommons.org/licenses/by/4.0/)
