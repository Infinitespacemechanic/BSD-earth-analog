-- BSD Earth Analog, discrete model only. No BSD proof claimed.
import Mathlib.Data.Fin.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

def Clock := Fin 720
structure House where
  marked : Bool
  address : Clock
  deriving DecidableEq, Repr

def Center : Clock := 0
def lean : ℝ := Real.pi / 3 - 1
theorem residual_never_zero : lean > 0 := by
  have h : Real.pi > 3 := Real.pi_gt_three
  linarith

def freeHouses (hs : List House) : List House := hs.filter (·.marked)
def Rank (hs : List House) : Nat := (freeHouses hs).length
def loopLength (addr : Clock) : Nat := 720 / Nat.gcd addr.val 720
def returnsToCenter (h : House) : Nat := if h.marked then 1 else 0
def independentReturns (hs : List House) : Nat :=
  (freeHouses hs).foldl (fun acc h => acc + returnsToCenter h) 0
-- HOLE: equality by same filter, not derived from L-function
-- HOLE: marking rule, container, chord-and-tangent, clock lock
