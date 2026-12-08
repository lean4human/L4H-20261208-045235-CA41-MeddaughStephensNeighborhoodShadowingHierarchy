import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Data.Finset.Card
import Mathlib.Logic.Function.Iterate

open Function

/-- Neighborhood shadowing with one finite set of starting points. -/
def HasNeighborhoodShadowing {X : Type} [MetricSpace X]
    (N : ℕ) (f : X → X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
    ∀ x : ℕ → X, (∀ i : ℕ, dist (f (x i)) (x (i + 1)) < δ) →
      ∃ A : Finset X, A.Nonempty ∧ A.card ≤ N ∧
        Metric.diam (A : Set X) < ε ∧
        ∀ i : ℕ, Metric.infDist (x i) (f^[i] '' (A : Set X)) < ε

/-- The proposed classification: every positive finite level is strict. -/
def wishpool_target_prop : Prop :=
  ∀ N : ℕ, 1 ≤ N →
    ∃ (X : Type) (metric : MetricSpace X),
      letI : MetricSpace X := metric
      CompactSpace X ∧ ∃ f : X → X, Continuous f ∧
        HasNeighborhoodShadowing (N + 1) f ∧ ¬ HasNeighborhoodShadowing N f
