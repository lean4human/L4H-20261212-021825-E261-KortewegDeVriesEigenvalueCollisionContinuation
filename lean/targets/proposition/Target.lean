import Mathlib

open Set Filter
open scoped Topology

def wishpool_target_prop : Prop :=
  ∀ c : Polynomial ℝ, c.Monic → c.natDegree = 5 →
    (∃ roots : Fin 5 → ℝ, Function.Injective roots ∧ ∀ i, c.eval (roots i) = 0) →
    let c₁ := c.derivative
    let c₂ := c₁.derivative
    let c₃ := c₂.derivative
    let c₄ := c₃.derivative
    let c₅ := c₄.derivative
    let G := fun x y : ℝ => c₁.eval x + c₃.eval x * y / 6 + c₅.eval x * y^2 / 120
    let C := fun x y : ℝ => c.eval x + c₂.eval x * y / 2 + c₄.eval x * y^2 / 24
    let Phase := ℝ × ℝ × ℝ × ℝ
    let toFlat : Phase → Phase := fun (w, z, p, q) =>
      let x := -w / 2
      (x, x^2 - z, p - x * q, q)
    let toOriginal : Phase → Phase := fun (x, y, s, v) =>
      (-2 * x, x^2 - y, s + x * v, v)
    let H : Phase → ℝ := fun (w, z, p, q) =>
      p * q + w * q^2 / 2 + G (-w / 2) ((w / 2)^2 - z)
    let F : Phase → ℝ := fun (w, z, p, q) =>
      (-p^2 - 2 * w * p * q + (z - w^2) * q^2) / 2 -
        (C (-w / 2) ((w / 2)^2 - z) - (-w / 2) * G (-w / 2) ((w / 2)^2 - z))
    let originalField : Phase → Phase := fun (w, z, p, q) =>
      (q, p + w * q, -deriv (fun a => H (a, z, p, q)) w,
        -deriv (fun b => H (w, b, p, q)) z)
    let flatField : Phase → Phase := fun (x, y, s, v) =>
      (-v / 2, -s, deriv (fun a => G a y) x / 2, deriv (fun b => G x b) y)
    let solves := fun (field : Phase → Phase) (σ : ℝ) (γ : ℝ → Phase) (U : Set ℝ) =>
      ∀ t ∈ U, HasDerivAt γ (σ • field (γ t)) t
    let height : Phase → ℝ := fun p => p.2.1
    let center : Phase → ℝ := fun p => p.1
    let leading := fun (γ : ℝ → Phase) (n : ℕ) (k : ℝ) =>
      Tendsto (fun t => height (γ t) / t^n) (𝓝[≠] (0 : ℝ)) (𝓝 k)
    let contact := fun (p : Phase) (γ : ℝ → Phase) =>
      let (x, _, s, v) := p
      (s ≠ 0 → leading γ 1 (-s)) ∧
      (s = 0 → c₂.eval x ≠ 0 → leading γ 2 (-c₂.eval x / 4)) ∧
      (s = 0 → c₂.eval x = 0 → c₃.eval x ≠ 0 → v ≠ 0 →
        leading γ 3 (c₃.eval x * v / 24)) ∧
      (s = 0 → c₂.eval x = 0 → c₃.eval x ≠ 0 → v = 0 →
        leading γ 4 ((c₃.eval x)^2 / 576)) ∧
      (s = 0 → c₂.eval x = 0 → c₃.eval x = 0 → c₄.eval x ≠ 0 → v ≠ 0 →
        leading γ 4 (-c₄.eval x * v^2 / 192)) ∧
      (s = 0 → c₂.eval x = 0 → c₃.eval x = 0 → c₄.eval x = 0 → v ≠ 0 →
        leading γ 5 (c₅.eval x * v^3 / 1920)) ∧
      (s = 0 → c₂.eval x = 0 → c₃.eval x = 0 → v = 0 →
        ∀ᶠ t in 𝓝 (0 : ℝ), γ t = p)
    Continuous toFlat ∧ Continuous toOriginal ∧
    (∀ p, toOriginal (toFlat p) = p ∧ toFlat (toOriginal p) = p) ∧
    (∀ (σ : ℝ) (γ : ℝ → Phase) (U : Set ℝ), IsOpen U →
      (solves originalField σ γ U ↔ solves flatField σ (toFlat ∘ γ) U)) ∧
    ∀ E J : ℝ,
      let P := fun a : ℝ => a * E - J - c.eval a
      let fiber : Set Phase := {p | H p = E ∧ F p = J}
      let model : Set Phase := {p |
        let (x, y, s, v) := p
        s * v = E - G x y ∧ s^2 + y * v^2 = 2 * (x * E - J - C x y)}
      let admissible : Set ℝ := {a | 0 ≤ P a}
      let triangle := fun I : Set ℝ => {p : Phase | p ∈ model ∧ 0 < height p ∧
        center p + Real.sqrt (height p) ∈ I ∧ center p - Real.sqrt (height p) ∈ I}
      let diagonal := fun I : Set ℝ => {p : Phase | p ∈ model ∧ height p = 0 ∧ center p ∈ I}
      let nonreal : Set Phase := {p | p ∈ model ∧ height p < 0}
      let maximalInterval := fun I : Set ℝ => Convex ℝ I ∧ I ⊆ admissible ∧
        (∃ a ∈ I, ∃ b ∈ I, a < b) ∧
        ∀ K : Set ℝ, Convex ℝ K → I ⊆ K → K ⊆ admissible → K ⊆ I
      let localFlow := fun (σ : ℝ) (γ : ℝ → Phase) (T : ℝ) (p : Phase) =>
        γ T = p ∧ ∃ ε > 0, solves flatField σ γ (Ioo (T - ε) (T + ε)) ∧
          ∀ t ∈ Ioo (T - ε) (T + ε), γ t ∈ model
      (∀ p, p ∈ fiber ↔ toFlat p ∈ model) ∧
      (∀ p : Phase, height p = 0 →
        let (x, _, s, v) := p
        (p ∈ model ↔
          (s ≠ 0 ∧ s^2 = 2 * P x ∧ s * v = E - c₁.eval x) ∨
          (s = 0 ∧ P x = 0 ∧ E = c₁.eval x))) ∧
      (∀ p ∈ model, height p = 0 →
        (∃ γ, localFlow 1 γ 0 p) ∧
        ∀ γ, localFlow 1 γ 0 p →
          contact p γ ∧ ∀ η, localFlow 1 η 0 p → γ =ᶠ[𝓝 (0 : ℝ)] η) ∧
      ∀ I : Set ℝ, maximalInterval I →
        (closure (triangle I) ∩ {p | height p = 0} = diagonal I) ∧
        (∀ p ∈ diagonal I,
          let (x, _, s, v) := p
          (p ∈ closure nonreal ↔
            s ≠ 0 ∨
            (c₂.eval x < 0 ∧ v^2 = -c₂.eval x) ∨
            (c₂.eval x = 0 ∧ (c₃.eval x ≠ 0 ∨ c₄.eval x = 0 ∨ v = 0)))) ∧
        ∀ (σ T a δ : ℝ) (γ : ℝ → Phase), (σ = 1 ∨ σ = -1) → 0 < δ →
          solves flatField σ γ (Ioo (T - δ) T) →
          (∀ t ∈ Ioo (T - δ) T, γ t ∈ triangle I) →
          Tendsto (height ∘ γ) (𝓝[<] T) (𝓝 0) →
          Tendsto (center ∘ γ) (𝓝[<] T) (𝓝 a) →
          ∃ p ∈ diagonal I, ∃ η : ℝ → Phase,
            center p = a ∧ localFlow σ η T p ∧
            (γ =ᶠ[𝓝[<] T] η) ∧
            contact p (fun t => η (T + σ * t)) ∧
            ∀ q ζ, localFlow σ ζ T q → (γ =ᶠ[𝓝[<] T] ζ) →
              q = p ∧ η =ᶠ[𝓝 T] ζ
