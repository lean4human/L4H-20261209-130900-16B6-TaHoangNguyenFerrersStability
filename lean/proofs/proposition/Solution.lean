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

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro k rowLength hrow hpos
  obtain ⟨_, _, _, _, _, _, _, _, _, hstability, _, _⟩ :=
    FerrersResultant.result k rowLength hrow hpos
  simpa only [ferrersIndependencePolynomial_eq] using hstability
