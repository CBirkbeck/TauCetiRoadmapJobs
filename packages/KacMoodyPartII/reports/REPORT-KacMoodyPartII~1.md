Triage (claude) of REPORT-KacMoodyPartII~1 at 3ab0b10
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/KacMoodyPartII/README.md`, Layer 0, section 0.2
("Scalar rings and the bar involution"), defines `A₀` as the valuation ring of `ℚ(v)` at `v = 0`
and `A_∞` as the valuation ring at `v = ∞`, both as subrings of `ℚ(v)` (the conventions section
says the same: `A₀ = {f ∈ ℚ(v) : f regular at 0}`, `A_∞ = {f : f regular at ∞}`), and then asks
to "Prove `A₀ ∩ A_∞ = ℚ`, `A ∩ A₀ = ℤ[v]`, `A_ℚ ∩ A₀ = ℚ[v]`". The anchor is therefore an
assertion about the two full valuation rings of `ℚ(v)`, with no Laurent-polynomial factor. The
anchor occurs once in the README (the text is unchanged between the commit the reporter read and
main). `TauCetiRoadmap/KacMoodyPartII/Suggested.lean` pins the definitions `A₀`
(`((Polynomial.idealX ℚ).valuation (RatFunc ℚ)).integer`) and `Ainf`
(`(RatFunc.inftyValuation ℚ).integer`), which agree with that reading, but pins no theorem about
their intersection; the error is in the README only.

**The statement is false (checked by hand).** Let `f = v/(1 + v²)`.

- At `v = 0`: the denominator `1 + v²` takes the value `1 ≠ 0`, so `f` has no pole and `f(0) = 0`;
  `f ∈ A₀`, indeed `f ∈ vA₀`.
- At `v = ∞`: the degree of the numerator is `1` and of the denominator `2`, so the valuation at
  infinity is `2 − 1 = 1 > 0`; equivalently `f = v⁻¹/(1 + v⁻²)` with `1 + v⁻²` a unit of `A_∞`.
  So `f ∈ v⁻¹A_∞ ⊂ A_∞`.
- `f` is not constant: `f(0) = 0` and `f(1) = 1/2`.

So `f ∈ (A₀ ∩ A_∞) ∖ ℚ`. In general `A₀ ∩ A_∞` consists of the fractions `p/q` in lowest terms
with `q(0) ≠ 0` and `deg p ≤ deg q`; it contains `1/(1 − v)` and `1/(1 + v²)`. It is a
semilocal principal ideal domain with fraction field `ℚ(v)`, not `ℚ`.

**The README contradicts itself.** The second check of the same section 0.2 states
`v/(1 + v²) = [2]⁻¹ ∈ vA₀ ∩ v⁻¹A_∞`. Since `vA₀ ⊂ A₀` and `v⁻¹A_∞ ⊂ A_∞`, that check exhibits a
non-constant element of `A₀ ∩ A_∞`. The check is correct; the item above it is not.

**What is true, and what the roadmap uses.** For a Laurent polynomial `p = Σ aₙvⁿ`: regular at
`0` forces `aₙ = 0` for `n < 0`, regular at `∞` forces `aₙ = 0` for `n > 0`, so
`A_ℚ ∩ A₀ ∩ A_∞ = ℚ` and `A ∩ A₀ ∩ A_∞ = ℤ`. Every later use in the README is of this
three-fold intersection:

- section 5.1, checks: `V_ℚ = A_ℚ`, `L₀ = A₀`, `L_∞ = A_∞` gives `E = ℚ`, and
  `E = A_ℚ ∩ A₀ ∩ vA_∞ = ℚ + ℚv` (both correct, both with `A_ℚ`);
- the global-basis item of the tensor-product section, which writes
  "`A_ℚ ∩ A₀ ∩ A_∞ = ℚ` (0.2)", citing 0.2 for a statement 0.2 does not contain as written.

No statement of the roadmap depends on the two-fold intersection being `ℚ`, so the correction
changes one item of 0.2 and nothing downstream. The balanced-triple definition (Kashiwara 1993,
Definition 2.1.2, as cited in 5.1) has `E = V_ℚ ∩ L₀ ∩ L_∞`, which for the rank-one example is the
three-fold intersection. I did not open Kashiwara's paper for this triage; the verdict does not
rest on it.

**Declarations read in the pinned Tau Ceti** (`TauCeti/FieldTheory/RatFunc/LaurentRegular.lean`,
present at the pin, no `sorry`):

- `TauCeti.range_algebraMap_lt_regularSubring_zero_inf_integers_infty`: for a field `K`,
  `(algebraMap K (RatFunc K)).range < regularSubring (0 : K) ⊓ (Place.infty K).integers.toSubring`,
  proved with the witness `X/(1 + X²)`. This is the strict inclusion `K ⊊ A₀ ∩ A_∞`.
- `TauCeti.range_laurentToRatFunc_comp_mapRingHom_inf_regularSubring_inf_integers_infty`: for
  `φ : R →+* K`, the Laurent polynomials with coefficients from `R` regular at `0` and at `∞` are
  the constants from `R`; `φ = id` gives `K[T, T⁻¹] ∩ A₀ ∩ A_∞ = K`, and `ℤ → ℚ` gives
  `ℤ[T, T⁻¹] ∩ A₀ ∩ A_∞ = ℤ`.
- `TauCeti.range_laurentToRatFunc_comp_mapRingHom_inf_regularSubring`: the companion
  `K[T, T⁻¹] ∩ A₀ = K[T]` and `ℤ[T, T⁻¹] ∩ A₀ = ℤ[T]`, i.e. the other two items of 0.2, which are
  right as written.

These are stated for `regularSubring 0` and `Place.infty K` over a general `K`, not for the
`A₀`/`Ainf` of `Suggested.lean`; the folder's own `STATUS.md` and `PROGRESS.md` already record
both that gap and that the README item is false.

**Taken from the reporter:** only the pointer to the element `v/(1 + v²)` and to the declaration
names; each was checked as above. The reporter's second example `1/(1 − v)` is also right
(denominator `1` at `0`; degrees `0 < 1`).

## Correction

One item changes: `TauCetiRoadmap/KacMoodyPartII/README.md`, Layer 0, section 0.2, the list of
intersections to prove.

- Replace `A₀ ∩ A_∞ = ℚ` by the two statements `A_ℚ ∩ A₀ ∩ A_∞ = ℚ` and `A ∩ A₀ ∩ A_∞ = ℤ`
  (a Laurent polynomial regular at both `0` and `∞` is constant), keeping `A ∩ A₀ = ℤ[v]` and
  `A_ℚ ∩ A₀ = ℚ[v]` as they are.
- Add to the checks of 0.2 a negative control saying that the Laurent factor cannot be dropped:
  `ℚ ⊊ A₀ ∩ A_∞`, witnessed by `[2]⁻¹ = v/(1 + v²)` (already shown there to lie in
  `vA₀ ∩ v⁻¹A_∞`) and by `1/(1 − v)`.

Nothing else needs restating: section 5.1 and the global-basis item that cites
"`A_ℚ ∩ A₀ ∩ A_∞ = ℚ` (0.2)" already use the corrected form, and after the change that citation
of 0.2 becomes accurate. `TauCetiRoadmap/KacMoodyPartII/Suggested.lean` needs no change (it pins
no intersection statement). The `STATUS.md` remark that the README's item "is still false as
written" becomes obsolete once the README is corrected.
