# Review of PolymerModelsAndClusterExpansion (pull request #7608 at cfd799c)
**Verdict:** needs changes

**Summary.** Changes are still needed: `Suggested.lean` imports a Tau Ceti module that does not exist at the pinned commit, so the acceptance test does not build; this head changed only the README and left that import as it was. The overview's cluster coefficient statement is repaired, and the two other changed passages (the `Δ = 0` case of 4.2 and the arXiv version of Scott–Sokal) are correct. There are two small corrections and no format notes. Primary-source coverage remains for the human reviewers.

## R01 (P1) — The Tau Ceti module that `Suggested.lean` imports does not exist at the pin

The acceptance test cannot be built, so none of its 22 statements is checked against the libraries. Line 2 of `TauCetiRoadmap/PolymerModelsAndClusterExpansion/Suggested.lean` is still `import TauCeti.RingTheory.PowerSeries.Log.Basic`. At the pinned Tau Ceti commit `2fd255d997f47c0b5d834ee416c7015d55444ce5` the folder `TauCeti/RingTheory/PowerSeries/` has a file `Log.lean` and no `Log/` directory; the build of the module stops with `bad import 'TauCeti.RingTheory.PowerSeries.Log.Basic'`. The three theorems the roadmap uses are in `TauCeti/RingTheory/PowerSeries/Log.lean`: `PowerSeries.subst_exp_logOf`, `PowerSeries.logOf_subst_exp` and `PowerSeries.logOf_mul`.

Change the import to `import TauCeti.RingTheory.PowerSeries.Log`, and the file pointer `TauCeti/RingTheory/PowerSeries/Log/Basic.lean` to `TauCeti/RingTheory/PowerSeries/Log.lean` in the README's overview (line 32) and under "From Tau Ceti" (line 314). Then build the module once at the existing pins: the description says the file has not been compiled, and this build would be its first.

## C01 — `PowerSeries.map_logOf` is attributed to Tau Ceti, which does not have it

A reader who looks for the naturality of `logOf` under `PowerSeries.map` finds nothing: README lines 76 and 323 name `PowerSeries.map_logOf` as a Tau Ceti theorem, and no declaration of that name exists in the pinned Tau Ceti or in Mathlib's `RingTheory` modules. The identity itself is true for `f` with constant coefficient `1` and follows from Mathlib alone: unfold `PowerSeries.logOf_eq`, apply `PowerSeries.map_subst` to `f − 1`, and use `PowerSeries.map_log` (Mathlib, `RingTheory/PowerSeries/Log.lean` and `RingTheory/PowerSeries/Substitution.lean`).

Replace the attribution by that route (naming the three Mathlib declarations and keeping the hypothesis `constantCoeff f = 1`), and move the bullet of line 323 from "From Tau Ceti" to "From Mathlib" in that form.

## C02 — The description still names the missing module, the missing theorem and arXiv v5

Three sentences of the description are contradicted by the head. "PowerSeries.map_logOf (TauCeti/RingTheory/PowerSeries/Log/Basic.lean), which Suggested.lean imports" names a theorem and a file the pinned Tau Ceti does not have (R01, C01). "arXiv:cond-mat/0309352v5" disagrees with the README, which now, correctly, says v2. The list "Changes since the review of 8521e72" does not mention the changes of this head.

Write the Suppliers sentence with `TauCeti/RingTheory/PowerSeries/Log.lean` and the three theorems it has, write `v2` in the locator note, and add the three changes made since: the size condition in the overview's cluster coefficient statement, the `Δ = 0` case in 4.2, and the arXiv version.

## Previous findings

- R01 — not repaired: `import TauCeti.RingTheory.PowerSeries.Log.Basic` (Suggested.lean line 2); README lines 32 and 314 still point to `Log/Basic.lean`. Raised again as R01.
- R02 — repaired: "is the Ursell function of the multiset `α` when `‖α‖ = k`, and is zero otherwise" (README lines 13–15), now the statement of 2.5 and of `coeff_logPartitionFunction`.
- C01 (earlier small correction) — repaired in the README: "arXiv v2 (submitted 16 September 2004, dated 8 September 2004 on its title page)"; the description still says v5 (C02).
- C02 (earlier small correction) — not repaired: "(`PowerSeries.map_logOf`) are Tau Ceti theorems" (line 76). Written again as C01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Overview cluster coefficient (changed) | One size-one polymer a: (α,k) = (a,1), (a,2), (a²,2), (0,0) | coefficients of log Ξ: 1, 0, −1/2, 0; stated RHS: ursell 1, 0, (−1)/2! = −1/2, ursell(0) = 0 | agrees | none |
| 4.2 remark on SS05 Corollary 5.3, Δ ≥ 1 (changed) | Δ = 1, 2, 3, 7 | Δ^Δ/(Δ+1)^(Δ+1) = 0.25, 0.1481, 0.1055, 0.0491; 1/(e(Δ+1)) = 0.1839, 0.1226, 0.0920, 0.0460 | radius ≥ bound in each | none |
| 4.2 remark, Δ = 0 (changed) | Edgeless graph on 1 and 2 vertices, w ≡ −1/e | ∏(1+w_v) = 0.632, 0.400 > 0; SS05 radius 0⁰/1 = 1 would admit w = −1, value 0 | restriction to Δ ≥ 1 is needed and the separate case is right | none |
| 4.2 / `independencePolynomial_pos` (cited by the change) | Singleton, Δ = 0, w = −1/e | value 1 − 1/e = 0.632 > 0; abs log 0.459 ≤ 1 | agrees | none |
| Tau Ceti supplier theorems (R01) | Pinned `TauCeti/RingTheory/PowerSeries/Log.lean` | `subst_exp_logOf` (constantCoeff f = 1), `logOf_subst_exp` (constantCoeff g = 0), `logOf_mul` (both = 1): present; `map_logOf`: 0 occurrences | three of four names exist, in another file | R01, C01 |

The rows for the untouched statements stand as in the previous review, of `fa72b38`.

- Changed passages: 3, all read in full against the sections that cite or are cited by them (2.5, 4.2, References); the diff adds no section, target or source and changes no Lean statement.
- Library declarations opened at the pin: Tau Ceti `TauCeti/RingTheory/PowerSeries/Log.lean` (`subst_exp_logOf`, `logOf_subst_exp`, `logOf_mul`); Mathlib `RingTheory/PowerSeries/Log.lean` (`map_log`, `logOf_eq`), `RingTheory/PowerSeries/Substitution.lean` (`map_subst`).
- Source locators: the one changed (SS05 version) agrees with the previous review's reading of the arXiv history (v1, v2 only); seeded sample: only 4.2 falls in the changed passages, its SS05 Corollary 5.3 locator stands as read then.
- Automatic checks: the missing-import check and the targeted build fail for the same real reason, R01; none set aside. Dependency check: `depcheck: 90 roadmaps, 368 edges, 0 problem(s)`, no UPWARD or CYCLE line. No new supplier gap. No fingerprint change. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` stops at the import on line 2; no signature could be elaborated at this head.
- Cross-roadmap citations: the changed passages cite no other roadmap, so there is no citation table; overlap facts list no pull request changing this folder and no dropped id.
- Filed text: none found.

Overlap check: read ExponentialFormulaAndLabelledStructures, FormalLagrangeInversion, BellPolynomialsAndRiordanArrays (main) and RandomMappingsAndFunctionalGraphs (open); nothing shared (as in the previous review; the change touches no ownership).

Source independence: changed passages only: 3 passages compared with 1 source (SS05); none shared; largest share SS05, 5 of 7 numbered locators; arrangement not compared again (no layer added, removed or reordered).

Research link: Scott–Sokal (2005), §§1.1–1.2 and 2.2, connects these expansions and nonvanishing bounds to the independent-set polynomial and the Lovász local lemma. Jenssen–Park–Sarantis (2026 preprint), §2.2, uses the polymer/KP framework for antichain enumeration. These are the combinatorial uses named in the README.

Scope: mainstream mathematics — finite graph combinatorics and analysis; Scott–Sokal, J. Stat. Phys. 118 (2005), and Kotecký–Preiss, Comm. Math. Phys. 103 (1986), venues verified on publisher pages. Penrose's bound is restated in SS05; JPS supplies a preprint restatement of KP. No headline depends on unpublished personal mathematics.

## Filed text

Filed text: none found.

## Not verifiable

- KP86 and Pen67 in the original, and Friedli–Velenik Chapter 5: as in the previous review, no legal copy was read; the change does not touch their citations.
- Elaborated signatures and one-tactic probes at this head: the file does not get past its import (R01).
- The section check is unavailable in this checkout; no replacement was written.

## Source issues

- **Misprint** in SS05 v2 at Proposition 2.1, equation (2.12b), printed p.11: the source says the labelled-partition expression has no factorial prefactor; it should be multiplied by 1/n!, as in (2.12a); affects nothing.
- **Error** in SS05 v2 at Corollary 5.3, final maximum-degree specialization, printed p.60: the source says the closed radius Δ^Δ/(Δ+1)^(Δ+1) gives a positive lower bound without excluding Δ=0; it should require Δ≥1 there, or treat degree zero with radii strictly below one; affects the proof.
- **Misprint** in JPS v1 at §2.2, the sentence before Theorem 2.2, printed p.6: the source says incompatibility with a polymer γ is denoted using A; it should use γ in that notation; affects nothing.

## For the human reviewers

- Source coverage: KP86 and Pen67 were verified through JPS Theorem 2.2 and SS05 Proposition 2.4, not their originals; Friedli–Velenik Chapter 5 was unread. Decide whether this coverage suffices.
