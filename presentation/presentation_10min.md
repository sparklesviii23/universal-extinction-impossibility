# 10-Minute Academic Presentation

**Title:** On the Existence and Impossibility of Universal Extinction Guarantees in Stochastic Adaptive Systems  
**Audience:** Probability Theory / Mathematical Statistics / Formal Logic Faculty  
**Duration:** 10 minutes (8 slides)

---

### Slide 1 — Problem Statement & Core Question (0:00–1:00)
- **Question:** Can finite observations $\mathcal{D}_{n,T}$ and incomplete structural knowledge of a stochastic adaptive system ever establish a universal extinction guarantee $\PP_{\mathrm{real}}(\mathsf{Ext}) = 1$?
- **Answer:** **No** — without empirically unverified structural axioms, every uniformly valid finite-horizon or sequential certification test collapses to trivial power $\le \alpha$, and model-level guarantees collapse under arbitrarily small per-step kernel misspecification.

### Slide 2 — Nine-Fold Formal Taxonomy (1:00–2:15)
- Separate **structural impossibility** ($\mathsf{Esc} = \emptyset$) from **almost-sure extinction** ($\PP(\mathsf{Ext}) = 1$), **empirical absence** ($\widehat{p}_{n,T} = 0$), **model-dependent guarantees** ($\forall \PP \in \mathcal{M},\, \PP(\mathsf{Ext})=1$), and **uniformly valid certification tests**.
- **Theorem 6 (`fig4_random_walk_survival.png`):** Even in a *completely known* 1D symmetric random walk with $\PP(\mathsf{Ext}) = 1$, $\mathsf{Esc}$ is **uncountable** ($|\mathsf{Esc}| = 2^{\aleph_0}$) and $\EE[\tau_E] = \infty$.

### Slide 3 — Theorem 1: Finite-Sample Ceiling for Zero Probability (2:15–3:30)
- **Visual:** `figures/fig1_tv_and_ci_coverage.png`
- Exact TV identity: $d_{\mathrm{TV}}(\mathrm{Bern}(0)^{\otimes n}, \mathrm{Bern}(p)^{\otimes n}) = 1 - (1 - p)^n$.
- Any uniformly level-$\alpha$ test of $H_0: p > 0$ vs $H_1: p = 0$ has power $\le \alpha$.
- Finite data yield only a one-sided upper bound $p \le 1 - \alpha^{1/n}$ (at $n=50, \alpha=0.05$: $p \le 0.0582$; naive Wald collapses to 38.95% coverage at $p=0.01$).

### Slide 4 — Theorem 2: Indistinguishable Prefixes, Opposite Asymptotics (3:30–5:00)
- **Visual:** `figures/fig2_3state_markov_and_separation.png` (Panel A)
- **Part A (Delayed Branching):** $(T+2)$-state Markov chains with exact $d_{\mathrm{TV}} = 0$ on $t \le T$, yet $\Phi(P^{(0)}) = 1$ and $\Phi(P^{(1)}) = 0$.
- **Part B (Fixed 3-State Homogeneous Chain):** Even with $|S| = 3$, choosing $\varepsilon \le 1 - (1-\delta)^{1/(nT)}$ and $\mu = \frac{\eta}{1-\eta}\varepsilon$ achieves $d_{\mathrm{TV}} \le \delta$ and $P^{(1)}(\mathsf{Ext}) = \eta$ for arbitrary $\delta, \eta > 0$.

### Slide 5 — Theorem 3: Cylinder-TV Closure Impossibility (5:00–6:15)
- Whenever $\PP^* \in \mathcal{P}_1 \cap \overline{\mathcal{P}_0}^{\mathrm{cyl}}$:
  1. Fixed-horizon tests have power $\le \alpha$.
  2. **Sequential stopping-time tests** with $\PP^*(\tau < \infty) = 1$ *also* have power $\le \alpha$.
  3. The extinction functional $\Phi(\PP) = \PP(\mathsf{Ext})$ is discontinuous at $\PP^*$.

### Slide 6 — Theorem 4: Model-Misspecification Collapse Envelope (6:15–7:30)
- **Visual:** `figures/fig3_misspecification_collapse.png`
- Under per-step $\varepsilon$-TV kernel contamination toward an unmodeled persistent state:
  $$\max\!\left(0,\, \frac{\mu - \varepsilon}{\mu}\right) \le \PP_{\mathrm{real}}(\mathsf{Ext}) \le \frac{\mu}{\mu + \varepsilon}.$$
- Governed solely by the dimensionless ratio $\mu / \varepsilon$: arbitrarily high per-step fidelity ($1 - \varepsilon \to 1$) gives **zero** protection when $\mu \ll \varepsilon$.

### Slide 7 — Theorem 5: What *Is* Mathematically Necessary & Sufficient? (7:30–8:45)
- **Visual:** `figures/fig2_3state_markov_and_separation.png` (Panel B)
- Valid certification requires **both** (S1) a closed-support / finite-horizon witness and (S2) a uniform minimum escape rate $\varepsilon_{\min} > 0$, yielding $n \ge \lceil \ln(1/\alpha)/(-\ln(1-\varepsilon_{\min})) \rceil$. Dropping either S1 or S2 restores impossibility.

### Slide 8 — Lean 4 Verification, Honest Novelty, & Open Problems (8:45–10:00)
- **Machine-Checked in Lean 4 (v4.36.0):** 8 core theorems compiled with exit code 0, **zero `sorryAx`**, standard axioms only.
- **Open Problems:** POMDP/HMM extinction minimax boundaries, non-Markovian memory collapse, full Mathlib `MeasureTheory.Measure` formalization of Theorem 3(2).
