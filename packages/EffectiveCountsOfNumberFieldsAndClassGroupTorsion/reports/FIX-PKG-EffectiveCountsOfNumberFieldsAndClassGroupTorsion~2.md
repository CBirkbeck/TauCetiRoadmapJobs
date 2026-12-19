# Repair of the package review of EffectiveCountsOfNumberFieldsAndClassGroupTorsion, round 2

One review, `REV-PKG-EffectiveCountsOfNumberFieldsAndClassGroupTorsion`: one finding (F01), three small corrections (C01–C03), one format note (N01). All five are right and are applied. Evidence and computed values are in the sections after the findings.

## F01 (P2) — applied

2.1: |·|_𝔭 is now Tau Ceti's `NumberField.FinitePlace.relativeAbsValue` over ℚ of `NumberField.FinitePlace.mk` 𝔭. The formula exp(−ord·step) became an API bullet. Comparison, restriction, ℚ, nonarchimedean and integrality bullets cite Tau Ceti. Added an inert-prime Check. Scope, "From Tau Ceti", "From Mathlib" and the *Needs:* line are updated. `placeAbs` at a prime is now the Tau Ceti declaration.

## C01 (small correction) — applied

Summary: "The headline theorems:" → "The hypothesis 𝒮 and the two headline theorems:", with the first bullet titled "The short-tangent statement, a hypothesis" and "no target proves it" added. The `Suggested.lean` docstring now says it states "the hypothesis `𝒮` and the roadmap's two headline theorems", the theorems with `sorry`, and calls 𝒮 a definition.

## C02 (small correction) — applied

1.2 locator: "Statements.lean, the constants of the ten final statements" → "Statements.lean, the constants of the five statements on number fields". The count is checked in the evidence section below.

## C03 (small correction) — applied

4.1: k ≥ 1 is dropped from the Summary, the statement and the Lean theorem (`hk` removed). The statement now says k = 0 is vacuous (the source assumes k ≠ 0), and the route sets that case aside. The κ = 0 Check now assumes k ≥ 1, and the k = 0 Check gains a negative control.

## N01 (format note) — applied

`sources.toml`, LSABC26 `version_note`: the sentence on how the files were fetched (scratch keys, the refused raw page) is deleted. It now reads only "Single commit 6b1a33c (Initial release, 2026-12-18); files and declarations are cited by path and name at that commit."

## Evidence for C02

LSABC26 Statements.lean, lines 713–795 of the worker's extraction (the block "From `src/Theorems/NumberFields.lean`"), has five statements:

- one with `(n + 1) ^ 2 ^ (d * l + 41) ^ 2` (line 733);
- four with `(n + 1) ^ 2 ^ (d + 40) ^ 2` (lines 746, 766, 779 and 795).

Since `^` associates to the right, these are B(d, l, n) and A(d, n) as 1.2 defines them.

## Evidence for F01

Checked at the Tau Ceti pin, file and declaration:

- TauCeti/NumberTheory/NumberField/PlacesOver/Relative.lean:
  - `relativeAbsValue (w : FinitePlace F) (K)` is `w.val.nonarchRpow … (localDegree K)⁻¹`, an `AbsoluteValue F ℝ`.
  - `relativeAbsValue_apply`: the value is `w x ^ (localDegree K w)⁻¹`.
  - `relativeAbsValue_pow_localDegree`: its power of order the local degree is `w x`.
  - `relativeAbsValue_algebraMap`: with `[w.LiesOver v]`, its value at `algebraMap K F x` is `v x`.
- PlacesOver/Ramification.lean:
  - `localDegree_def`: the local degree is `ramificationIdx (𝓞 K) * inertiaDeg (𝓞 K)`.
  - `apply_algebraMap`: `w (algebraMap K F x) = v x ^ localDegree K w`.
- PlacesOver/Place.lean: `isStandard_under_relativeAbsValue`, `toPlace`, `isEquiv_toPlace`, `isNonarchimedean_toPlace`.
- Analysis/AbsoluteValue/Place.lean: `AbsoluteValue.Place`, `Place.under`, `Place.eq_of_isEquiv`.
- Global/Places/Rat.lean: `NumberField.FinitePlace.apply_eq_padicNorm`.
- Global/Places/Basic.lean: `TauCeti.GlobalNumberFields.forall_normalizedAbsValue_inl_le_one_iff`.

ArithmeticGaloisRepresentations on main (its finite-places target) cites `NumberField.FinitePlace.relativeAbsValue` in the same role.

**Correction to the review's mapping.** `relativeAbsValue_algebraMap` gives the restriction bullet only for k = ℚ. For a general k ⊆ F it compares with Mathlib's place of k, which is not ℚ-normalised. For a general k the README therefore proves restriction by a different route:

- the restriction to k of `toPlace` w is a place of k (`AbsoluteValue.Place.under`);
- it is a positive power of Mathlib's place q of k (`apply_algebraMap`), hence equivalent to `toPlace` q (`isEquiv_toPlace`);
- equivalent places are equal (`eq_of_isEquiv`).

What stays this roadmap's own is what the library lacks: ord_w, step_w, the formula |x|_𝔭 = exp(−ord_𝔭(x)·step_𝔭), the value group, the scaling of ord and step under restriction, and integrality.

**The plan record is unchanged.** `additions.json` still records `step-normalised-places` as section 2.1 of this roadmap. Section 2.1 keeps its id, its title and the sentence naming GlobalNumberFields.

## Checks

- **Elaboration.** `lake env lean` on `Suggested.lean`, run from the content checkout: exit 0. The only output is two warnings, `declaration uses sorry`, at lines 191 and 203. The new import `TauCeti.NumberTheory.NumberField.PlacesOver.Relative` already had its object file at the pin.
- **Signatures.**
  - A scratch copy of the file with `#check @name` for all 16 declarations elaborated in one run. Every declaration keeps its own binders: `[NumberField F]` on each number-field definition, `[Fintype ι]` where used, and all six hypotheses of `finite_and_ncard_rigidPoints_le`.
  - The only change from `signatures.md` is that `finite_and_ncard_le_of_small_hypersurfaces` no longer has `1 ≤ k` (C03).
  - The same scratch file checked all 22 library names newly cited in the README. All exist at the pins. It also contained the proof `placeAbs (Sum.inl v) x = FinitePlace.mk v x ^ (localDegree ℚ)⁻¹ := relativeAbsValue_apply _ _`, which elaborated.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Section check** (`gate --sections`): `sections: 0 finding(s) against ead597911165 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Full gate on a scratch repo** (README, `Suggested.lean`, `metadata.toml`): every counter 0, `OK`. The section check is skipped in that scratch checkout; the authoritative section check above ran.
- **Citations** (`roadmaps resolve` on the README): no cross-roadmap citation and no roadmap-side Lean name is found nowhere. The resolver did not check library names on this host; the `#check` run above did.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 \|·\|_𝔭 = root of Mathlib's finite place of order e·f | ℚ(i) at (1+i); ℚ(i) at inert (3); ℚ at 2; x = 0 | (1+i): N = 2, ord 1, value 1/2, root of order 2 gives 2^(−1/2). 2: 1/4, root gives 1/2 = \|2\|_2. (3): N = 9, value 1/9, root of order e·f = 2 gives 1/3; root of order e only would give 1/9. ℚ: local degree 1, \|12\|_2 = 1/4. 0 ↦ 0 | holds | inert-prime Check added |
| formula \|x\|_𝔭 = exp(−ord·step) | (1+i); (3) in ℚ(i) | exp(−1·(log 2)/2) = 2^(−1/2); exp(−1·log 3) = 1/3 | agrees with the root | became an API bullet |
| restriction, general k | k = ℚ(i) ⊆ F = ℚ(ζ₈), x = 1 + i, w above q = (1+i) | e(w\|q) = 2. ord_w = 2·1 = 2 and step_w = (log 2)/4, so \|1+i\|_w = 2^(−1/2) = \|1+i\|_q. step_q = (log 2)/2 = 2·step_w | holds | route via `Place.under` and `eq_of_isEquiv` |
| integrality | 1/2 and i in ℚ(i) | \|1/2\|_(1+i) = 2 > 1, so not integral; i has value 1 everywhere | holds | cites Tau Ceti |
| 4.1 without k ≥ 1 (README and Lean) | k = 0 (any κ, U); k ≥ 1 with κ = 0; k = κ = 1, H = 1 | k = 0: a nonzero P in `MvPolynomial (Fin 0) ℚ` is a constant c ≠ 0 and evaluates to c ≠ 0, so the hypothesis fails at `Fin.elim0` (vacuous). κ = 0: U = ∅. k = κ = 1: 3e^4 ≈ 163.8 ≤ e^98 | holds; the route needs k ≥ 1 and now assumes it after disposing of k = 0 | negative control added: with the zero polynomial allowed, U = ℚ would satisfy the hypothesis |
| 6.1, consumer of 4.1 | k + 1 ≥ 1 variables | unchanged | holds | none |
| C01 wording | Summary, docstring and Conventions "Formal statements" | all three call 𝒮 a proposition or hypothesis and name two theorems | consistent | none |

## Changed supplier citations

No section of this roadmap gains or loses a cross-roadmap citation in this round. The changes cite only Mathlib and Tau Ceti.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | (no roadmap; Tau Ceti and Mathlib only) | n/a | n/a | the library names were checked with `#check` |

## For the maintainer

- **Changed Lean signatures.**
  - `finite_and_ncard_le_of_small_hypersurfaces` lost its `1 ≤ k` argument, so callers drop `hk`.
  - `placeAbs` at a prime is now `(NumberField.FinitePlace.mk v).relativeAbsValue ℚ x`. It equals the old `exp(−ord·step)` mathematically, but no longer definitionally.
  - No other roadmap cites these names. The planned Part II consumes `placeAbs` by name, so its design should expect the new body.
- **Ownership against open pull requests.** `roadmaps grep` over main and the open heads:
  - The search for "step normalis/z", `valueGroupStep` and "p^(1/e" finds only the scheme-normalisation sections of FunctionFieldArithmeticPartII, which are unrelated.
  - The search for `relativeAbsValue` finds only ArithmeticGaloisRepresentations, which cites it as this roadmap now does.
  - No roadmap plans the ℚ-normalised absolute value at a prime. `roadmaps resolve` finds no unresolved citation.
- **No suspicious instruction** was found in the review text.
