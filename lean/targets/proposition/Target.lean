import Mathlib

private def IsEdgeCliquePartition {V : Type} (G : SimpleGraph V)
    (parts : Finset (Finset V)) : Prop :=
  (∀ C ∈ parts, 2 ≤ C.card ∧ G.IsClique (C : Set V)) ∧
    ∀ u v : V, G.Adj u v →
      ∃! C : Finset V, C ∈ parts ∧ u ∈ C ∧ v ∈ C

private def IsEdgeTrianglePartition {V : Type} (G : SimpleGraph V)
    (parts : Finset (Finset V)) : Prop :=
  IsEdgeCliquePartition G parts ∧ ∀ C ∈ parts, C.card ≤ 3

def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, n * n < 4 * k → k ≤ n.choose 2 →
    ∀ G : SimpleGraph (Fin n), G.edgeSet.ncard = k → G.CliqueFree 4 →
      ∃ P : Finset (Finset (Fin n)), IsEdgeTrianglePartition G P ∧
        P.card + 2 * (k - n * n / 4) ≤ k
