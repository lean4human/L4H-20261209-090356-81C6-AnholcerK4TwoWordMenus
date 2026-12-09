-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.FairDivision.AnholcerMenuRefutation

open D5.S3.Combinatorics.FairDivision

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  have claim_eq : wishpool_target_prop = AnholcerMenuRefutation.claim := by
    -- Compare the two recursive draft definitions by unfolding their bodies.
    rfl'
  rw [claim_eq]
  exact AnholcerMenuRefutation.result
