import Mathlib

open Matrix Finset
open scoped BigOperators

def wishpool_target_prop : Prop :=
  let nonregular {W : Type} [Fintype W] [DecidableEq W] (G : SimpleGraph W)
      [DecidableRel G.Adj] : Prop :=
    ∃ u v, (∑ w, if G.Adj u w then (1 : ℕ) else 0) ≠
      ∑ w, if G.Adj v w then (1 : ℕ) else 0
  let clipped {W : Type} (p : W → ℝ) : W → ℝ := fun i => max (p i) 0
  let normalized {W : Type} [Fintype W] (p : W → ℝ) : W → ℝ :=
    fun i => clipped p i / ∑ j, clipped p j
  let entropyBits {W : Type} [Fintype W] (p : W → ℝ) : ℝ :=
    (∑ i, Real.negMulLog (p i)) / Real.log 2
  let spectralMinimum {W : Type} [Fintype W] (G : SimpleGraph W) [DecidableRel G.Adj] :
      ℝ := by
    classical
    by_cases h : Nonempty W
    · letI := h
      exact Finset.univ.inf' Finset.univ_nonempty (G.isHermitian_adjMatrix ℝ).eigenvalues
    · exact 0
  let graphAdj {W : Type} [Fintype W] (G : SimpleGraph W) [DecidableRel G.Adj] :
      Matrix W W ℝ := G.adjMatrix ℝ
  let graphDegrees {W : Type} [Fintype W] (G : SimpleGraph W) [DecidableRel G.Adj] :
      W → ℝ := graphAdj G *ᵥ (fun _ => 1)
  let graphGamma {W : Type} [Fintype W] [DecidableEq W] (G : SimpleGraph W)
      [DecidableRel G.Adj] (s : ℝ) : W → ℝ := by
    classical
    exact s • ((1 + s • graphAdj G)⁻¹ *ᵥ graphDegrees G)
  let graphEntropyBits {W : Type} [Fintype W] [DecidableEq W] (G : SimpleGraph W)
      [DecidableRel G.Adj] (s : ℝ) : ℝ :=
    entropyBits (normalized (graphGamma G s))
  ∀ (n : ℕ), 0 < n → ∀ (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
    G.Connected → nonregular G → ∀ σ τ : ℝ,
      0 < σ → σ < -1 / spectralMinimum G → 0 < τ → τ < -1 / spectralMinimum G →
      σ < τ → graphEntropyBits G τ ≤ graphEntropyBits G σ
