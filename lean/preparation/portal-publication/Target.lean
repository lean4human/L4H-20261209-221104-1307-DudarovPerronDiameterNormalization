import Mathlib

open Matrix Filter
open scoped BigOperators ENNReal Topology

/-- The real matrix of shortest-path distances on the vertices of the graph. -/
noncomputable def dudarovDistanceMatrix {V : Type} (G : SimpleGraph V) : Matrix V V ℝ :=
  fun i j => (G.dist i j : ℝ)

/-- A nonnegative Euclidean unit eigenvector at the distance matrix's spectral radius. -/
def dudarovIsUnitPerron {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (r : ℝ) (v : V → ℝ) : Prop :=
  0 ≤ r ∧ (∀ i, 0 ≤ v i) ∧ (∑ i, v i ^ 2) = 1 ∧
    dudarovDistanceMatrix G *ᵥ v = r • v ∧
    spectralRadius ℂ ((dudarovDistanceMatrix G).map (algebraMap ℝ ℂ)) = ENNReal.ofReal r

/-- The proposition in the unnumbered Problem on p. 6 of arXiv:2307.04740v1. -/
def wishpool_target_prop : Prop :=
  ∃ f : ℕ → ℝ, Tendsto f atTop (𝓝 0) ∧
    ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
      G.Connected → ∀ (r : ℝ) (v : V → ℝ), dudarovIsUnitPerron G r v →
        (1 + f G.diam) / Real.sqrt 2 ≤ (∑ i, v i) / (Fintype.card V : ℝ)
