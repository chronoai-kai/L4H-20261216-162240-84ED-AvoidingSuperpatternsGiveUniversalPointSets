import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Convex.Segment
import Mathlib.Combinatorics.SimpleGraph.Basic

abbrev Pt45 := EuclideanSpace ℝ (Fin 2)

def Drawing45 {n : ℕ} (G : SimpleGraph (Fin n)) (p : Fin n → Pt45) : Prop :=
  Function.Injective p ∧
    ∀ u v x y, G.Adj u v → G.Adj x y → s(u,v) ≠ s(x,y) →
      segment ℝ (p u) (p v) ∩ segment ℝ (p x) (p y) ⊆
        p '' (({u,v} : Set (Fin n)) ∩ {x,y})

def Strict45 {n : ℕ} (G : SimpleGraph (Fin n)) (p : Fin n → Pt45) : Prop :=
  Drawing45 G p ∧ ∀ u v, G.Adj u v → ∀ w, p w ∈ segment ℝ (p u) (p v) → w = u ∨ w = v

def planar45 {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∃ p, Strict45 G p

def universal45 (n : ℕ) (P : Finset Pt45) : Prop :=
  ∀ G : SimpleGraph (Fin n), planar45 G →
    ∃ p, Strict45 G p ∧ ∀ i, p i ∈ P

def avoids45 {n : ℕ} (π : Equiv.Perm (Fin n)) : Prop :=
  ∀ i j k, i < j → j < k → ¬ (π j < π i ∧ π i < π k)

def super45 (k : ℕ) {m : ℕ} (σ : Equiv.Perm (Fin m)) : Prop :=
  ∀ π : Equiv.Perm (Fin k), avoids45 π →
    ∃ f : Fin k → Fin m, StrictMono f ∧ ∀ i j, π i < π j ↔ σ (f i) < σ (f j)

def wishpool_target_prop : Prop :=
  ∀ n m : ℕ, 3 ≤ n → ∀ σ : Equiv.Perm (Fin m), super45 (n-3) σ →
    ∃ P : Finset Pt45, P.card = m + 3 ∧ universal45 n P