-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.StatisticalMechanics.HardCore.FerrersResultant

open D5.S3.StatisticalMechanics.HardCore

private theorem ferrersIndependencePolynomial_eq {n m : ℕ} (rowLength : Fin n → ℕ) :
    FerrersStability.independencePolynomial m rowLength =
      IndependentPartitionDeletion.independencePolynomial
        (FerrersGraphCount.graph m rowLength) Finset.univ := by
  classical
  have graph_eq :
      FerrersStability.graph m rowLength = FerrersGraphCount.graph m rowLength := rfl
  unfold FerrersStability.independencePolynomial
    IndependentPartitionDeletion.independencePolynomial IndependentPartitionDeletion.partition
  apply Finset.sum_congr
  · apply Finset.ext
    intro s
    simp only [IndependentPartitionDeletion.configurations, Finset.mem_filter, graph_eq]
  · intro s _
    simp only [Finset.prod_const]

private theorem ferrersDegreeBound_eq {n : ℕ} (m : ℕ) (rowLength : Fin n → ℕ) :
    FerrersStability.degreeBound m rowLength = FerrersResultant.degreeBound m rowLength := by
  rfl

private theorem ferrersPartitionPolynomial_eq {n : ℕ} (m : ℕ) (rowLength : Fin n → ℕ) :
    FerrersStability.partitionPolynomial m rowLength =
      FerrersResultant.explicitPolynomial m rowLength := by
  rfl

private theorem ferrersSumResultant_eq (p : Polynomial ℤ) :
    FerrersStability.sumResultant p =
      D5.S3.Analytic.Polynomial.PairSumStability.sumResultant p := by
  rfl

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro k rowLength hrow hpos
  obtain ⟨_, _, _, _, _, _, _, _, _, hstability, _, _⟩ :=
    FerrersResultant.result k rowLength hrow hpos
  dsimp only
  rw [ferrersIndependencePolynomial_eq, ferrersDegreeBound_eq,
    ferrersPartitionPolynomial_eq, ferrersSumResultant_eq]
  exact hstability
