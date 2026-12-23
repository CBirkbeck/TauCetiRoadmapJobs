Triage (claude) of REPORT-HypergeometricTermsAndCreativeTelescoping~2 at 2859b66
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `README.md` and `Suggested.lean` of the roadmap are unchanged
between `38f836c0405e` and `2859b66` (only `PROGRESS.md`, `STATUS.md` and `metadata.toml` differ).
The first bullet of "Conventions" in
`TauCetiRoadmap/HypergeometricTermsAndCreativeTelescoping/README.md`, and the matching paragraph of
the header of `TauCetiRoadmap/HypergeometricTermsAndCreativeTelescoping/Suggested.lean`, say that
`IsHypergeometricTerm`, `IsGosperSummable`, `HasShiftQuotients` and `IsHypergeometricTerm₂` carry
`[CharZero K]`. In Layer 4 of `Suggested.lean`, under `variable {K : Type*} [Field K]`, the pins are
`def HasShiftQuotients [CharZero K] (F : ℕ → ℤ → K) (u v : RatFunc₂ K) : Prop`,
`def IsHypergeometricTerm₂ [CharZero K] (F : ℕ → ℤ → K) : Prop` and
`theorem HasShiftQuotients.compat [CharZero K] ...`.

**Checked myself.**

- The body of the pinned `HasShiftQuotients` (four polynomials, `Q₁ ≠ 0`, `Q₂ ≠ 0`, two
  `IsRelPrime`, two equalities in `RatFunc₂ K`, the two cleared relations through `evalNK`) uses
  the field structure only. The `CharZero K` instance occurs neither in the value nor in the
  type. `IsHypergeometricTerm₂` uses it only to feed `HasShiftQuotients`.
- The pinned Batteries linter `unusedArguments` (`Batteries/Linter/Misc.lean`) reads the value of
  a `def` or a `theorem` and reports each argument that occurs neither in the value, nor in the
  result type, nor in the types of the other arguments. An unused `[CharZero K]` on a `def` is
  reported. The pull-request template of the pinned Tau Ceti says that CI runs this linter. I read
  the linter's source; I did not run it (this brief gives no Lean command), and the scratch-file
  run is the reporter's.
- `HasShiftQuotients.compat` is true without the characteristic, by hand. Take the witnesses
  `P₁, Q₁, P₂, Q₂`. Write `S₀₁`, `S₁₀` for the shifts of polynomials by `(0, 1)` and `(1, 0)`, and
  put `E = S₀₁P₁ · P₂ · Q₁ · S₁₀Q₂ − S₁₀P₂ · P₁ · S₀₁Q₁ · Q₂`. The relations at `(n, k)`,
  `(n, k + 1)` and `(n + 1, k)` give two expressions for
  `Q₁(n, k) Q₂(n, k) Q₁(n, k + 1) Q₂(n + 1, k) F(n + 1, k + 1)`, and their difference is
  `E(n, k) F(n, k) = 0` at every point; this is ring algebra over any commutative ring. If
  `E ≠ 0`, the density hypothesis gives a point with `F(n, k) ≠ 0` and `E(n, k) ≠ 0`, which
  contradicts it in a domain. So `E = 0`, and dividing by the nonzero `Q₁ · S₁₀Q₂` and `S₀₁Q₁ · Q₂`
  in `RatFunc₂ K` gives the identity. In characteristic `ℓ` the density hypothesis is
  unsatisfiable (take `D = n ^ ℓ − n`), so the statement holds vacuously there, consistently.
  With the linter reading theorem values too, the pinned `[CharZero K]` on `compat` is unused as
  soon as the definition stops consuming it.
- The degeneracy the convention guards against is a statement about the general definition, not
  a reason for the binder: in characteristic `ℓ` the pair `n ^ ℓ − n`, `k ^ ℓ − k` is relatively
  prime and vanishes on `ℕ × ℤ` (Frobenius fixes the prime field), so the relations read `0 = 0`.
  An instance the definition does not use excludes nothing.
- The triage of round 1 (`packages/HypergeometricTermsAndCreativeTelescoping/reports/REPORT-HypergeometricTermsAndCreativeTelescoping~1.md`)
  confirmed the same defect for `IsHypergeometricTerm` and already asked for `HasShiftQuotients`
  and `IsHypergeometricTerm₂` without `[CharZero K]` (its item 5). That item listed
  `HasShiftQuotients.compat` among the theorems that keep `[CharZero K]`; the proof above shows
  that this was wrong, and the correction below replaces it on that point. The roadmap has not
  yet been corrected, so the anchor still stands on main.

**Taken from the reporter and read in the linked pull request (as data).** Pull request 62754 of
`TauCetiProject/TauCeti` ("Merged by Bors") adds
`TauCeti/Combinatorics/Enumerative/HypergeometricTerm/Bivariate.lean`. I read its diff: under
`variable {K : Type*} [CommRing K] [IsDomain K]` it defines `TauCeti.HasShiftQuotients` and
`TauCeti.IsHypergeometricTerm₂` with the bodies of the pins, the unfolding lemmas
`hasShiftQuotients_iff` and `isHypergeometricTerm₂_iff`, and proves
`TauCeti.HasShiftQuotients.compat` with the pinned hypotheses and conclusion and no `CharZero`,
by the argument above (`by_contra` on `E`, `linear_combination` of the four relations). The
docstrings record the characteristic-`ℓ` degeneracy. Its examples file has the control `F = 0`,
`u = k`, `v = 1` for the density hypothesis.

**Why confirmed and not a permitted choice.** As in round 1: `Suggested.lean` is the acceptance
test against the pinned libraries, the pinned signatures are refused by the library's lint gate,
and the binder restricts nothing mathematically. The correction is also the more general
statement.

Nothing in the report or the pull request asked for an action outside this job.

## Correction

The statements stay; only the place of the characteristic hypothesis changes. Items 1 and 2
coincide with items 1 and 5 of the round 1 correction; item 3 amends it.

1. **Conventions, first bullet ("Fields and sequences") of `README.md`, and the matching header
   paragraph of `Suggested.lean`.** Restate: `IsHypergeometricTerm`, `IsGosperSummable`,
   `HasShiftQuotients` and `IsHypergeometricTerm₂` are defined over every field; characteristic
   `0` is a hypothesis of each theorem whose proof needs it. The notions are meant for
   characteristic `0`: in characteristic `ℓ > 0` the univariate predicates hold for every sequence
   (witness `X ^ ℓ − X`) and every `F` has shift quotients through the relatively prime pair
   `n ^ ℓ − n`, `k ^ ℓ − k`. Keep this explanation; it becomes a remark on the definitions.

2. **Layer 4, definition 4.2 (`HasShiftQuotients`, `IsHypergeometricTerm₂`), `Suggested.lean`
   and `README.md`.** Same bodies, with `[Field K]` only (no `[CharZero K]`). They are now
   `TauCeti.HasShiftQuotients` and `TauCeti.IsHypergeometricTerm₂`, stated there over an integral
   domain. The README remark of 4.2 that begins "In characteristic `0`" (finitely many common
   zeros of a reduced pair) stays as a remark. The Layer 4 negative control for `[CharZero K]`
   stays, reworded as a fact about the definition: in characteristic `ℓ` every `F` has shift
   quotients.

3. **Layer 4, 4.2, compatibility (`HasShiftQuotients.compat`), `Suggested.lean`.** Same
   hypotheses and conclusion, without `[CharZero K]`: the statement holds over every field (it
   is `TauCeti.HasShiftQuotients.compat`). The README item needs no change of wording, since it
   does not mention the characteristic.

4. **Other theorems that mention the two predicates.** `shiftRatio_add`, `shiftRatio_ne_zero`,
   the annihilator and telescoper theorems and `HasShiftQuotients.exists_telescoping` keep
   `[CharZero K]` where their proofs use it; I did not examine them here. One that turns out true
   over every field is stated without it, for the same linter reason.

No headline changes.
