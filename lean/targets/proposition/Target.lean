import Mathlib.Combinatorics.SimpleGraph.Matching
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Order.Lattice.Nat
import Mathlib.Tactic

/-- Label the root by 1 and the children of label v by 2v and 2v+1. -/
def SamadzadehPairedCoalition.perfectBinaryTree (h : ℕ) :
    SimpleGraph (Fin (2 ^ (h + 1) - 1)) :=
  SimpleGraph.fromRel fun x y =>
    y.val + 1 = 2 * (x.val + 1) ∨ y.val + 1 = 2 * (x.val + 1) + 1

/-- A dominating set that is the vertex set of a matching subgraph. -/
def SamadzadehPairedCoalition.IsPairedDominating {V : Type*}
    (G : SimpleGraph V) (S : Set V) : Prop :=
  (∀ v, v ∈ S ∨ ∃ w ∈ S, G.Adj v w) ∧
    ∃ M : G.Subgraph, M.verts = S ∧ M.IsMatching

/-- Disjoint sets form a coalition when only their union is paired dominating. -/
def SamadzadehPairedCoalition.IsPairedCoalition {V : Type*}
    (G : SimpleGraph V) (A B : Set V) : Prop :=
  Disjoint A B ∧ ¬ SamadzadehPairedCoalition.IsPairedDominating G A ∧
    ¬ SamadzadehPairedCoalition.IsPairedDominating G B ∧
    SamadzadehPairedCoalition.IsPairedDominating G (A ∪ B)

/-- Partition into nonempty blocks, each with another block as a coalition partner. -/
def SamadzadehPairedCoalition.IsPCPartition {V : Type*}
    (G : SimpleGraph V) (π : Finset (Set V)) : Prop :=
  (∀ A ∈ π, A.Nonempty) ∧ (π : Set (Set V)).PairwiseDisjoint id ∧
    (∀ v, ∃ A ∈ π, v ∈ A) ∧
    ∀ A ∈ π, ¬ SamadzadehPairedCoalition.IsPairedDominating G A ∧
      ∃ B ∈ π, B ≠ A ∧ SamadzadehPairedCoalition.IsPairedCoalition G A B

/-- The largest order of a paired coalition partition for a finite graph, or zero. -/
noncomputable def SamadzadehPairedCoalition.pcNumber {V : Type*} (G : SimpleGraph V) : ℕ :=
  sSup {k | ∃ π : Finset (Set V), SamadzadehPairedCoalition.IsPCPartition G π ∧ π.card = k}

/-- Conjecture 1 of Samadzadeh, Mojdeh and Nadimi. -/
def wishpool_target_prop : Prop :=
  ∀ h : ℕ, 1 ≤ h →
    SamadzadehPairedCoalition.pcNumber (SamadzadehPairedCoalition.perfectBinaryTree h) =
      if h = 2 then 5 else if Odd h then 3 else 0
