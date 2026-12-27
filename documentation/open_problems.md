# Explicit List of Remaining Open Problems

1. **Minimax Extinction Certification in Partially Observable Systems (HMMs / POMDPs):**  
   Our Theorem 3 addresses fully observed trajectory prefixes $X_{0:T}$ under cylinder-TV closure. Characterizing exact minimax testing rates and identifiability thresholds when the observer sees only noisy, lossy emissions $Y_t = h(X_t, \xi_t)$ of a latent adaptive Markov process remains open.
2. **Non-Markovian Adaptive Systems with Long-Range Memory:**  
   Theorem 4 establishes the sharp collapse/stability envelope $\max(0, \frac{\mu-\varepsilon}{\mu}) \le \PP_{\mathrm{real}}(\mathsf{Ext}) \le \frac{\mu}{\mu+\varepsilon}$ for Markovian transition kernels. Extending this envelope to non-Markovian path-dependent processes (e.g., reinforced random walks or adaptive learning agents whose escape probability drifts upward with accumulated exposure time) is an open theoretical problem.
3. **Full Measure-Theoretic Mathlib Formalization:**  
   Our Lean 4 (`v4.36.0`) file formally verifies the core algebraic, combinatorial, and closure proofs over exact rational arithmetic `Q` and `Nat` with zero `sorryAx`. A complete formalization of Theorem 3(2) (sequential stopping-time impossibility) and Theorem 6(1,3) (almost-sure recurrence and exact reflection-principle survival) directly inside Mathlib's `MeasureTheory.Measure` and `ProbabilityTheory.Stopping` hierarchy remains an open formalization project.
4. **Sharp Finite-Sample Trade-offs Under Structural Constraints (Lyapunov / Smoothness Priors):**  
   While Theorem 5 proves non-redundancy of (S1) and (S2) in general classes, characterizing the optimal sample complexity when $\mathcal{P}$ is restricted to parametric or Foster–Lyapunov drift classes with known uniform minorization constants remains open.
5. **Computability-Theoretic Synthesis with Statistical Testing:**  
   Bridging Rice's theorem (computable-function undecidability) with Le Cam/Bahadur–Savage statistical non-testability for *stochastic algorithmic* adaptive systems—where the transition kernel is an unknown Turing-computable stochastic program—remains an active foundational frontier.
