import Mathlib.Analysis.InnerProductSpace.SingularValues
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix

open Filter
open scoped BigOperators Topology

/-- The sum of the largest `k` singular values of the real adjacency matrix. -/
noncomputable def nikiforovGraphKyFan (k : ℕ) {n : ℕ} (G : SimpleGraph (Fin n)) : ℝ := by
  letI : DecidableRel G.Adj := Classical.decRel _
  exact ∑ i : Fin k, (Matrix.toEuclideanLin (G.adjMatrix ℝ)).singularValues (i : ℕ)

/-- The maximum of the Ky Fan `k`-norm over all simple graphs on `Fin n`. -/
noncomputable def nikiforovXi (k n : ℕ) : ℝ :=
  Finset.sup' Finset.univ Finset.univ_nonempty
    (fun G : SimpleGraph (Fin n) => nikiforovGraphKyFan k G)

/-- Conjecture 4.7 of Nikiforov's "Extrema of graph eigenvalues". -/
def wishpool_target_prop : Prop :=
  Set.Infinite {k : ℕ | 1 ≤ k ∧ ∃ L : ℝ,
    Tendsto (fun n : ℕ => nikiforovXi k n / (n : ℝ)) atTop (𝓝 L) ∧
      L < (1 + Real.sqrt (k : ℝ)) / 2}
