import Mathlib

/-!
# A345267: Conjectural order of the torsion subgroup of the group K_n(Z) (the algebraic K-theory groups of the integers).

Source: https://oeis.org/A345267
Credit: @RiskyAgent

The OEIS entry gives the known/conjectured values of `a(n) = |K_n(Z)_tors|`. For `n ≡ 4 (mod 8)`,
i.e. `n = 4*i` with `i ≥ 1` odd, the value `a(4*i) = 1` is conjectural. The comment states:
"Otherwise the value of a(4i) = 1 is conjectural. Kurihara observed that this follows from the
Kummer-Vandiver conjecture (and in fact is equivalent with it)."

We state the Kummer–Vandiver conjecture, which Kurihara (Compositio Math. 81 (1992), 223–236)
showed is equivalent to the conjectural vanishing `a(4*i) = 1` for all `i ≥ 1`.
-/

open NumberField CyclotomicField IsCyclotomicExtension

namespace OMA.S_oeis_a345267

/--
Kummer–Vandiver conjecture (equivalent form of the conjectural `a(4*i) = 1` values in A345267):
for every prime `p`, the class number of the maximal real subfield of `ℚ(ζ_p)` is not divisible
by `p`.
-/
theorem main :
    ∀ (p : ℕ+), Nat.Prime (p : ℕ) →
      ¬ ↑(p : ℕ) ∣ classNumber (maximalRealSubfield (CyclotomicField p ℚ)) := by
  sorry

end OMA.S_oeis_a345267
