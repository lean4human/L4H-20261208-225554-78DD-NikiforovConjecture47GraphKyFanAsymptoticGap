-- trureturing-ref: e1232e1d7d19b06c360ba2a2ced25cdf56be908e
import Target
import D5.S3.Combinatorics.Graph.KyFanGap.Result

open D5.S3.Combinatorics.Graph.KyFanGap

theorem wishpool_solution : wishpool_target_prop := by
  have h := result.sdiff (Set.finite_singleton (0 : ℕ))
  refine h.mono ?_
  intro k hk
  exact ⟨Nat.one_le_iff_ne_zero.mpr hk.2, hk.1⟩
