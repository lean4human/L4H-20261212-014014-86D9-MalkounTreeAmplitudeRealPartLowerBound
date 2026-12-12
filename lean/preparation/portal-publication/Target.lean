import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (n : ℕ) (T : SimpleGraph (Fin n)), T.Connected → T.IsAcyclic →
      ∀ x : Fin n → Fin 3 → ℝ, (∀ i j, T.Adj i j → x i ≠ x j) →
        let DirectedEdge := {e : Fin n × Fin n // T.Adj e.1 e.2}
        let reverse : DirectedEdge → DirectedEdge := fun e =>
          ⟨(e.val.2, e.val.1), SimpleGraph.Adj.symm e.property⟩
        let direction : DirectedEdge → Fin 3 → ℝ := fun e =>
          let d : Fin 3 → ℝ := fun k => x e.val.2 k - x e.val.1 k
          let length := Real.sqrt (d 0 ^ 2 + d 1 ^ 2 + d 2 ^ 2)
          fun k => d k / length
        let isUnitSpinor : (Fin 3 → ℝ) → (ℂ × ℂ) → Prop := fun v ψ =>
          let a : ℂ := v 0
          let b : ℂ := v 1
          let c : ℂ := v 2
          Complex.normSq ψ.1 + Complex.normSq ψ.2 = 1 ∧
            c * ψ.1 + (a - Complex.I * b) * ψ.2 = ψ.1 ∧
            (a + Complex.I * b) * ψ.1 - c * ψ.2 = ψ.2
        let omega : (ℂ × ℂ) → (ℂ × ℂ) → ℂ :=
          fun u v => u.1 * v.2 - u.2 * v.1
        let orientedEdges : Finset DirectedEdge :=
          Finset.univ.filter fun e => e.val.1 < e.val.2
        let sourcePermutations : Finset (Equiv.Perm DirectedEdge) :=
          Finset.univ.filter fun σ =>
            ∀ e : DirectedEdge, (σ e).val.1 = e.val.1
        ∀ ψ : DirectedEdge → ℂ × ℂ,
          (∀ e, isUnitSpinor (direction e) (ψ e)) →
            let numerator := sourcePermutations.sum fun σ =>
              orientedEdges.prod fun e => omega (ψ (σ e)) (ψ (σ (reverse e)))
            let denominator := orientedEdges.prod fun e => omega (ψ e) (ψ (reverse e))
            1 ≤ (numerator / denominator).re
