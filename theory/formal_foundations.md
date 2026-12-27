# Formal Foundations & Taxonomy of Extinction Guarantees (Phases 2 & 3)

## 1. Mathematical Setup and Explicit Assumptions

Let $(S, \mathcal{S})$ be a measurable state space (standard Borel, e.g., countable discrete or Polish) partitioned into two disjoint measurable subsets:
- $E \in \mathcal{S}$: the **absorbing extinction set**, and
- $V := S \setminus E$: the **viable (active) state set**.

Let $\Omega := S^{\mathbb{N}_0}$ be the canonical path space endowed with the product $\sigma$-algebra $\mathcal{F} := \mathcal{S}^{\otimes \mathbb{N}_0}$, coordinate process $X_t(\omega) := \omega_t$, and natural filtration $\mathcal{F}_T := \sigma(X_0, \dots, X_T)$ for $T \in \mathbb{N}_0$.

**Assumption A1 (Absorbing Extinction):** Every law $\mathbb{P}$ in the admissible class $\mathcal{P}$ satisfies $\mathbb{P}(X_{t+1} \in E \mid X_t \in E) = 1$ for all $t \ge 0$.  
**Assumption A2 (Finite Observation Protocol):** An observer collects $n \in \mathbb{N}$ independent replicates up to a finite time horizon $T \in \mathbb{N}_0$, yielding data $\mathcal{D}_{n,T} = (X^{(1)}_{0:T}, \dots, X^{(n)}_{0:T})$ with joint distribution $\mathbb{P}^{\otimes n}_{0:T}$ on $(S^{T+1})^n$, where $\mathbb{P}_{0:T}$ is the restriction of $\mathbb{P}$ to $\mathcal{F}_T$.

Define:
- **Extinction time:** $\tau_E(\omega) := \inf\{t \ge 0 : X_t(\omega) \in E\}$ (with $\inf \emptyset := \infty$).
- **Extinction event:** $\mathsf{Ext} := \{\tau_E < \infty\} = \bigcup_{t=0}^\infty \{X_t \in E\} \in \mathcal{F}$.
- **Persistence / escape event:** $\mathsf{Esc} := \mathsf{Ext}^c = \bigcap_{t=0}^\infty \{X_t \in V\} \in \mathcal{F}$.
- **Extinction functional:** $\Phi(\mathbb{P}) := \mathbb{P}(\mathsf{Ext}) \in [0, 1]$.

## 2. Nine-Fold Formal Taxonomy

| Concept | Exact Mathematical Definition | Key Distinction |
|---|---|---|
| **1. Structural (Logical) Impossibility of Escape** | $\mathsf{Esc} = \emptyset$ (every sample path $\omega \in \Omega_{\mathrm{adm}}$ satisfies $\tau_E(\omega) < \infty$). | Strongest possible guarantee; holds pointwise, not merely up to null sets. |
| **2. Probability-One (Almost-Sure) Extinction** | $\mathbb{P}(\mathsf{Ext}) = 1 \iff \mathbb{P}(\mathsf{Esc}) = 0$. | Allows $\mathsf{Esc} \neq \emptyset$ (even uncountable!) and allows $\mathbb{E}[\tau_E] = \infty$. |
| **3. High-Probability ($\varepsilon$) Guarantee** | $\mathbb{P}(\mathsf{Ext}) \ge 1 - \varepsilon$ for a fixed $\varepsilon \in (0, 1)$. | Strictly weaker than almost-sure extinction; permits positive escape probability. |
| **4. Finite-Time Observation** | Measurable function of $\mathcal{D}_{n,T} \in S^{n(T+1)}$ ($\mathcal{F}_T^{\otimes n}$-measurable). | Blind to events occurring strictly after $T$ or with probability $\ll (nT)^{-1}$. |
| **5. Asymptotic Behavior** | Events in $\mathcal{F}_\infty \setminus \bigcup_{T \ge 0} \mathcal{F}_T$ (such as $\mathsf{Ext}$ and $\mathsf{Esc}$). | Cannot be determined by any single finite-horizon prefix unless $X_t \in E$ already occurred. |
| **6. Empirical Absence of Escape** | $\widehat{p}_{n,T} := \frac{1}{n}\sum_{i=1}^n \mathbf{1}\{\tau_E^{(i)} > T\} = 0$. | An observed sample outcome, *not* a proof that $\mathbb{P}(\mathsf{Esc}) = 0$. |
| **7. Model-Dependent Guarantee ($\mathcal{M}$-relative)** | $\forall \mathbb{P} \in \mathcal{M},\; \mathbb{P}(\mathsf{Ext}) = 1$. | Valid *deductively* inside $\mathcal{M}$; carries zero guarantee if $\mathbb{P}_{\mathrm{real}} \notin \mathcal{M}$. |
| **8. Universal Extinction Guarantee** | Certifying $\mathbb{P}_{\mathrm{real}}(\mathsf{Ext}) = 1$ from $\mathcal{D}_{n,T}$ without unverified structural exclusions on $\mathbb{P}_{\mathrm{real}}$. | **Mathematically impossible** (Theorems 1–3) whenever $\mathbb{P}_{\mathrm{real}}$ lies in the cylinder-TV closure of $\mathcal{P}_0$. |
| **9. Uniformly Valid Certification Test** | Measurable $\phi_{n,T}: S^{n(T+1)} \to [0,1]$ with $\sup_{\mathbb{Q} \in \mathcal{P}_0} \mathbb{E}_{\mathbb{Q}^{\otimes n}_{0:T}}[\phi_{n,T}] \le \alpha$. | The exact statistical formalization of "establishing a guarantee from finite data." |

## 3. Direct Mathematical Answers to the Six Central Research Questions (Phase 3)

1. **Can finite observations establish that an unobserved event has exactly zero probability?**  
   **No** (Theorem 1). For any sample size $n$, $d_{\mathrm{TV}}(\mathrm{Bern}(0)^{\otimes n}, \mathrm{Bern}(p)^{\otimes n}) = 1 - (1-p)^n \to 0$ as $p \downarrow 0$. Any test with uniform Type-I error $\le \alpha$ over $p > 0$ has power $\le \alpha$ at $p = 0$. Finite data can only produce a **one-sided upper confidence bound** $p \le 1 - \alpha^{1/n} \approx \frac{\ln(1/\alpha)}{n}$ (never $p = 0$).
2. **Can two stochastic systems produce indistinguishable finite observations while having different long-term behavior?**  
   **Yes, maximally so** (Theorem 2). Both (a) with **exact zero TV distance** ($d_{\mathrm{TV}} = 0$) via $(T+2)$-state delayed-branching chains where $\Phi(P^{(0)}) = 1$ and $\Phi(P^{(1)}) = 0$, and (b) with **fixed 3-state homogeneous Markov chains** achieving $d_{\mathrm{TV}} \le \delta$ and $|\Phi(P^{(0)}) - \Phi(P^{(1)})| \ge 1 - \eta$ for arbitrary $\delta, \eta > 0$.
3. **Under what assumptions can empirical observations establish universal mathematical guarantees?**  
   **Only under strong, empirically unverified structural axioms** (Theorem 5): specifically, *both* (i) closed-support / no-unmodeled-state completeness and (ii) a known positive separation gap $\varepsilon_{\min} > 0$ separating $\mathcal{P}_0$ from $\mathcal{P}_1$.
4. **How does incomplete knowledge affect the validity of impossibility claims?**  
   Incomplete knowledge places $\mathcal{P}_1$ in the cylinder-TV closure of $\mathcal{P}_0$, collapsing every uniformly valid certification test to trivial power $\le \alpha$ (Theorem 3) and rendering $\Phi(\mathbb{P})$ discontinuous everywhere on $\mathcal{P}_1 \cap \overline{\mathcal{P}_0}^{\mathrm{cyl}}$.
5. **Can a guarantee proven within a model be generalized to an incompletely characterized real-world system?**  
   **No** (Theorem 4). An arbitrarily small per-step kernel misspecification $\varepsilon > 0$ toward an unmodeled persistent regime collapses $\mathbb{P}_{\mathrm{real}}(\mathsf{Ext})$ from $1$ to $\le \frac{\mu}{\mu + \varepsilon} \to 0$ whenever $\mu \ll \varepsilon$.
6. **What additional information is mathematically necessary to distinguish extremely unlikely events from impossible events?**  
   **Non-empirical structural/deductive information**—such as an exact conservation law, a verified finite-state closed-world invariant, or a known uniform lower bound $\varepsilon_{\min} > 0$ on non-zero escape probabilities—that rules out the sequence of arbitrarily rare or delayed escape mechanisms in $\mathcal{P}_0$.
