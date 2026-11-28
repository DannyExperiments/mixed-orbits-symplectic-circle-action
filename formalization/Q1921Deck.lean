import Std

namespace PolarOrbit
/-- A primitive orbit circuit advances one sheet in the cyclic cover. -/
def endpoint (m : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => (endpoint m n + 1) % m

theorem endpoint_eq (m n : Nat) : endpoint m n = n % m := by
  induction n with
  | zero => simp [endpoint]
  | succ n ih =>
    simp only [endpoint, ih]
    rw [Nat.mod_add_mod]

theorem closes_iff (m n : Nat) : endpoint m n = 0 ↔ m ∣ n := by
  rw [endpoint_eq]
  exact Nat.dvd_iff_mod_eq_zero.symm

/-- If null powers lift closed and the full circuit is null, m is exactly the
least positive null power. These two topological inputs are proved in the paper. -/
theorem least_null_power (m : Nat) (hm : 0 < m) (nullPower : Nat → Prop)
    (lifts : ∀ k, nullPower k → endpoint m k = 0) (full : nullPower m) :
    (0 < m ∧ nullPower m) ∧ ∀ k, 0 < k → nullPower k → m ≤ k := by
  refine ⟨⟨hm, full⟩, ?_⟩
  intro k hk h
  exact Nat.le_of_dvd hk ((closes_iff m k).mp (lifts k h))
#print axioms closes_iff
#print axioms least_null_power
end PolarOrbit
