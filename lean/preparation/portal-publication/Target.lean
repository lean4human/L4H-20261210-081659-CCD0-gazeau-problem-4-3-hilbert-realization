import Mathlib.Analysis.Distribution.SchwartzSpace.Deriv
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.InnerProductSpace.LinearPMap

open MeasureTheory SchwartzMap

universe u

noncomputable abbrev GazeauL2 := MeasureTheory.Lp ℂ 2 (volume : MeasureTheory.Measure ℝ)
abbrev GazeauSpace := GazeauL2 × GazeauL2
abbrev GazeauCore := 𝓢(ℝ, ℂ) × 𝓢(ℝ, ℂ)

noncomputable def gazeauEmbed (c : GazeauCore) : GazeauSpace :=
  (SchwartzMap.toLpCLM ℂ ℂ 2 volume c.1,
   SchwartzMap.toLpCLM ℂ ℂ 2 volume c.2)

noncomputable def gazeauExpression (c : GazeauCore) : GazeauCore :=
  (SchwartzMap.smulLeftCLM ℂ Complex.ofReal c.1 +
     Complex.I • SchwartzMap.derivCLM ℂ ℂ c.2,
   (-Complex.I) • SchwartzMap.derivCLM ℂ ℂ c.1 +
     SchwartzMap.smulLeftCLM ℂ Complex.ofReal c.2)

noncomputable def gazeauSourceGraph {H : Type*} [AddCommGroup H] [Module ℂ H]
    (e : GazeauSpace ≃ₗ[ℂ] H) : Set (H × H) :=
  Set.range (fun c : GazeauCore => (e (gazeauEmbed c), e (gazeauEmbed (gazeauExpression c))))

def wishpool_target_prop : Prop :=
  ∃ (H : Type u) (norm : NormedAddCommGroup H),
    letI := norm
    ∃ innerProduct : InnerProductSpace ℂ H,
      letI := innerProduct
      ∃ complete : CompleteSpace H,
        letI := complete
        ∃ (e : GazeauSpace ≃ₗ[ℂ] H) (T : H →ₗ.[ℂ] H),
          gazeauSourceGraph e ⊆ (T.graph : Set (H × H)) ∧
          Dense (T.domain : Set H) ∧ T.IsClosed ∧
          (T.adjoint = T ∨ T.adjoint = -T ∨
            ∀ x z : H,
              (∃ y : H, (x, y) ∈ T.graph ∧ (y, z) ∈ T.adjoint.graph) ↔
              (∃ y : H, (x, y) ∈ T.adjoint.graph ∧ (y, z) ∈ T.graph))
