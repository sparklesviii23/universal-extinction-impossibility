# Complete Mathematical Proofs, Counterexamples, and Boundary Analyses (Phase 4)

Every theorem below states all hypotheses explicitly, provides a complete proof, analyzes boundary cases, verifies non-redundancy of assumptions via explicit counterexamples, and documents its exact relationship to prior literature.

---

## Theorem 1 (Finite-Sample Non-Identifiability of Exact Zero Probability)

**Hypotheses.** Let $n \in \mathbb{N}$ and $\alpha \in (0, 1)$. Consider i.i.d. observations $Y_1, \dots, Y_n \sim \mathrm{Bern}(p)$ with parameter space $\Theta = [0, 1]$, null hypothesis $H_0: p \in (0, 1]$ (event possible), and alternative $H_1: p = 0$ (event has probability zero). Let $\phi_n: \{0,1\}^n \to [0,1]$ be any randomized test satisfying uniform level control $\sup_{p \in (0,1]} \mathbb{E}_p[\phi_n] \le \alpha$.

**Statement.**
1. For every $p \in [0, 1]$,
   $$d_{\mathrm{TV}}\!\left(\mathrm{Bern}(0)^{\otimes n},\, \mathrm{Bern}(p)^{\otimes n}\right) = 1 - (1 - p)^n.$$
2. Every uniformly level-$\alpha$ test satisfies $\mathbb{E}_0[\phi_n] \le \alpha$ (no test can achieve power strictly exceeding its Type-I error rate).
3. The sharpest exact $(1-\alpha)$ upper confidence bound on $p$ upon observing $Y_1 = \dots = Y_n = 0$ is $p_{\mathrm{upper}}(n, \alpha) = 1 - \alpha^{1/n} > 0$.

**Proof.**
1. Under $\mathrm{Bern}(0)^{\otimes n}$, all probability mass $1$ is concentrated on the single atom $\mathbf{0} = (0,\dots,0) \in \{0,1\}^n$. Under $\mathrm{Bern}(p)^{\otimes n}$, the mass on $\mathbf{0}$ is $(1-p)^n$, and the mass on $\{0,1\}^n \setminus \{\mathbf{0}\}$ is $1 - (1-p)^n$. Therefore,
   $$d_{\mathrm{TV}}\!\left(\mathrm{Bern}(0)^{\otimes n},\, \mathrm{Bern}(p)^{\otimes n}\right) = \frac{1}{2}\left(\left|1 - (1-p)^n\right| + \sum_{y \neq \mathbf{0}} \mathrm{Bern}(p)^{\otimes n}(y)\right) = \frac{1}{2}\Big((1-(1-p)^n) + (1-(1-p)^n)\Big) = 1 - (1-p)^n.$$
2. By the variational characterization of total variation distance, for any measurable $\phi_n: \{0,1\}^n \to [0,1]$ and every $p \in (0, 1]$,
   $$\mathbb{E}_0[\phi_n] - \mathbb{E}_p[\phi_n] \le d_{\mathrm{TV}}\!\left(\mathrm{Bern}(0)^{\otimes n},\, \mathrm{Bern}(p)^{\otimes n}\right) = 1 - (1-p)^n.$$
   Hence $\mathbb{E}_0[\phi_n] \le \alpha + 1 - (1-p)^n$ for all $p \in (0, 1]$. Taking the infimum as $p \downarrow 0$ yields $\mathbb{E}_0[\phi_n] \le \alpha$.
3. Observing $\mathbf{0}$ has probability $(1-p)^n$; solving $(1-p)^n \ge \alpha$ yields $p \le 1 - \alpha^{1/n} > 0$, which is strictly positive for all finite $n$. $\square$

**Literature Comparison & Boundary Cases.** Specializes Le Cam (1973) and Bahadur–Savage (1956) to exact zero-probability certification. Boundary case: if $\Theta = \{0\} \cup [\varepsilon_{\min}, 1]$ with $\varepsilon_{\min} > 0$, then $\inf_{p \in H_0} (1 - (1-p)^n) = 1 - (1-\varepsilon_{\min})^n > 0$, and the trivial test $\phi_n(\mathbf{0}) = 1$ achieves level $(1-\varepsilon_{\min})^n \le \alpha$ as soon as $n \ge \frac{\ln(1/\alpha)}{-\ln(1-\varepsilon_{\min})}$, proving that the absence of a positive gap $\varepsilon_{\min}$ is **necessary** (see Theorem 5).

---

## Theorem 2 (Finite-Horizon Indistinguishability with Maximally Divergent Asymptotics)

**Part A (Exact Zero-TV Delayed-Branching Construction).**
**Hypotheses.** Fix any $T \in \mathbb{N}_0$ and $n \in \mathbb{N}$.
**Statement.** There exist two finite-state time-homogeneous Markov chains $P^{(0)}$ and $P^{(1)}$ on $S = \{0, 1, \dots, T+2\}$ with absorbing extinction state $0 \in E$ and absorbing escape state $T+2 \in V$, starting deterministically at $X_0 = 1$, such that:
1. $P^{(0),\otimes n}_{0:T} = P^{(1),\otimes n}_{0:T}$ identically (so $d_{\mathrm{TV}}(P^{(0),\otimes n}_{0:T}, P^{(1),\otimes n}_{0:T}) = 0$),
2. $P^{(0)}(\mathsf{Ext}) = 1$, and
3. $P^{(1)}(\mathsf{Ext}) = 0$ (i.e., $P^{(1)}(\mathsf{Esc}) = 1$).

**Proof.** Define deterministic stepping $k \to k+1$ for $1 \le k \le T$ under both chains. At state $T+1$ (reached at time $t = T$): under $P^{(0)}$, transition $T+1 \to 0$ (extinction) with probability $1$; under $P^{(1)}$, transition $T+1 \to T+2$ (absorbing escape) with probability $1$. Both chains generate the identical prefix $(1, 2, \dots, T+1)$ on $0 \le t \le T$ with probability $1$, so $P^{(0),\otimes n}_{0:T} \equiv P^{(1),\otimes n}_{0:T}$ ($d_{\mathrm{TV}} = 0$). At $t = T+1$, $P^{(0)}$ absorbs in $0 \in E$ ($\Phi(P^{(0)}) = 1$) while $P^{(1)}$ absorbs in $T+2 \in V$ ($\Phi(P^{(1)}) = 0$). $\square$

**Part B (Fixed-3-State Homogeneous Markov Chain Construction).**
**Hypotheses.** Fix any $n \in \mathbb{N}$, $T \in \mathbb{N}$, $\delta \in (0, 1)$, and $\eta \in (0, 1)$.
**Statement.** There exist two **3-state** time-homogeneous Markov chains $P^{(0)}$ and $P^{(1)}$ on $S = \{0, 1, 2\}$ ($0$ absorbing extinction, $1$ transient viable, $2$ absorbing escape, $X_0 = 1$) such that:
1. $d_{\mathrm{TV}}(P^{(0),\otimes n}_{0:T}, P^{(1),\otimes n}_{0:T}) \le \delta$,
2. $P^{(0)}(\mathsf{Ext}) = 1$, and
3. $P^{(1)}(\mathsf{Ext}) \le \eta$ (so $P^{(1)}(\mathsf{Esc}) \ge 1 - \eta$).

**Proof.** Parameterize the one-step transition probabilities from state $1$ by extinction probability $\mu \in (0, 1)$ and escape probability $\varepsilon \in [0, 1 - \mu)$, with self-loop $1 - \mu - \varepsilon$.
- Under $P^{(0)}$ ($\varepsilon = 0$, $\mu > 0$): $\tau_E \sim \mathrm{Geom}(\mu)$ is finite a.s., so $P^{(0)}(\mathsf{Ext}) = 1$.
- Under $P^{(1)}$ ($\varepsilon > 0$, $\mu > 0$): At the first exit from state $1$ (which occurs a.s. since $\mu + \varepsilon > 0$), the chain enters $0$ with probability $\frac{\mu}{\mu + \varepsilon}$ and $2$ with probability $\frac{\varepsilon}{\mu + \varepsilon}$. Thus
  $$P^{(1)}(\mathsf{Ext}) = \frac{\mu}{\mu + \varepsilon}, \qquad P^{(1)}(\mathsf{Esc}) = \frac{\varepsilon}{\mu + \varepsilon}.$$
- **Exact Coupling / TV Bound:** Couple $n$ independent trajectories of $P^{(0)}$ and $P^{(1)}$ up to horizon $T$ using a common sequence of i.i.d. $\mathrm{Unif}[0,1)$ draws $U_{i,t}$ ($1 \le i \le n$, $0 \le t \le T-1$): at state $1$, transition to $0$ if $U_{i,t} < \mu$; under $P^{(1)}$ transition to $2$ if $\mu \le U_{i,t} < \mu + \varepsilon$; otherwise stay in $1$. The two $n$-replicate trajectories coincide identically on $[0, T]$ unless at least one draw falls in $[\mu, \mu+\varepsilon)$ while still in state $1$, which has probability at most $1 - (1 - \varepsilon)^{nT} \le nT\varepsilon$. By the coupling inequality,
  $$d_{\mathrm{TV}}\!\left(P^{(0),\otimes n}_{0:T},\, P^{(1),\otimes n}_{0:T}\right) \le 1 - (1 - \varepsilon)^{nT}.$$
- Choose $\varepsilon := \min\!\left(\frac{1}{2},\, 1 - (1-\delta)^{1/(nT)}\right) > 0$ and then choose $\mu := \frac{\eta}{1 - \eta}\,\varepsilon$ (if $\mu + \varepsilon > 1$, scale both down proportionally). Then $d_{\mathrm{TV}} \le \delta$ and $P^{(1)}(\mathsf{Ext}) = \frac{\mu}{\mu+\varepsilon} = \eta$. $\square$

**Originality & Significance.** Part B defeats the common objection that finite-horizon indistinguishability requires an artificially growing state space ($|S| = T+2$): even with a **fixed 3-state time-homogeneous Markov chain**, arbitrarily tight finite-sample indistinguishability ($\delta \to 0$) coexists with arbitrarily near-certain escape ($1 - \eta \to 1$).

---

## Theorem 3 (Closure Impossibility of Universal Extinction Certification)

**Hypotheses.** Let $\mathcal{P}$ be any class of laws on $(S^{\mathbb{N}_0}, \mathcal{F})$ satisfying A1, partitioned into $\mathcal{P}_1 := \{\mathbb{P} \in \mathcal{P} : \mathbb{P}(\mathsf{Ext}) = 1\}$ and $\mathcal{P}_0 := \{\mathbb{P} \in \mathcal{P} : \mathbb{P}(\mathsf{Ext}) < 1\}$. Suppose $\mathbb{P}^* \in \mathcal{P}_1$ lies in the **cylinder-TV closure** of $\mathcal{P}_0$:
$$\forall n \in \mathbb{N},\; \forall T \in \mathbb{N}_0,\; \forall \delta > 0,\; \exists \mathbb{Q} \in \mathcal{P}_0 \text{ such that } d_{\mathrm{TV}}\!\left(\mathbb{P}^{*,\otimes n}_{0:T},\, \mathbb{Q}^{\otimes n}_{0:T}\right) < \delta.$$

**Statement.**
1. **(Fixed-Horizon Impossibility):** For every $(n, T)$ and every randomized test $\phi_{n,T}: S^{n(T+1)} \to [0,1]$ with uniform level $\sup_{\mathbb{Q} \in \mathcal{P}_0} \mathbb{E}_{\mathbb{Q}^{\otimes n}_{0:T}}[\phi_{n,T}] \le \alpha$, we have $\mathbb{E}_{\mathbb{P}^{*,\otimes n}_{0:T}}[\phi_{n,T}] \le \alpha$.
2. **(Sequential / Anytime Impossibility):** Let $(\mathcal{G}_m)_{m \ge 1}$ be the filtration generated by sequential finite-horizon observations (increasing sample size $n_m$ and/or horizon $T_m$), and let $(\tau, \phi_\tau)$ be any sequential test with stopping time $\tau$ satisfying $\mathbb{P}^*(\tau < \infty) = 1$ and uniform Type-I error $\sup_{\mathbb{Q} \in \mathcal{P}_0} \mathbb{Q}(\tau < \infty, \phi_\tau = 1) \le \alpha$. Then $\mathbb{P}^*(\phi_\tau = 1) \le \alpha$.
3. **(Topological Discontinuity):** The extinction functional $\Phi(\mathbb{P}) = \mathbb{P}(\mathsf{Ext})$ is discontinuous at $\mathbb{P}^*$ in the cylinder-TV topology (and in the weak topology on $S^{\mathbb{N}_0}$).

**Proof.**
1. For any $\delta > 0$, pick $\mathbb{Q} \in \mathcal{P}_0$ with $d_{\mathrm{TV}}(\mathbb{P}^{*,\otimes n}_{0:T}, \mathbb{Q}^{\otimes n}_{0:T}) < \delta$. Then $\mathbb{E}_{\mathbb{P}^{*,\otimes n}_{0:T}}[\phi_{n,T}] \le \mathbb{E}_{\mathbb{Q}^{\otimes n}_{0:T}}[\phi_{n,T}] + \delta \le \alpha + \delta$. Since $\delta > 0$ is arbitrary, $\mathbb{E}_{\mathbb{P}^{*,\otimes n}_{0:T}}[\phi_{n,T}] \le \alpha$.
2. Fix any $\eta > 0$. Since $\mathbb{P}^*(\tau < \infty) = 1$, there exists a finite deterministic $M \in \mathbb{N}$ such that $\mathbb{P}^*(\tau > M) < \eta/2$. The event $A_M := \{\tau \le M,\, \phi_\tau = 1\}$ is $\mathcal{G}_M$-measurable (depends only on finitely many observations $(n_M, T_M)$). Choose $\mathbb{Q} \in \mathcal{P}_0$ with $d_{\mathrm{TV}}(\mathbb{P}^*|_{\mathcal{G}_M}, \mathbb{Q}|_{\mathcal{G}_M}) < \eta/2$. Then
   $$\mathbb{P}^*(\phi_\tau = 1) \le \mathbb{P}^*(A_M) + \mathbb{P}^*(\tau > M) < \mathbb{Q}(A_M) + \frac{\eta}{2} + \frac{\eta}{2} \le \alpha + \eta.$$
   Letting $\eta \downarrow 0$ gives $\mathbb{P}^*(\phi_\tau = 1) \le \alpha$.
3. Immediate from the existence of $\mathbb{Q}_k \in \mathcal{P}_0$ converging to $\mathbb{P}^*$ on all finite cylinders while $\Phi(\mathbb{Q}_k) < 1$ (and by Theorem 2, $\Phi(\mathbb{Q}_k) \le \eta_k \to 0$). $\square$

---

## Theorem 4 (Model-Misspecification Collapse Under Per-Step $\varepsilon$-Kernel Contamination)

**Hypotheses.** Let $K_M$ be a Markov transition kernel on $S = E \cup V$ guaranteeing geometric extinction from $x \in V$: $K_M(x, E) \ge \mu > 0$ for all $x \in V$ (so $\mathbb{P}_M(\mathsf{Ext}) = 1$). Suppose the real-world system $K_{\mathrm{real}}$ lies in a per-step $\varepsilon$-TV neighborhood of $K_M$ on an extended state space $S' = S \cup \{s_{\mathrm{esc}}\}$ (where $s_{\mathrm{esc}}$ is an unmodeled absorbing escape state):
$$\sup_{x \in V} d_{\mathrm{TV}}\!\left(K_{\mathrm{real}}(x, \cdot),\, K_M(x, \cdot)\right) \le \varepsilon \in (0, 1).$$

**Statement.**
1. **(Worst-Case Collapse):** There exists an admissible real-world kernel $K_{\mathrm{real}}$ within per-step TV distance $\varepsilon$ of $K_M$ such that, starting from any $x \in V$ with $K_M(x, E) = \mu$,
   $$\mathbb{P}_{\mathrm{real}}(\mathsf{Ext}) = \frac{(1 - \varepsilon)\mu}{(1 - \varepsilon)\mu + \varepsilon} \le \frac{\mu}{\mu + \varepsilon}.$$
   In particular, $\lim_{\mu / \varepsilon \to 0} \mathbb{P}_{\mathrm{real}}(\mathsf{Ext}) = 0$ even as $\varepsilon \downarrow 0$.
2. **(Positive Stability Bound):** Conversely, if $\mu > 0$ is fixed and $K_{\mathrm{real}}$ satisfies $K_{\mathrm{real}}(x, E) \ge \mu - \varepsilon$ and $K_{\mathrm{real}}(x, S' \setminus S) \le \varepsilon$ uniformly for all $x \in V$ with $\varepsilon < \mu$, then
   $$\mathbb{P}_{\mathrm{real}}(\mathsf{Ext}) \ge \frac{\mu - \varepsilon}{\mu}.$$

**Proof.**
1. Define $K_{\mathrm{real}}(x, \cdot) := (1 - \varepsilon) K_M(x, \cdot) + \varepsilon \delta_{s_{\mathrm{esc}}}$ for $x \in V$, and $K_{\mathrm{real}}(s_{\mathrm{esc}}, \{s_{\mathrm{esc}}\}) = 1$. Clearly $d_{\mathrm{TV}}(K_{\mathrm{real}}(x,\cdot), K_M(x,\cdot)) = \varepsilon$. At each step in $V$, the chain absorbs in $E$ with probability $(1-\varepsilon)\mu$ and in $s_{\mathrm{esc}}$ with probability $\varepsilon$. Conditioned on absorption (which occurs a.s.), the probability of hitting $E$ before $s_{\mathrm{esc}}$ is $\frac{(1-\varepsilon)\mu}{(1-\varepsilon)\mu + \varepsilon} \le \frac{\mu}{\mu + \varepsilon}$.
2. Let $h(x) := \mathbb{P}_{\mathrm{real}, x}(\mathsf{Ext})$ for $x \in V$ and $c := \inf_{x \in V} h(x)$. By the one-step Markov property,
   $$h(x) = K_{\mathrm{real}}(x, E) + \int_V h(y)\, K_{\mathrm{real}}(x, dy) \ge (\mu - \varepsilon) + c\big(1 - K_{\mathrm{real}}(x, E) - K_{\mathrm{real}}(x, S'\setminus S)\big).$$
   Using $K_{\mathrm{real}}(x, E) \ge \mu - \varepsilon$, $K_{\mathrm{real}}(x, S'\setminus S) \le \varepsilon$, and $c \le 1$, we obtain $h(x) \ge (\mu - \varepsilon)(1 - c) + c(1 - \varepsilon)$ (since $K_{\mathrm{real}}(x,E)(1-c) \ge (\mu-\varepsilon)(1-c)$). Taking $\inf_{x \in V}$ gives $c \ge \mu - \varepsilon + c(1 - \mu) \implies c\mu \ge \mu - \varepsilon \implies c \ge \frac{\mu - \varepsilon}{\mu}$. $\square$

---

## Theorem 5 (Necessary and Sufficient Structural Conditions for Identifiable Extinction Guarantees)

**Hypotheses.** Let $\mathcal{P} = \mathcal{P}_0 \cup \mathcal{P}_1$ be a class of laws on $(S^{\mathbb{N}_0}, \mathcal{F})$.

**Statement.**
1. **(Sufficiency):** Suppose $\mathcal{P}$ satisfies the **Positive Finite-Horizon Escape-Separation Condition**: there exist $T \in \mathbb{N}_0$ and $\varepsilon_{\min} \in (0, 1]$ such that
   - **(S1) Closed-Support / Finite-Horizon Witness:** $\forall \mathbb{P} \in \mathcal{P}_1,\; \mathbb{P}(\tau_E \le T) = 1$ (or $\mathbb{P}(\tau_E > T) \le \beta_0$ with $\beta_0 < \varepsilon_{\min}$), and
   - **(S2) Uniform Minimum Escape Rate:** $\forall \mathbb{Q} \in \mathcal{P}_0,\; \mathbb{Q}(\tau_E > T) \ge \varepsilon_{\min}$.
   Then for any $\alpha \in (0, 1)$, with $n \ge \left\lceil \frac{\ln(1/\alpha)}{-\ln(1 - \varepsilon_{\min})} \right\rceil$ independent replicates (when $\beta_0 = 0$), the empirical-absence test $\phi_{n,T} := \mathbf{1}\{\forall i \le n,\, \tau_E^{(i)} \le T\}$ achieves **exact uniform Type-I error $\le \alpha$** and **power $= 1$** on $\mathcal{P}_1$.
2. **(Non-Redundancy of S1 and S2):**
   - Dropping **S1** (allowing delayed escapes beyond $T$, even with $\mathbb{Q}(\mathsf{Esc}) = 1$) while keeping $\varepsilon_{\min} = 1$ on $\mathsf{Esc}$ restores impossibility via Theorem 2A.
   - Dropping **S2** (allowing $\inf_{\mathbb{Q} \in \mathcal{P}_0} \mathbb{Q}(\tau_E > T) = 0$) while keeping finite support $|S| = 3$ restores impossibility via Theorem 1 / Theorem 2B.

**Proof.**
1. Under any $\mathbb{Q} \in \mathcal{P}_0$, $\mathbb{Q}^{\otimes n}_{0:T}(\phi_{n,T} = 1) = (1 - \mathbb{Q}(\tau_E > T))^n \le (1 - \varepsilon_{\min})^n \le \alpha$ whenever $n \ge \frac{\ln(1/\alpha)}{-\ln(1 - \varepsilon_{\min})}$. Under any $\mathbb{P} \in \mathcal{P}_1$ with $\beta_0 = 0$, $\mathbb{P}^{\otimes n}_{0:T}(\phi_{n,T} = 1) = 1$.
2. Counterexamples are given directly by Theorem 2A (S1 fails, S2 holds on $\mathsf{Esc}$) and Theorem 1 / Theorem 2B (S2 fails, S1 holds on finite horizon). $\square$

---

## Theorem 6 (Measure-Theoretic Separation of Almost-Sure Extinction and Structural Impossibility)

**Statement.** Consider the 1D symmetric simple random walk $X_t$ on $\mathbb{Z}_{\ge 0}$ absorbed at $0$ starting from $X_0 = 1$ (transition $k \to k \pm 1$ each with probability $1/2$ for $k \ge 1$).
1. $\mathbb{P}(\mathsf{Ext}) = 1$ (almost-sure extinction).
2. Yet $\mathsf{Esc} = \{\omega : \forall t \ge 0,\, X_t(\omega) \ge 1\}$ is **uncountable** ($|\mathsf{Esc}| = 2^{\aleph_0}$), so $\mathbb{P}(\mathsf{Ext}) = 1 \not\Rightarrow \mathsf{Esc} = \emptyset$.
3. Moreover, $\mathbb{E}[\tau_E] = \infty$, and for every finite $T \ge 1$, $\mathbb{P}(\tau_E > 2T) = \binom{2T}{T} 4^{-T} \sim \frac{1}{\sqrt{\pi T}} > 0$.

**Proof.**
1. Classic recurrence of 1D symmetric simple random walk (hitting probability $h(k) = \frac{1}{2}h(k-1) + \frac{1}{2}h(k+1)$ with $h(0)=1$, bounded in $[0,1]$, forces $h(k) \equiv 1$).
2. Construct an injection $\iota: \{0,1\}^{\mathbb{N}} \hookrightarrow \mathsf{Esc}$: for any binary sequence $b = (b_1, b_2, \dots)$, define two-step blocks starting at $X_0 = 1$: if $b_m = 0$, take steps $(+1, +1)$ (net $+2$); if $b_m = 1$, take steps $(+1, -1)$ (net $0$, never visiting $0$ since the minimum during the block is $X_{2m-2} \ge 1$). Distinct sequences $b \neq b'$ produce distinct paths in $\mathsf{Esc}$, hence $|\mathsf{Esc}| = 2^{\aleph_0}$.
3. By the reflection principle / ballot theorem, $\mathbb{P}(\tau_E > 2T) = \binom{2T}{T} 4^{-T}$, which by Stirling's formula is $\sim (\pi T)^{-1/2}$, whose sum over $T \ge 1$ diverges, proving $\mathbb{E}[\tau_E] = \infty$. $\square$

---

## Explicit Unresolved Proof Gaps / Open Questions
- **Non-i.i.d. ergodically coupled single-trajectory observation ($n = 1, T \to \infty$):** Theorem 3(2) covers sequential observation under any filtration where $\mathbb{P}^*$ lies in the finite-prefix TV closure of $\mathcal{P}_0$; characterizing the *exact* topological boundary for general non-Markovian adaptive processes with partial observability (Hidden Markov / POMDP extinction certification) remains an open problem (documented in `documentation/open_problems.md`).
