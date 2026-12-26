import Omni.Private

/-!
# Omni.Contract — the proof ABI

The estate's statement/proof separation (REQ-003): a downstream consumer
imports `Omni` and depends on the THEOREM STATEMENTS here — their types —
never on the proofs.

Rules:

- Statements in this module are the public interface; changing one is a
  BREAKING change (major bump).
- Proofs live in `Omni.Private` and may be rewritten, renamed, or
  restructured freely (patch-level, invisible to consumers).
- New guarantees are added here as new theorems (minor bump), proven
  however is convenient in `Omni.Private`.
- The kernel checks every proof on every build, so a guarantee cannot
  silently rot — the ABI is exactly as strong as its last green build.
-/

namespace Omni.Contract

/-- REQ-003: inside the bounds, `clamp` is exactly the nested min/max.
This statement is the interface; the proof behind it is not. -/
theorem clamp_eq_nested_minmax (lo hi x : Nat) (h : lo ≤ hi) :
    Omni.clamp lo hi x = max lo (min hi x) :=
  Omni.Private.clamp_in_bounds lo hi x h

/-- REQ-003: above the bounds, `clamp` returns `lo` — the documented
degenerate behavior, promoted to a load-bearing guarantee. -/
theorem clamp_eq_lo_when_above (lo hi x : Nat) (h : lo > hi) :
    Omni.clamp lo hi x = lo :=
  Omni.Private.clamp_above lo hi x h

end Omni.Contract
