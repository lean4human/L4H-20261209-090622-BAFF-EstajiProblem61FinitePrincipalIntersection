-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Arith.PrimeIdeals.EstajiProblem61Refutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro allOrders
  have positiveOne : 0 < (1 : ℕ) := Nat.zero_lt_succ 0
  exact D5.S3.Arith.PrimeIdeals.EstajiProblem61Refutation.result
    ⟨1, positiveOne, allOrders 1 positiveOne⟩
