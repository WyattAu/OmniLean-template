import Omni.Basic

/-!
# Omni.Private — implementation detail

Helper lemmas backing the public contract in `Omni.Contract`. Names and
proofs here are UNSTABLE ABI: they may be renamed, restructured, or
re-proven at will as long as `Omni.Contract` still compiles. Downstream
code must not import this module directly; it imports `Omni`, which
re-exports `Omni.Basic` and `Omni.Contract` only (REQ-003).
-/

namespace Omni.Private

/-- Inside the bounds, `clamp` is exactly the nested min/max. -/
theorem clamp_in_bounds (lo hi x : Nat) (h : lo ≤ hi) :
    clamp lo hi x = max lo (min hi x) := by
  simp [clamp, show ¬(lo > hi) from by omega]

/-- Above the bounds, `clamp` returns `lo`. -/
theorem clamp_above (lo hi x : Nat) (h : lo > hi) :
    clamp lo hi x = lo := by
  simp [clamp, h]

end Omni.Private
