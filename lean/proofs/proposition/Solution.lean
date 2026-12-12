-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.Analysis.GazeauNormalRealization

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  obtain ⟨H, norm, innerProduct, complete, e, T, hgraph, hdense, hclosed, hAdjoint⟩ := h
  letI : NormedAddCommGroup H := norm
  letI : InnerProductSpace ℂ H := innerProduct
  letI : CompleteSpace H := complete
  exact D5.S3.Quantum.Analysis.GazeauNormalRealization.result H e
    ⟨T, hgraph, hdense, hclosed, hAdjoint⟩
