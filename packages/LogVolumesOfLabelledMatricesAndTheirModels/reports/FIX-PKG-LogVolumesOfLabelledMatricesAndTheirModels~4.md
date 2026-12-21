# FIX-PKG-LogVolumesOfLabelledMatricesAndTheirModels~4

Review settled: `REV-PKG-LogVolumesOfLabelledMatricesAndTheirModels~3`, with three findings (F01–F03) and one format note (N01). I checked all three findings against the roadmap's definitions and the pinned Tau Ceti (f98bd9c). All three are true and are repaired in `packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md` and `packages/LogVolumesOfLabelledMatricesAndTheirModels/Suggested.lean`. These files are unchanged: `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json`. No supplier addition was needed, because both duplicated inputs are declarations of the pinned Tau Ceti. The review's "For the human reviewers" section (scope, licence) lists no finding and changed nothing.

## F01 (P2) — applied

Verified. Take ξ = 1_m − 1_n. For m ≠ n the levels are ⊥, π^({n}), π_({m}) and ⊤. With two binary coordinates these have 4, 2, 2 and 1 classes. For m = n, ξ = 0 and x_0 = zero, so the Check is false at t = ±1/2.

Change in §3.1, Check *A negative coefficient*: "ξ = 1_m − 1_n: …" → "For distinct coordinates m and n, let ξ = 1_m − 1_n: …". I appended the cancellation case: "For m = n … ξ = 0, and x_ξ is zero instead: ⊥ for t ≤ 0 and ⊤ for t > 0."

Pattern: every other Check that combines two named coordinates already forces them to be distinct:
- §3.2 *Signs and sizes*: s(m) = 2 ≠ 3 = s(n).
- §3.4 *Symmetries need not commute*: m and m′ lie in the disjoint images of τ_0 and τ_1.
- §3.5 *Finitely many paths*: 2n ≠ 2n + 1.
- §4.3 *Numerically*: it uses the ξ of §3.2.

None of them needed a change.

## F02 (P2) — applied

Verified at the pin, in `TauCeti/RingTheory/Valuation/Discrete/Order.lean`:
- `Valuation.ord v f := -WithZero.log (v f)` (line 58) is exactly the body of `primeOrder`.
- `ord_mul` (line 156) is the old §5.3(b), under the hypotheses v f ≠ 0 and v g ≠ 0, which hold for nonzero elements of a field.
- `ord_zero` (86), `ord_pow` (94) and `valuation_eq_exp_neg_ord` (104) are also there.

Change: the old target §5.3(b) is deleted. ord_𝔭 is now defined as Tau Ceti's `Valuation.ord` of the 𝔭-adic valuation, and its laws are listed before "Prove:" as inputs. The old (c) becomes (b), and its route now uses `valuation_eq_exp_neg_ord` and `ord_zero`.

In `Suggested.lean`, `primeOrder` now has the body `(𝔭.valuation K).ord z`, with the import `TauCeti.RingTheory.Valuation.Discrete.Order`.

Same pattern elsewhere:
- §5.4 route: 5.3(c) → 5.3(b).
- §7.2 route: 5.3(c) → 5.3(b), and "ord_𝔭(aⁿ) = n·ord_𝔭(a) (5.3(b))" → Tau Ceti `Valuation.ord_pow`.
- The needs of 5.3 and 7.2, and the Dependencies of Layers 5 and 7, now name Tau Ceti.
- From Tau Ceti has a new bullet for the order file, and Scope and ownership names the order.

I also searched the pinned Tau Ceti for the facts of the new 5.3(b): integrality, finite support and membership in 𝔭^e, stated with `Valuation.ord` at the primes of a Dedekind domain. I found only function-field variants (`TauCeti/FieldTheory/FunctionField/...`), so (b) stays a target, as the review asks.

## F03 (P2) — applied

Verified at the pin. `TauCeti/Analysis/Convex/BddAbove.lean` line 56 declares `ConvexOn.eq_of_bddAbove`: on any real vector space E, `ConvexOn ℝ univ f` and `BddAbove (range f)` give f x = f y. With E = ℝ this is exactly the old §6.2(a).

Change: the old target §6.2(a) is deleted. The theorem now stands before "Prove:" as an input. The old (b) and (c) are now (a) and (b). The route of the new (a) bounds η(s) = F(b + sw) − sγ by F(2b)/2 and applies `ConvexOn.eq_of_bddAbove` on ℝ.

Other occurrences repaired:
- 6.2(c) → 6.2(b) in Conventions (Formal statements), in the routes of §6.3(a), §6.3(b) and §8.3, and in the module docstring of `Suggested.lean` and the docstring of `vol_addShift`.
- Inside 6.2: the Checks, and "Apply (b)" → "Apply (a)".
- The needs of 6.2 and the Layer 6 Dependencies now name Tau Ceti.
- In From Mathlib, the clause "is proved in 6.2(a)" is gone. From Tau Ceti has a new bullet, and Scope and ownership names the fact.

CATZeroSpaces §5.2 uses the same fact. Both roadmaps now rest on the one Tau Ceti declaration, so there is no second owner.

## Checks

**Elaboration.** `lake env lean packages/LogVolumesOfLabelledMatricesAndTheirModels/Suggested.lean`, run from the content checkout: exit 0. The only output is nine `declaration uses 'sorry'` warnings, at lines 320, 330, 346, 354, 364, 416, 485, 524 and 537. These are the same nine theorems as before; each line is one higher because of the new import. `TauCeti.RingTheory.Valuation.Discrete.Order` already had its object file, so nothing was built.

**Signatures.** I made a scratch copy of the file with `#check @name` for all 48 declarations and elaborated it once: exit 0. I compared each elaborated type, after normalising whitespace, with the worker's signature list: 0 differences. The copy also proves `primeOrder K 𝔭 z = -WithZero.log (𝔭.valuation K z)` by `unfold primeOrder; exact Valuation.ord_def _ _`. So the new body agrees with the old one, and `sum_primeWeight_mul_primeOrder_le` states the same proposition as before. A bare `rfl` fails only because the module system does not expose `Valuation.ord`.

**Dependency check** (`gate --depcheck … --movable`):

```text
depcheck: 56 roadmaps, 195 edges, 0 problem(s)
```

There are no UPWARD, CYCLE or `moved:` lines.

**Sections check** (`gate --sections`):

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations** (`roadmaps resolve`):
- Lean names found nowhere: none.
- Cross-roadmap citations found nowhere: DimensionModulesAndDefinableSubspacesPartII §13.3 and DimensionModulesAndDefinableSubspaces §8.2, both in Conventions and both unchanged. They are sections of board packages, as in the earlier rounds.

The tool does not check names outside TauCetiRoadmap, so I opened each new Tau Ceti name at the pin myself:
- `Valuation.ord`: Order.lean line 58.
- `Valuation.ord_zero`: line 86.
- `Valuation.ord_pow`: line 94.
- `Valuation.valuation_eq_exp_neg_ord`: line 104.
- `Valuation.ord_mul`: line 156.
- `ConvexOn.eq_of_bddAbove`: BddAbove.lean line 56.

Mathlib's `IsDedekindDomain.HeightOneSpectrum.valuation` (Valuation.lean line 319) has values in `ℤᵐ⁰`, which is the type `Valuation.ord` takes.

**Supplier citations of the changed sections.** No changed section adds or changes a citation of another roadmap. The new needs are Tau Ceti declarations, listed above.

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.1 Check, ξ = 1_m − 1_n, m ≠ n | two binary coordinates m, n; t = −2, −1/2, 1/2, 2 | coordinates compared: {m, n}, {m}, {m}, ∅; classes 4, 2, 2, 1 against claimed ⊥, π^({n}), π_({m}), ⊤ with 4, 2, 2, 1 classes | agrees | distinctness added |
| 3.1 Check, m = n | one binary coordinate; t = −1/2, 1/2 | ξ = 0: equality (2 classes) at −1/2, one class at 1/2; x_0 = zero gives the same | the new cancellation clause is correct | F01 |
| ord_𝔭 = `Valuation.ord` of the 𝔭-adic valuation | K = ℚ, 𝔭 = (2): z = 12, 3/4, 0; K = ℚ(i), 𝔭 = (1 + i), z = 2 | v(12) = exp(−2), so ord 2; v(3/4) = exp(2), so ord −2; v(0) = 0, so ord 0; 2 = −i(1 + i)², so ord 2 | agrees with the §5.3 Checks | F02 |
| `ord_mul` (input) | z = 12, z′ = 3/4 at (2); z = 0, z′ = 1/2 | ord(9) = 0 = 2 + (−2); ord(0) = 0 ≠ 0 + (−1) = −1 | holds for nonzero z and z′ and fails at 0, so the nonzero hypothesis is needed | none |
| `ord_pow` (input, in 7.2) | a = 12 at (2), n = 2; a = 0 with n = 0 and n = 3 | ord(144) = 4 = 2·2; ord(1) = 0 = 0·0; ord(0) = 0 = 3·0 | holds without hypotheses | none |
| new 5.3(b) (old (c)) | z = 12 at (2) with e = 2, 3; z = 0 with e = 5 | 12 ∈ (2)² and 2 ≤ 2; 12 ∉ (2)³ and 3 > 2; 0 ∈ (2)⁵ but 5 > ord 0 = 0 | z ≠ 0 is needed for the membership criterion; the statement has it | re-lettered |
| `ConvexOn.eq_of_bddAbove` (input) | f = 7; f(t) = t; f(t) = eᵗ; f(t) = −t² | 7 = 7; t has no upper bound; eᵗ has no upper bound; −t² is bounded above but not convex (−1 at ±1, 0 at 0) | both hypotheses are needed | F03 |
| new 6.2(a) (old (b)) | F(b) = b on ℝ, w = 1, γ = 1; F(b) = abs(b₁) + b₂ on ℝ², w = (0, 1), γ = 1; F = max(·, 0), w = γ = 1; w = 0 | F(b + 1) = b + 1 = F(b) + 1; route bound η(s) = b = F(2b)/2; F(b + w) = abs(b₁) + b₂ + 1; at b = −1: 0 ≠ 0 + 1, as F(−1) = 0 > −1; w = 0 forces γ = 0 and gives F(b) = F(b) | holds; both signs of t are needed (Check) | re-lettered |
| new 6.2(b) (old (c)) | J₀ on the 1 × 1 identity; zero 1 × 1 matrix; no rows | β + c = β + 1·c; 0 against 0 + c, so surjectivity is needed; 0 = 0 + 0·c | unchanged | re-lettered |
| `primeOrder` (Lean) | the definitional comparison in the scratch file | `primeOrder K 𝔭 z = -WithZero.log (𝔭.valuation K z)` proved by `Valuation.ord_def` | equal to the old body | F02 |

## Format note N01

Not applied, and not disputed: the note is conditional. I checked the content checkout at a47988c. EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, DimensionModulesAndDefinableSubspaces and DimensionModulesAndDefinableSubspacesPartII are still not on main. While that holds, a citation of them with a § sign comes out UNRESOLVED at the section gate. The signs belong back once these suppliers reach main.

## For the maintainer

- **Re-lettered items.** In §5.3, (c) is now (b). In §6.2, (b) is now (a) and (c) is now (b). No Lean name changed, and section numbers are unchanged.
- **Part II design.** The design package LogVolumesOfLabelledMatricesAndTheirModelsPartII (`packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/design/README.md`) cites "LogVolumesOfLabelledMatricesAndTheirModels §6.2(b)" for the translation lemma. That is in the route of its 9.2(a) and in its supplier contract. The lemma is now §6.2(a), and those two item letters should follow when that package is written. Its section-level needs ("§6.2") are unaffected. No other package or roadmap cites §5.3 or §6.2 of this roadmap by item.
- **Design plan.** `design/plan.json` still lists the old 5.3(b) and 6.2(a) in its target statements. The brief allows only its `gaps` list to change, so it was left as it is.
- **Ownership.** The two inputs are declarations of the pinned Tau Ceti: the order of a `ℤᵐ⁰`-valued valuation and the constancy of a bounded convex function. They are cited, not owned. EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 (on main) uses the same `Valuation.ord`, and CATZeroSpaces §5.2 (on main) uses the same convexity fact.
