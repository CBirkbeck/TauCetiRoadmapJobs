# Review of EtaleDualityAndPerverseSheaves (pull request #6510 at 39a3c85)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `d31cf75`. The checks covered the new §1.4 (the rationalized integral cycle class of §1.3 is the cycle map of the étale Weil realization), its proof route and two Checks, and the new Dependencies, Scope and supplier-contract lines, each against the supplier sections it cites. The statement agrees on every instance computed (a hyperplane, a point of `ℙ²`, the nodal cubic, the diagonal of `ℙ¹ × ℙ¹`, codimension zero, a degree-two closed point over `𝔽_q`, a degree-zero divisor on an elliptic curve), and the route's inputs are all stated where cited. Accepted with no finding; two small corrections, neither blocking, and nothing left for a human to decide.

## C01 — §1.4 gives no locator, although a source already in the References states the comparison

§1.4 is the only unit of Layer 1 with no source line, so a reader who wants the classical form of the statement has nowhere to look. [Milne-LEC] Theorem 23.4, p. 142, states that the cycle map built from Chern classes agrees with the one defined directly from semi-purity (Lemma 23.1, p. 138); the setting is an algebraically closed field and `ℤ/ℓⁿ` coefficients with `(2 dim X − 1)!` invertible, followed on the same page by the passage to `ℚ_ℓ` with no restriction on `ℓ`. Milne gives no proof. That is §1.4 over `k̄`. A sentence after the statement would do, for example: "Over an algebraically closed field this is [Milne-LEC] Theorem 23.4, p. 142, stated there without proof." The route of §1.4 is the roadmap's own and stays.

## C02 — Untouched text: `Suggested.lean`, section `GradedReciprocity` (lines 129 and 136), defines `gradedEulerChar` and `gradedDelta` beside library definitions of the same names

The pinned Tau Ceti has `TauCeti.gradedEulerChar` and `TauCeti.gradedDelta` in `TauCeti/LinearAlgebra/Graded/FrobeniusDuality.lean`, over the same range `0 ≤ i ≤ 2d`, with the sign `Int.negOnePow` where this file writes `(−1)^i.toNat`. On that range the two agree (for `d = 1`, Betti numbers `1, 0, 1`: both give `2`; for `d = 0`, `b₀ = 1`: both give `1`), so `poincareReciprocityExport` says the same thing either way, but a reader meets two objects under one name. This pull request does not touch the file; a separate one could import that module and state the theorem with the library's definitions.

## Previous findings

The previous report read this same head and raised no finding. Its C01 (no locator on §1.4) and C02 (the duplicate graded definitions) are not repaired, the head being unchanged; they are carried above as C01 and C02. Its C03 (no stated order against the other open revision of this roadmap) is not carried: the two heads conflict only in `TauCetiRoadmap/PeriodsAndSpecialValues/README.md`, this folder merges cleanly, and the description's shared-folders paragraph already says that whichever of the two merges second is rebased onto the first.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.4, `r = 1`, smooth divisor | `X = ℙⁿ`, `α = [H]` | §1.3: `cl(H) = c₁(O(1)) = h`; MotivesAndAlgebraicCycles §2.4 leading term: `c₁([O_H]) = 0 − c₁(O(−1)) = h` | agree; Check 1 true | none |
| §1.4, `r = 2`, point | `X = ℙ²` | §1.3: `Tr cl(pt) = 1`; Koszul: `c([O_pt]) = (1−2h)/(1−h)² = 1 − h²`, so `(−1)¹c₂/1! = h²`, trace `1` | agree; Check 1 true | none |
| §1.4, singular divisor | nodal cubic `C ⊂ ℙ²` | §1.3 via smooth locus: `3h`; §2.4: `c₁(O) − c₁(O(−3)) = 3h = c₁(O(3))` | agree; Check 2 true | none |
| §1.4, `r = 1` on a product | diagonal of `ℙ¹ × ℙ¹` | §1.3: `cl(Δ) = c₁(O(1,1)) = a + b`; §2.4: `−c₁(O(−1,−1)) = a + b`; self-intersection `2` on both | agree | none |
| §1.4, `r = 0` | `α = [X]`, `X` smooth integral | §1.3 interface: `1`; §2.4 unit case: `1` | agree | none |
| §1.4, `k` not closed | `k = 𝔽_q`, `ℙ¹`, closed point of degree 2 | §1.3 image over `k̄`: two geometric points, trace `2`; §2.2 pulls the cycle to `k̄`, class `2h`, trace `2` | agree | none |
| §1.4, mixed dimensions | `Spec k ⊔ ℙ¹`, `α = [pt]` on `ℙ¹` | on `Spec k`: `CH¹ = 0`, `H² = 0`; on `ℙ¹`: `h` both sides | agree componentwise | none |
| §1.4, non-injectivity | elliptic `E/k̄`, `[p] − [q]` | §1.3 Check: `0`; §2.4: `c₁(O(p − q))`, degree `0` in `H² ≅ ℚ_ℓ`: `0` | agree | none |
| Route: `cl(c₁(L)) = c₁(L)` | `L = O(−1)` on `ℙ¹`, `D₁ = 0`, `D₂ = pt` | Chow `c₁(L) = −[pt]`; `cl = −h`; Kummer `c₁(O(−1)) = −h` | holds | none |
| Route: Whitney and splitting | `E = O(1) ⊕ O(1)` on `ℙ²` | Chow `c₂(E) = h²` (SchemeAndStackFoundations §5.4 `whitney_sum`); étale `c₂ = h²` (§1.2 Check); `cl(h²) = h²` | agree | none |
| Route: projective-bundle convention | `P(L)` for `L` of rank 1 | §1.2: `Proj Sym(E^∨)`, `c₁(L) =` Kummer class; SchemeAndStackFoundations §5.4: same `relativeProj` of `Sym E^∨`, `c1_eq` | same sign on both sides | none |
| Route: ring-homomorphism input | flag bundle `Fl(E) → X`, `X` smooth projective | §1.3 needs smooth quasi-projective; `Fl(E)` is smooth projective and flat over `X`; `π^*` injective (§1.2) | hypotheses cover the use | none |
| Wrong-model control | cycle map with `c₁` negated | hyperplane class `−h` against §1.3's `h` | Check 1 separates | none |
| C01: [Milne-LEC] Theorem 23.4 | §23, pp. 138–142 | `k` algebraically closed; `ℤ/ℓⁿ` with `(2 dim X − 1)!` invertible, then `ℚ_ℓ`; proof omitted | supports §1.4 over `k̄` | C01 |
| C02: local and library `gradedEulerChar` | `d = 1`, `b = (1,0,1)`; `d = 0`, `b₀ = 1` | `(−1)^{i.toNat}`: `2`, `1`; `Int.negOnePow`: `2`, `1` | agree on `0 ≤ i ≤ 2d` | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.4 | MotivesAndAlgebraicCycles §2.4 | yes (on `main`, unchanged at this head) | yes: `cycleClassFromChern` over any field with characteristic-zero coefficients, leading-term formula, uniqueness from first Chern classes | earlier in the merge order |
| §1.4 | MotivesAndAlgebraicCycles §2.7 | yes (on `main`; the sentence naming its cycle map is added by this pull request) | yes: the cycle map is §2.4's construction for the Kummer first Chern class | same pull request |
| §1.4 | SchemeAndStackFoundations §5.4 | yes (on `main`) | yes: Chow Chern classes, `whitney_sum`, `splitting_principle`, Chern character, `c1_eq` | on `main` |
| §1.4, Check 2 | MotivesAndAlgebraicCycles §2.4 | yes | yes: its Check that a divisor's class is its first Chern class | |
| Layer 1, Dependencies | MotivesAndAlgebraicCycles §§2.4 and 2.7 | yes | yes | |
| Scope and ownership | MotivesAndAlgebraicCycles (abstract Weil cohomology, étale realization) | yes, §§2.2 and 2.7 | yes; its own Scope and ownership claims them | |
| Exact supplier contracts, From MotivesAndAlgebraicCycles | MotivesAndAlgebraicCycles §§2.4 and 2.7 | yes | yes | its Downstream consumers names §1.4 |

- Source locators checked against the text: 2, both in [Milne-LEC] v2.21 (Lemma 23.1, Milne-LEC line 5324, p. 138; Theorem 23.4, line 5459, p. 142, with the `ℚ_ℓ` passage at lines 5462–5467). §1.4 adds no locator.
- Seeded sample: none of the 15 sampled targets lies in a passage the change adds, changes or affects (Layer 1 is not sampled), so none was checked this round; the README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.gradedEulerChar` and `TauCeti.gradedDelta` (`TauCeti/LinearAlgebra/Graded/FrobeniusDuality.lean`). §1.4's one backticked name, `cycleClassFromChern`, is MotivesAndAlgebraicCycles §2.4's name, not a claim about this roadmap's `Suggested.lean`.
- Cross-roadmap citations resolved: 7 (the table above). Untouched text has no bare "§1.4" that the new section would capture; the one "§1.4" in Downstream consumers follows GlobalShtukasAndFunctionFieldLanglands.
- Record: against the merge base, 0 layers and 0 headings removed or retitled, 2 headings added (§1.4 at the end of Layer 1, and `### From MotivesAndAlgebraicCycles`), 0 Lean declarations changed.
- Elaboration of `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/Suggested.lean` with `lake env lean`: 7 `sorry` warnings, no error; no `set_option`, no sorried data. The file is unchanged by this pull request; the three flagged binder losses are in untouched text and were not re-examined beyond the previous report's reading.
- Dependency check: `depcheck: 33 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line. MotivesAndAlgebraicCycles (position 99) precedes this roadmap (116), both on `main`, and names this roadmap only under Downstream consumers. The automatic checks all passed.
- The pull request's text: the description's bullet for §1.4, "§1.3 is unchanged", the bookkeeping sentence and the order of supply agree with the head. No change outside the six folders the pull request owns.

Downstream use: not run (a review of a change). The one new statement, weilCycleClassAgreement, 5 clauses: `X` smooth projective over perfect `k` → SchemeAndStackFoundations carriers; `cl_X(α)` with `ℤ_ℓ` coefficients → §1.3; limit, rationalization, base change to `k̄` → §1.3 with EtaleCohomologyFoundations §§F.4–F.6; the Weil cycle map → MotivesAndAlgebraicCycles §2.7; `cycleClassFromChern` and its uniqueness → MotivesAndAlgebraicCycles §2.4. It is not statable at the pins (no étale cohomology carrier) and is not a headline of the roadmap.

Overlap check: read EtaleCohomologyFoundations, LefschetzPencilsAndVanishingCycles and ClassicalAdicEtaleCohomology (the closest lists), and MotivesAndAlgebraicCycles and SchemeAndStackFoundations for the changed object. MotivesAndAlgebraicCycles owns the Weil realization and `cycleClassFromChern` (§§2.4, 2.7), including the smooth-subvariety identification; EtaleCohomologyFoundations §0.9 owns the regular-immersion class; SchemeAndStackFoundations leaves the étale cycle class to the ℓ-adic roadmaps. This roadmap owns the supported classes of singular cycles (§1.1) and the comparison of §1.4 for every cycle; no roadmap on `main` or at an open head states that comparison. Nothing else shared.

Source independence: changed passages only; 5 passages (the statement of §1.4, its route, its two Checks, the Scope sentence, the supplier-contract paragraph) compared with 1 source, [Milne-LEC] §23, pp. 138–142, none shared (Milne omits the proof and builds his map through the graded `K`-group, which the route does not use); largest share [BBD-1982], unchanged by this diff; the diff adds no layer, so the arrangement was not compared.

Research link: §1.4 is the agreement of the directly defined étale cycle map with Grothendieck's Chern-class cycle map (Grothendieck 1958; Milne-LEC Theorem 23.4), which lets the ℓ-adic realization of MotivesAndAlgebraicCycles §2.7 carry one cycle class, the setting of homological equivalence; rests on the README and on Milne-LEC, which was read.

## Not verifiable

- none

## Source issues

- **Misprint** in Milne-LEC at §23, p. 141: the map from cycles to `K(X)` is written as an alternating sum of Chern characters of a resolution, which lies in cohomology; it should be the alternating sum of the classes of the resolving sheaves in `K(X)`; affects nothing.

## For the human reviewers

- none
