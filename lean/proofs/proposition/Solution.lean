-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Matrix.LinPsiMap.Result

/-- The pinned result proves both comparisons at every spectral index. -/
theorem wishpool_solution : wishpool_target_prop := by
  intro n A X B hW j
  dsimp only
  intro hSum hMean
  have comparisons := D5.S3.Quantum.Matrix.LinPsiMap.result n A X B hW j
  constructor
  · simpa only [LinPsiExample36.psi, LinPsiExample36.singularValue,
      D5.S3.Quantum.Matrix.LinPsiMap.psi, _root_.singularValuesSorted,
      _root_.singularValues] using! comparisons.1
  · simpa only [LinPsiExample36.psi, LinPsiExample36.singularValue,
      LinPsiExample36.geometricMean, D5.S3.Quantum.Matrix.LinPsiMap.psi,
      _root_.singularValuesSorted, _root_.singularValues,
      D5.S3.Quantum.Matrix.LinGProperty.geometricMean,
      D5.S3.Quantum.Matrix.AlternativeMeanLinearization.gmInv] using! comparisons.2
