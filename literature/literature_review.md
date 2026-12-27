# Literature Review: Impossibility of Universal Extinction Guarantees in Stochastic Adaptive Systems

This review synthesizes foundational results across probability theory, mathematical statistics, stochastic stability, formal verification, computability, and epistemology, explicitly distinguishing **established classical theorems** from the **original synthesis and quantitative extensions** developed in this study.

## 1. Established Classical Foundations

### 1.1 Nonparametric Testing Impossibility & Two-Point Indistinguishability
- **Bahadur & Savage (1956)** (*Annals of Mathematical Statistics*, 27(4), 1115–1122): Proved that in sufficiently rich nonparametric distribution classes containing all finite-mean distributions, no uniformly valid level-$\alpha$ test or bounded confidence interval exists for the population mean—because arbitrarily rare, large-magnitude tail perturbations remain statistically invisible in any finite sample.
- **Le Cam (1973, 1986)** (*Annals of Statistics*; *Asymptotic Methods in Statistical Decision Theory*): Established the two-point minimax testing lower bound $\inf_\phi (\mathbb{P}_0(\phi=1) + \mathbb{P}_1(\phi=0)) = 1 - d_{\mathrm{TV}}(\mathbb{P}_0, \mathbb{P}_1)$, linking finite-sample distinguishability directly to total variation distance.
- **Donoho (1988)** (*Annals of Statistics*, 16(4), 1390–1420): Characterized *one-sided inference* for functionals that are only semicontinuous under weak/TV neighborhoods (e.g., support size, number of modes, tail mass), proving that only one-sided confidence bounds—never non-trivial two-sided or exact-zero certificates—exist without structural smoothness/support restrictions.
- **Shah & Peters (2020)** (*Annals of Statistics*, 48(3), 1514–1538; DOI `10.1214/19-aos1857`): Extended Bahadur–Savage/Le Cam closure arguments to prove that no uniformly valid conditional independence test has power exceeding its nominal level $\alpha$ over continuous distributions.
- **Barber, Candès, Ramdas & Tibshirani (2021/2023)** (*Information and Inference*; *Electronic Journal of Statistics*, DOI `10.1214/23-ejs2145`): Established fundamental limits of distribution-free conditional predictive inference from finite samples.
- **Recent arXiv Advances (2025–2026):** *When Are Trade-Off Functions Testable from Finite Samples?* (`arXiv:2605.10774v1`), *Distribution-free certificate of similarity between distributions with blurred total variation* (`arXiv:2602.05862v3`), *Coherent risk from finite models* (`arXiv:2602.00784v3`), and *Confidence Intervals for Extinction Risk: Validating Population Viability Analysis with Limited Data* (`arXiv:2509.09965v2`).

### 1.2 Unseen Events, Bayesian Inconsistency, & Statistical Learning Limits
- **Good (1953)** (*Biometrika*, 40(3–4), 237–264; DOI `10.1093/biomet/40.3-4.237`): Introduced Good–Turing missing-mass estimation, demonstrating that unobserved categories can carry non-zero total probability mass even after arbitrarily large finite samples.
- **Diaconis & Freedman (1986)** (*Annals of Statistics*, 14(1), 1–26; DOI `10.1214/aos/1176349830`): Proved that even Bayesian posterior distributions can fail to be consistent in nonparametric settings—establishing that Bayesian updating does not automatically rescue unidentifiable infinite-dimensional hypotheses.
- **Vapnik & Chervonenkis (1971)** (*Theory of Probability and Its Applications*, 16(2), 264–280): Characterized uniform convergence of empirical frequencies via VC dimension, establishing that distribution-free finite-sample guarantees require bounded complexity classes.

### 1.3 Stochastic Extinction Theory & Absorbing Markov Chains
- **Athreya & Ney (1972)** (*Branching Processes*) & **Jagers (1975)** (*Branching Processes with Biological Applications*): Established exact extinction criteria for Galton–Watson and general branching processes (subcritical/critical $\implies \mathbb{P}(\mathsf{Ext}) = 1$, supercritical $\implies \mathbb{P}(\mathsf{Ext}) < 1$). Critically, at the critical threshold $m = 1$ ($\sigma^2 > 0$), $\mathbb{P}(\mathsf{Ext}) = 1$ yet $\mathbb{E}[\tau_E] = \infty$ and $\mathbb{P}(\tau_E > T) \sim \frac{2}{\sigma^2 T}$.
- **Meyn & Tweedie (1993/2009)** (*Markov Chains and Stochastic Stability*): Formalized Foster–Lyapunov drift criteria for recurrence, transience, and absorption on general state spaces.

### 1.4 Computability, Formal Verification, & Philosophy of Induction
- **Rice (1953)** (*Transactions of the American Mathematical Society*, 74(2), 358–366): Proved that every non-trivial semantic property of partial computable functions is undecidable—the computability-theoretic analogue of impossibility of universal verification for general adaptive systems.
- **Gold (1967)** (*Information and Control*, 10(5), 447–474) & **Kelly (1996)** (*The Logic of Reliable Inquiry*, Oxford University Press): Formalized limits of inductive identification in the limit, showing that universal empirical statements ($\forall t,\, \neg E_t$) are refutable (co-recursively enumerable) but never finitely verifiable without background constraints.

## 2. Distinction Between Established Results and Original Contributions of This Paper

We explicitly avoid overclaiming novelty:
- **Established:** Le Cam's two-point TV lower bound, Bahadur–Savage nonparametric non-testability, Donoho's one-sided inference for non-continuous functionals, Good–Turing missing mass, and critical branching/random-walk $\mathbb{P}(\mathsf{Ext})=1$ with $\mathbb{E}[\tau_E]=\infty$.
- **Original Contributions of This Study:**
  1. **Unified Adaptive-System Framework (Theorems 2 & 3):** Extending cylinder-set TV closure impossibility explicitly to **stochastic adaptive systems** with absorbing extinction vs escape regimes, including **both** an exact zero-TV $(T+2)$-state delayed-branching construction and a **fixed-3-state homogeneous Markov chain** construction achieving arbitrary finite-horizon indistinguishability ($\le \delta$) simultaneously with maximal asymptotic extinction gap ($\ge 1 - \eta$).
  2. **Quantitative Model-Misspecification Collapse Theorem (Theorem 4):** Proving an explicit closed-form collapse bound $\mathbb{P}_{\mathrm{real}}(\mathsf{Ext}) \le \frac{\mu}{\mu + \varepsilon}$ under per-step $\varepsilon$-TV kernel contamination, demonstrating that arbitrarily high per-step model fidelity ($1 - \varepsilon \to 1$) provides **zero** protection against total extinction-guarantee collapse when $\mu \ll \varepsilon$.
  3. **Sharp Necessary-and-Sufficient Dichotomy (Theorem 5):** Proving that valid finite-sample extinction certification requires *both* (i) a structural closed-support/no-unmodeled-state axiom and (ii) a known positive escape-rate separation $\varepsilon_{\min} > 0$, with explicit counterexamples proving non-redundancy of each condition.
  4. **Machine-Checked Lean 4 Formal Verification:** Compiling formal, axiom-clean (`sorry`-free) Lean 4 proofs of the core impossibility, TV testing ceiling, 3-state Markov collapse, and positive-separation theorems.
