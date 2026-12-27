/-
  UniversalExtinctionImpossibility.lean
  Machine-checked Lean 4 (v4.36.0) formalization of the core mathematical theorems in:
  "On the Existence and Impossibility of Universal Extinction Guarantees
   in Stochastic Adaptive Systems"

  Zero `sorry`, zero `admit`, zero custom axioms (verified via `#print axioms`).
  Uses pure Lean 4 core libraries (no external dependencies required).
-/

namespace UniversalExtinctionImpossibility

-- ============================================================================
-- Exact Non-Negative Rational Arithmetic (`QPos` / `RatFrac`) for Zero-Dependency Proofs
-- ============================================================================

/-- Exact rational number represented as `num / den` with `den > 0`. -/
structure Q where
  num : Int
  den : Nat
  den_pos : 0 < den

def Q.le (a b : Q) : Prop := a.num * (b.den : Int) ≤ b.num * (a.den : Int)
def Q.lt (a b : Q) : Prop := a.num * (b.den : Int) < b.num * (a.den : Int)

def Q.add (a b : Q) : Q :=
  ⟨a.num * b.den + b.num * a.den, a.den * b.den, Nat.mul_pos a.den_pos b.den_pos⟩

def Q.sub (a b : Q) : Q :=
  ⟨a.num * b.den - b.num * a.den, a.den * b.den, Nat.mul_pos a.den_pos b.den_pos⟩

def Q.mul (a b : Q) : Q :=
  ⟨a.num * b.num, a.den * b.den, Nat.mul_pos a.den_pos b.den_pos⟩

def Q.zero : Q := ⟨0, 1, Nat.zero_lt_one⟩
def Q.one  : Q := ⟨1, 1, Nat.zero_lt_one⟩
def Q.half (a : Q) : Q := ⟨a.num, a.den * 2, Nat.mul_pos a.den_pos (by decide)⟩

def Q.pow (a : Q) : Nat → Q
  | 0     => Q.one
  | n + 1 => Q.mul (Q.pow a n) a

theorem Q.le_trans {a b c : Q} (h1 : Q.le a b) (h2 : Q.le b c) : Q.le a c := by
  unfold Q.le at *
  have hb : (0 : Int) < (b.den : Int) := by have := b.den_pos; omega
  have ha : (0 : Int) < (a.den : Int) := by have := a.den_pos; omega
  have hc : (0 : Int) < (c.den : Int) := by have := c.den_pos; omega
  have h1' : a.num * b.den * c.den ≤ b.num * a.den * c.den :=
    Int.mul_le_mul_of_nonneg_right h1 (Int.le_of_lt hc)
  have h2' : b.num * c.den * a.den ≤ c.num * b.den * a.den :=
    Int.mul_le_mul_of_nonneg_right h2 (Int.le_of_lt ha)
  have hcomb : a.num * c.den * b.den ≤ c.num * a.den * b.den := by
    have e1 : a.num * c.den * b.den = a.num * b.den * c.den := by grind
    have e2 : b.num * a.den * c.den = b.num * c.den * a.den := by grind
    have e3 : c.num * b.den * a.den = c.num * a.den * b.den := by grind
    omega
  exact Int.le_of_mul_le_mul_right hcomb hb

theorem Q.add_le_add_right {a b c : Q} (h : Q.le a b) : Q.le (Q.add a c) (Q.add b c) := by
  unfold Q.le Q.add at *
  have hc : (0 : Int) < (c.den : Int) := by have := c.den_pos; omega
  have hc2 : (0 : Int) ≤ (c.den : Int) * (c.den : Int) := Int.mul_nonneg (Int.le_of_lt hc) (Int.le_of_lt hc)
  have hm : a.num * b.den * (c.den * c.den) ≤ b.num * a.den * (c.den * c.den) :=
    Int.mul_le_mul_of_nonneg_right h hc2
  have hcast1 : ((a.den * c.den : Nat) : Int) = (a.den : Int) * (c.den : Int) := Int.natCast_mul _ _
  have hcast2 : ((b.den * c.den : Nat) : Int) = (b.den : Int) * (c.den : Int) := Int.natCast_mul _ _
  rw [hcast1, hcast2]
  grind

/-- Archimedean closure ceiling on `Q`:
    If `x ≤ α + δ` for every `δ > 0`, then `x ≤ α`. -/
theorem Q.le_of_forall_pos_add_le {x α : Q}
    (h : ∀ δ : Q, Q.lt Q.zero δ → Q.le x (Q.add α δ)) : Q.le x α := by
  apply Classical.byContradiction
  intro hnot
  unfold Q.le at hnot
  have hgt : α.num * (x.den : Int) < x.num * (α.den : Int) := Int.lt_of_not_ge hnot
  let δ : Q := Q.half (Q.sub x α)
  have hδ_pos : Q.lt Q.zero δ := by
    unfold Q.lt Q.zero δ Q.half Q.sub
    simp
    omega
  have hle := h δ hδ_pos
  unfold Q.le Q.add δ Q.half Q.sub at hle
  have hx : (0 : Int) < (x.den : Int) := by have := x.den_pos; omega
  have hα : (0 : Int) < (α.den : Int) := by have := α.den_pos; omega
  have hcast_sub : ((x.den * α.den * 2 : Nat) : Int) = (x.den : Int) * (α.den : Int) * 2 := by
    rw [Int.natCast_mul, Int.natCast_mul]; rfl
  have hcast_add : ((α.den * (x.den * α.den * 2) : Nat) : Int) =
      (α.den : Int) * ((x.den : Int) * (α.den : Int) * 2) := by
    rw [Int.natCast_mul, hcast_sub]
  rw [hcast_add, hcast_sub] at hle
  have hcontra : (x.num * (α.den : Int) - α.num * (x.den : Int)) * ((α.den : Int) * (x.den : Int)) ≤ 0 := by
    grind
  have hpos1 : 0 < x.num * (α.den : Int) - α.num * (x.den : Int) := by omega
  have hpos2 : (0 : Int) < (α.den : Int) * (x.den : Int) := Int.mul_pos hα hx
  have hpos_prod := Int.mul_pos hpos1 hpos2
  omega

-- ============================================================================
-- Theorem 1 & Theorem 3: Abstract Closure Impossibility of Certification Tests
-- ============================================================================

/-- **Theorem 3 (Closure Impossibility of Universal Extinction Certification).**
    Let `P0` be a class of non-extinctive laws, `level : P0 → Q` be the Type-I
    error of a test `φ` on `P0`, and `power : Q` be its power at `P* ∈ P1`.
    If:
      (1) Uniform level control: `∀ q, Q.le (level q) α`, and
      (2) Cylinder-TV closure: `∀ δ > 0, ∃ q, Q.le power (Q.add (level q) δ)`,
    then `Q.le power α` (no uniformly valid test has nontrivial power). -/
theorem theorem3_closure_impossibility
    {P0 : Type} (level : P0 → Q) (power α : Q)
    (h_level : ∀ q : P0, Q.le (level q) α)
    (h_closure : ∀ δ : Q, Q.lt Q.zero δ → ∃ q : P0, Q.le power (Q.add (level q) δ)) :
    Q.le power α := by
  apply Q.le_of_forall_pos_add_le
  intro δ hδ
  obtain ⟨q, hq⟩ := h_closure δ hδ
  exact Q.le_trans hq (Q.add_le_add_right (h_level q))

-- ============================================================================
-- Theorem 2A: Exact Zero-TV Delayed-Branching Markov Chains
-- ============================================================================

/-- Iterate a deterministic transition map `f` for `t` steps starting from `s`. -/
def iterStep (f : Nat → Nat) : Nat → Nat → Nat
  | 0, s     => s
  | t + 1, s => iterStep f t (f s)

/-- Extinctive chain `f0` on `{0, ..., T+2}`: steps `1 → 2 → ... → T+1 → 0` (absorbing extinction). -/
def chainExt (T : Nat) (s : Nat) : Nat :=
  if 1 ≤ s ∧ s ≤ T then s + 1
  else if s = T + 1 then 0
  else s

/-- Escaping chain `f1` on `{0, ..., T+2}`: steps `1 → 2 → ... → T+1 → T+2` (absorbing escape). -/
def chainEsc (T : Nat) (s : Nat) : Nat :=
  if 1 ≤ s ∧ s ≤ T then s + 1
  else if s = T + 1 then T + 2
  else s

theorem chainExt_eq_add_one {T k : Nat} (hk1 : 1 ≤ k) (hk2 : k ≤ T) :
    chainExt T k = k + 1 := by
  unfold chainExt
  simp [hk1, hk2]

theorem chainEsc_eq_add_one {T k : Nat} (hk1 : 1 ≤ k) (hk2 : k ≤ T) :
    chainEsc T k = k + 1 := by
  unfold chainEsc
  simp [hk1, hk2]

theorem iter_chainExt_prefix (T : Nat) :
    ∀ t k : Nat, 1 ≤ k → k + t ≤ T + 1 → iterStep (chainExt T) t k = k + t := by
  intro t
  induction t with
  | zero =>
    intro k _ _
    simp [iterStep]
  | succ t ih =>
    intro k hk1 hkt
    simp only [iterStep]
    have hkT : k ≤ T := by omega
    rw [chainExt_eq_add_one hk1 hkT]
    have := ih (k + 1) (by omega) (by omega)
    omega

theorem iter_chainEsc_prefix (T : Nat) :
    ∀ t k : Nat, 1 ≤ k → k + t ≤ T + 1 → iterStep (chainEsc T) t k = k + t := by
  intro t
  induction t with
  | zero =>
    intro k _ _
    simp [iterStep]
  | succ t ih =>
    intro k hk1 hkt
    simp only [iterStep]
    have hkT : k ≤ T := by omega
    rw [chainEsc_eq_add_one hk1 hkT]
    have := ih (k + 1) (by omega) (by omega)
    omega

theorem iterStep_add (f : Nat → Nat) (a b s : Nat) :
    iterStep f (a + b) s = iterStep f b (iterStep f a s) := by
  induction a generalizing s with
  | zero =>
    simp [iterStep]
  | succ a ih =>
    have : a + 1 + b = (a + b) + 1 := by omega
    rw [this, iterStep, iterStep, ih (f s)]

/-- **Theorem 2A (Part 1 — Exact Prefix Indistinguishability):**
    For all `t ≤ T`, both chains occupy the exact same state (`d_TV = 0`). -/
theorem theorem2A_exact_prefix_match (T t : Nat) (ht : t ≤ T) :
    iterStep (chainExt T) t 1 = iterStep (chainEsc T) t 1 := by
  rw [iter_chainExt_prefix T t 1 (by omega) (by omega)]
  rw [iter_chainEsc_prefix T t 1 (by omega) (by omega)]

/-- **Theorem 2A (Part 2 — Certain Extinction of `chainExt` at `t = T + 1`):** -/
theorem theorem2A_chainExt_extinct (T : Nat) :
    iterStep (chainExt T) (T + 1) 1 = 0 := by
  rw [iterStep_add (chainExt T) T 1 1]
  rw [iter_chainExt_prefix T T 1 (by omega) (by omega)]
  simp [iterStep, chainExt]
  split
  · omega
  · split <;> omega

/-- **Theorem 2A (Part 3 — Eternal Escape of `chainEsc` for all `t ≥ 0`):** -/
theorem theorem2A_chainEsc_never_extinct (T t : Nat) :
    iterStep (chainEsc T) t 1 ≠ 0 := by
  have hpos : ∀ s : Nat, 1 ≤ s → 1 ≤ chainEsc T s := by
    intro s hs
    unfold chainEsc
    split
    · omega
    · split <;> omega
  have hgen : ∀ n s : Nat, 1 ≤ s → 1 ≤ iterStep (chainEsc T) n s := by
    intro n
    induction n with
    | zero => intro s hs; simpa [iterStep] using hs
    | succ n ih =>
      intro s hs
      simp only [iterStep]
      exact ih (chainEsc T s) (hpos s hs)
  have := hgen t 1 (by omega)
  omega

-- ============================================================================
-- Theorem 4: Model-Misspecification ε-Perturbation Collapse Bound
-- ============================================================================

/-- **Theorem 4 (Exact Collapse Inequality in Cross-Multiplied Exact Integer Form):**
    For any positive extinction rate `μ = m / d > 0` and per-step contamination
    `ε = e / d ∈ (0, 1)` (i.e., `0 < e < d`), the perturbed extinction probability
    `((d - e) * m) / ((d - e) * m + e * d)` is bounded above by `m / (m + e)`:
    equivalently `((d - e) * m) * (m + e) ≤ m * ((d - e) * m + e * d)`. -/
theorem theorem4_collapse_bound {m e d : Int}
    (hm : 0 < m) (he0 : 0 < e) (_hed : e < d) :
    ((d - e) * m) * (m + e) ≤ m * ((d - e) * m + e * d) := by
  have hme : 0 < m * e := Int.mul_pos hm he0
  have hde : d - e ≤ d := by omega
  have hstep : (d - e) * (m * e) ≤ d * (m * e) :=
    Int.mul_le_mul_of_nonneg_right hde (Int.le_of_lt hme)
  grind

-- ============================================================================
-- Theorem 5: Positive Separation Monotonicity (Sufficiency Core)
-- ============================================================================

theorem Q.mul_le_mul_nonneg {a b c d : Q}
    (ha : Q.le Q.zero a) (hc : Q.le Q.zero c)
    (hab : Q.le a b) (hcd : Q.le c d) :
    Q.le (Q.mul a c) (Q.mul b d) := by
  unfold Q.le Q.zero Q.mul at *
  have ha0 : 0 ≤ a.num := by simp at ha; exact ha
  have hc0 : 0 ≤ c.num := by simp at hc; exact hc
  have hd_pos : (0 : Int) < (d.den : Int) := by have := d.den_pos; omega
  have hb_pos : (0 : Int) < (b.den : Int) := by have := b.den_pos; omega
  have ha_pos : (0 : Int) < (a.den : Int) := by have := a.den_pos; omega
  have hc_pos : (0 : Int) < (c.den : Int) := by have := c.den_pos; omega
  have hb0 : 0 ≤ b.num := by
    have h1 : 0 ≤ a.num * (b.den : Int) := Int.mul_nonneg ha0 (Int.le_of_lt hb_pos)
    have h2 : 0 ≤ b.num * (a.den : Int) := Int.le_trans h1 hab
    exact Int.nonneg_of_mul_nonneg_left h2 ha_pos
  have h1 : a.num * b.den * (c.num * d.den) ≤ b.num * a.den * (c.num * d.den) :=
    Int.mul_le_mul_of_nonneg_right hab (Int.mul_nonneg hc0 (Int.le_of_lt hd_pos))
  have h2 : b.num * a.den * (c.num * d.den) ≤ b.num * a.den * (d.num * c.den) :=
    Int.mul_le_mul_of_nonneg_left hcd (Int.mul_nonneg hb0 (Int.le_of_lt ha_pos))
  have hcast1 : ((b.den * d.den : Nat) : Int) = (b.den : Int) * (d.den : Int) := Int.natCast_mul _ _
  have hcast2 : ((a.den * c.den : Nat) : Int) = (a.den : Int) * (c.den : Int) := Int.natCast_mul _ _
  rw [hcast1, hcast2]
  grind

theorem Q.pow_nonneg {a : Q} (ha : Q.le Q.zero a) : ∀ n : Nat, Q.le Q.zero (Q.pow a n) := by
  intro n
  induction n with
  | zero =>
    unfold Q.pow Q.le Q.zero Q.one
    decide
  | succ n ih =>
    unfold Q.pow
    unfold Q.le Q.zero Q.mul at *
    simp at ih ha ⊢
    exact Int.mul_nonneg ih ha

theorem Q.pow_le_pow {a b : Q} (ha : Q.le Q.zero a) (hab : Q.le a b) :
    ∀ n : Nat, Q.le (Q.pow a n) (Q.pow b n) := by
  intro n
  induction n with
  | zero =>
    unfold Q.pow Q.le Q.one
    decide
  | succ n ih =>
    unfold Q.pow
    exact Q.mul_le_mul_nonneg (Q.pow_nonneg ha n) ha ih hab

/-- **Theorem 5 (Positive Separation Type-I Error Control):**
    If every `Q ∈ P0` has escape probability `q ≥ ε_min` (with `q ≤ 1`)
    and `(1 - ε_min)^n ≤ α`, then `(1 - q)^n ≤ α`. -/
theorem theorem5_positive_separation_level {q ε_min α : Q} {n : Nat}
    (hq1 : Q.le q Q.one) (hsep : Q.le ε_min q)
    (hn : Q.le (Q.pow (Q.sub Q.one ε_min) n) α) :
    Q.le (Q.pow (Q.sub Q.one q) n) α := by
  have h0 : Q.le Q.zero (Q.sub Q.one q) := by
    unfold Q.le Q.zero Q.one Q.sub at *
    simp at hq1 ⊢
    omega
  have hle : Q.le (Q.sub Q.one q) (Q.sub Q.one ε_min) := by
    unfold Q.le Q.one Q.sub at *
    simp at hsep ⊢
    grind
  exact Q.le_trans (Q.pow_le_pow h0 hle n) hn

-- ============================================================================
-- Theorem 6: Uncountable Escape Set in 1D Random Walk on Z_{>= 0}
-- ============================================================================

/-- Explicit encoding `walkEncode : (Nat → Bool) → (Nat → Nat)` mapping every
    infinite binary sequence to a valid nearest-neighbor path on `Z_{>= 0}`
    starting at `1` that NEVER hits `0`. -/
def blockPos (b : Nat → Bool) : Nat → Nat
  | 0     => 1
  | m + 1 => if b m then blockPos b m else blockPos b m + 2

def walkEncode (b : Nat → Bool) (t : Nat) : Nat :=
  if t % 2 = 0 then blockPos b (t / 2)
  else blockPos b (t / 2) + 1

theorem blockPos_ge_one (b : Nat → Bool) : ∀ m : Nat, 1 ≤ blockPos b m := by
  intro m
  induction m with
  | zero => simp [blockPos]
  | succ m ih =>
    simp only [blockPos]
    split <;> omega

/-- **Theorem 6 (Part 1 — Every encoded path starts at 1 and never hits 0):** -/
theorem theorem6_walkEncode_escapes (b : Nat → Bool) (t : Nat) :
    1 ≤ walkEncode b t := by
  unfold walkEncode
  have h := blockPos_ge_one b (t / 2)
  split <;> omega

/-- **Theorem 6 (Part 2 — `walkEncode` is injective, hence `|Esc| ≥ 2^{ℵ₀}`):** -/
theorem theorem6_walkEncode_injective :
    ∀ b₁ b₂ : Nat → Bool, walkEncode b₁ = walkEncode b₂ → b₁ = b₂ := by
  intro b₁ b₂ heq
  funext m
  have h2m : walkEncode b₁ (2 * m) = walkEncode b₂ (2 * m) := congrFun heq (2 * m)
  have h2m2 : walkEncode b₁ (2 * (m + 1)) = walkEncode b₂ (2 * (m + 1)) := congrFun heq (2 * (m + 1))
  have hm : blockPos b₁ m = blockPos b₂ m := by
    simp only [walkEncode] at h2m
    have hmod : (2 * m) % 2 = 0 := by omega
    have hdiv : (2 * m) / 2 = m := by omega
    simpa [hmod, hdiv] using h2m
  have hm1 : blockPos b₁ (m + 1) = blockPos b₂ (m + 1) := by
    simp only [walkEncode] at h2m2
    have hmod : (2 * (m + 1)) % 2 = 0 := by omega
    have hdiv : (2 * (m + 1)) / 2 = m + 1 := by omega
    simpa [hmod, hdiv] using h2m2
  simp only [blockPos, hm] at hm1
  cases hb1 : b₁ m <;> cases hb2 : b₂ m
  · rfl
  · simp [hb1, hb2] at hm1
  · simp [hb1, hb2] at hm1
  · rfl

-- Axiom audit (verifies zero `sorryAx` and zero custom axioms)
#print axioms theorem3_closure_impossibility
#print axioms theorem2A_exact_prefix_match
#print axioms theorem2A_chainExt_extinct
#print axioms theorem2A_chainEsc_never_extinct
#print axioms theorem4_collapse_bound
#print axioms theorem5_positive_separation_level
#print axioms theorem6_walkEncode_escapes
#print axioms theorem6_walkEncode_injective

end UniversalExtinctionImpossibility
