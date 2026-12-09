import Mathlib

/-- Count actual connected subgraphs containing v, with their vertex and edge sets. -/
noncomputable def PandeyPatraSubgraphCore.subgraphNumber {V : Type}
    (G : SimpleGraph V) (v : V) : ℕ :=
  Nat.card {H : G.Subgraph // H.Connected ∧ ({v} : Set V) ⊆ H.verts}

/-- The full set of vertices attaining the maximum subgraph number. -/
def PandeyPatraSubgraphCore.subgraphCore {V : Type} (G : SimpleGraph V) : Set V :=
  {v | ∀ w, PandeyPatraSubgraphCore.subgraphNumber G w ≤
    PandeyPatraSubgraphCore.subgraphNumber G v}

/-- Connected, with no vertex whose deletion disconnects the remaining vertices. -/
def PandeyPatraSubgraphCore.NoCut {V : Type} {G : SimpleGraph V}
    (H : G.Subgraph) : Prop :=
  H.Connected ∧ ∀ z : V, (H.induce (H.verts ∩ ({z}ᶜ : Set V))).Preconnected

/-- A block is maximal under inclusion among connected subgraphs without cut vertices. -/
def PandeyPatraSubgraphCore.NativeBlock {V : Type} {G : SimpleGraph V}
    (H : G.Subgraph) : Prop :=
  Maximal PandeyPatraSubgraphCore.NoCut H

/-- Pandey–Patra, Conjecture 3.25. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Finite V] (G : SimpleGraph V), G.Connected →
    ∃ B : G.Subgraph, PandeyPatraSubgraphCore.NativeBlock B ∧
      PandeyPatraSubgraphCore.subgraphCore G ⊆ B.verts
