-- trureturing-ref: f756fd7a6fd9869b09ad875b9114a42b6a8d663d
import Target
import D5.S3.Combinatorics.Permutation.WirdaneCyclotomicRefutation

/-- The target unfolds to the conjecture refuted in the pinned development. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ WirdaneCyclotomic.claim
  exact WirdaneCyclotomic.result

