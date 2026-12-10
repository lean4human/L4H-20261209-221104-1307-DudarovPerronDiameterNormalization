-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.SpectralGraph.PerronDiameter.PrintedNormalization

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  rintro ⟨f, hf, hbound⟩
  apply D5.S3.Combinatorics.SpectralGraph.PerronDiameter.PrintedNormalization.result
  refine ⟨f, hf, ?_⟩
  intro V finiteVertices decidableVertices G hConnected _ r v hPerron
  exact @hbound V finiteVertices decidableVertices G hConnected r v hPerron
