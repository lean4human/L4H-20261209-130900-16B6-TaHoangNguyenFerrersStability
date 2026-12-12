import Mathlib.Analysis.Complex.Basic
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.RingTheory.Polynomial.Resultant.Basic

open Polynomial
open scoped BigOperators

/-- The Ferrers graph with zero-based row and column indices. -/
def FerrersStability.graph {n : ℕ} (m : ℕ) (rowLength : Fin n → ℕ) :
    SimpleGraph (Fin n ⊕ Fin m) where
  Adj
    | .inl i, .inr j => j.val < rowLength i
    | .inr j, .inl i => j.val < rowLength i
    | _, _ => False
  symm := ⟨by
    intro a b
    cases a <;> cases b <;> exact id⟩
  loopless := ⟨by
    intro a
    cases a <;> exact id⟩

def FerrersStability.decidableAdj {n m : ℕ} (rowLength : Fin n → ℕ) :
    DecidableRel (FerrersStability.graph m rowLength).Adj := by
  intro a b
  cases a <;> cases b <;> dsimp [FerrersStability.graph] <;> infer_instance

/-- One monomial for each independent subset of the full vertex set. -/
noncomputable def FerrersStability.independencePolynomial {n : ℕ} (m : ℕ)
    (rowLength : Fin n → ℕ) : Polynomial ℤ := by
  classical
  let subsets := (Finset.univ : Finset (Fin n ⊕ Fin m)).powerset
  let independentSubsets := subsets.filter fun (s : Finset (Fin n ⊕ Fin m)) =>
    (FerrersStability.graph m rowLength).IsIndepSet (↑s : Set (Fin n ⊕ Fin m))
  exact Finset.sum independentSubsets fun s => (X : Polynomial ℤ) ^ s.card

/-- Number of free vertices when the least selected row is i. -/
def FerrersStability.rowExponent {n : ℕ} (m : ℕ) (rowLength : Fin n → ℕ) (i : Fin n) : ℕ :=
  n - 1 - i.val + (m - rowLength i)

/-- The integer polynomial computed from the partition by Lemma 3.2. -/
noncomputable def FerrersStability.partitionPolynomial {n : ℕ} (m : ℕ)
    (rowLength : Fin n → ℕ) : Polynomial ℤ :=
  (1 + X) ^ m + X * ∑ i, (1 + X) ^ FerrersStability.rowExponent m rowLength i

/-- Maximum independent-set size among the column-only and least-row cases. -/
def FerrersStability.degreeBound {n : ℕ} (m : ℕ) (rowLength : Fin n → ℕ) : ℕ :=
  max m (Finset.univ.sup fun i => FerrersStability.rowExponent m rowLength i + 1)

/-- The Sylvester resultant in Y of p(Y) and p(T - Y), with coefficients in ℤ[T]. -/
noncomputable def FerrersStability.sumResultant (p : Polynomial ℤ) : Polynomial ℤ :=
  let lifted := p.map (C : ℤ →+* Polynomial ℤ)
  let shifted := lifted.comp (C (X : Polynomial ℤ) - X)
  lifted.resultant shifted p.natDegree p.natDegree

/-- Ta–Hoang–Nguyen, arXiv:2611.26962v1, Question 4.1. -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (rowLength : Fin (k + 1) → ℕ),
    Antitone rowLength → (∀ i, 0 < rowLength i) →
    let m := rowLength 0
    let p := FerrersStability.independencePolynomial m rowLength
    let d := FerrersStability.degreeBound m rowLength
    let r := FerrersStability.sumResultant (FerrersStability.partitionPolynomial m rowLength)
    (∀ z : ℂ, p.eval₂ (Int.castRingHom ℂ) z = 0 → z.re ≤ 0) ↔
      ∀ j : Fin (d ^ 2 + 1), 0 ≤ r.coeff j.val
