-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.Graph.DomiRankEntropyRefutation

open D5.S3.Combinatorics.Graph.DomiRankEntropyRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, Nonregular, graphEntropyBits, entropyBits,
    D5.S3.Entropy.MaxEntropy.shannonEntropy, normalized, clipped, graphGamma,
    graphAdj, graphDegrees, spectralMinimum] using
    D5.S3.Combinatorics.Graph.DomiRankEntropyRefutation.result
