# Review of EtaleDualityAndPerverseSheaves (pull request #6510 at 39a3c85)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `d31cf75`. The checks covered the new §1.4 (the rationalized integral cycle class of §1.3 is the cycle map of the étale Weil realization), its two Checks, and the new Dependencies, Scope and supplier-contract lines. The statement holds on every instance computed (hyperplanes, points, a singular plane cubic, codimension zero, a non-rational closed point over `𝔽_q`, a degree-zero divisor on an elliptic curve), its route is sound, and every supplier section it cites states what is used. Accepted with no finding. There are three small corrections, none blocking: a missing locator for §1.4, a duplicate definition in untouched `Suggested.lean` text, and an unstated order with another open revision. Nothing is left for a human to decide.

## C01 — §1.4 cites no source, although Milne's lectures state the comparison it makes

§1.4 is the only unit of Layer 1 without a locator, so a reader looking for the classical form of the statement finds none. [Milne-LEC] Theorem 23.4, p. 142, states that the Chern-class cycle map agrees with the directly defined cycle map (the one built from semi-purity, Lemma 23.1, p. 138). Milne works over an algebraically closed field with `ℤ/ℓⁿ` coefficients, where `(2 dim X − 1)!` is invertible, and on the same page passes to `ℚ_ℓ` with no condition. He gives no proof. That is §1.4 over `k̄`. The source is already in the References. One sentence would fix it, for example after the statement: "Over an algebraically closed field this is [Milne-LEC] Theorem 23.4, p. 142, stated there without proof." The route of §1.4 stays the author's own.

## C02 — Untouched text: `Suggested.lean`, lines 129 and 136, defines `gradedEulerChar` and `gradedDelta` beside the pinned library's definitions of the same names

This carries over the previous report's C01, which still holds at this head. The pinned Tau Ceti has `TauCeti.gradedEulerChar` and `TauCeti.gradedDelta` (`TauCeti/LinearAlgebra/Graded/FrobeniusDuality.lean`). They use the same sum and product over `0 ≤ i ≤ 2d`, with the sign `Int.negOnePow` where this file writes `(−1)^i.toNat`. On that range the two agree: for `d = 1` and Betti numbers `1, 0, 1` both give `2`, and for `d = 0`, `b₀ = 1` both give `1`. So `poincareReciprocityExport` is unaffected, but a reader meets two objects under one name. A separate pull request could state the theorem with the library's definitions (importing that module). This pull request does not touch the file.

## C03 — Another open revision of this roadmap conflicts with this pull request, and the description states no order

Pull request #4629 ("Divide the remaining large layers into sections") also changes this roadmap: it rewrites the consumer bullet at README line 7013. Its head conflicts with this one in `TauCetiRoadmap/PeriodsAndSpecialValues/README.md`. This folder itself merges cleanly, because the two changes touch different lines. One of the two must be rebased on the other before either merges. A sentence in the description saying which would settle it.

## Previous findings

The previous report read another revision of this folder (pull request #4629). It raised no finding (P1 or P2). Its C01 (the duplicate graded definitions) is not repaired: that text is untouched here, and the remark is carried as C02. Its N01 and N02 were about the consumer bullet that #4629 rewrites. The bullet is untouched here (line 7013, `§AG2.1a / contracting-hecke-trace-formula` as on `main`), so they are not carried.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.4, divisor case | `X = ℙⁿ`, `α = [H]` | §1.3: `cl(H) = c₁(O(1)) = h`; MotivesAndAlgebraicCycles §2.4 leading term at `r = 1`: `c₁([O_H]) = c₁(O) − c₁(O(−1)) = h` | agree; Check 1 true | none |
| §1.4, point, `r = 2` | `X = ℙ²`, `α = [pt]` | §1.3: `Tr cl(pt) = 1`; Koszul `c([O_pt]) = (1−2h)/(1−h)² = 1 − h²`, so `(−1)¹c₂/1! = h²`, trace `1` | agree | none |
| §1.4, singular divisor | nodal cubic `C ⊂ ℙ²` | §1.3 through the smooth locus: `3h`; §2.4: `c₁(O) − c₁(O(−3)) = 3h` | agree; Check 2 true | none |
| §1.4, `r = 0` | `α = [X]`, `X` smooth integral | §1.3: `cl([X]) = 1`; §2.4 unit case: `1` | agree | none |
| §1.4, non-closed `k` | `k = 𝔽_q`, `X = ℙ¹`, closed point `x` of degree 2 | §1.3 image in `H²(ℙ¹_k̄, ℚ_ℓ(1))`: two geometric points, trace `2`; §2.2 pulls `x` to `k̄`, then §2.4 gives `2h`, trace `2` | agree | none |
| §1.4, non-injectivity | elliptic `E/k̄`, `[p] − [q]`, `p ≠ q` | §1.3 Check: `0`; §2.4: `c₁(O(p − q))`, degree `0` on `H² ≅ ℚ_ℓ`, so `0` | agree | none |
| Route: `L = O(D₁ − D₂)`, `D_i` effective | `X = ℙ¹ ⊔ ℙ²` over `𝔽₂`, `L = (O(−1), O(1))` | `L(2) = (O(1), O(3))` very ample; `H⁰` splits over components, so sections nonzero on each exist over `𝔽₂` | holds | none |
| Route: Whitney and splitting | `E = O(1) ⊕ O(1)` on `ℙ²` | Chow `c₂ = h²` (SchemeAndStackFoundations §5.4); étale `c₂ = h²` (§1.2 Check); `cl(h²) = h²` | agree | none |
| Convention variant | quotient convention, `c₁` negated | §2.4 class of `H` would be `−h`, §1.3 gives `h` | Check 1 separates them | none |
| Route: ring-hom input | `X` smooth projective; flag bundle `Fl(E) → X` | §1.3 ring homomorphism for smooth quasi-projective `X`; `Fl(E)` smooth projective, flat over `X`; `π^*` injective by §1.2 | hypotheses cover the use | none |
| Supplier-contract sentence | MotivesAndAlgebraicCycles §§2.4, 2.7 at this head | §2.4 lists `cycleClassFromChern`, leading term, uniqueness from first Chern classes; §2.7 names the Kummer `c₁` | true | none |
| C01: Milne-LEC Thm 23.4 | §23, pp. 138–142 | algebraically closed `k`, `ℤ/ℓⁿ` with `(2 dim X − 1)!` invertible, then `ℚ_ℓ`; no proof given | supports §1.4 over `k̄` | C01 |
| C02: local vs library `gradedEulerChar` | `d = 1`, `b = (1,0,1)`; `d = 0`, `b₀ = 1` | local `(−1)^{i.toNat}`: `2`, `1`; library `Int.negOnePow`: `2`, `1` | agree on `0 ≤ i ≤ 2d` | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.4 | MotivesAndAlgebraicCycles §2.4 | yes (`main`; unchanged at this head) | yes: `cycleClassFromChern`, leading-term formula, uniqueness from first Chern classes, smooth-divisor support | supplier, earlier in the merge order |
| §1.4 | MotivesAndAlgebraicCycles §2.7 | yes (`main`; the sentence naming its cycle map is added by this pull request) | yes: the cycle map is `cycleClassFromChern` for the Kummer first Chern class of EtaleCohomologyFoundations §0.9 | same pull request |
| §1.4 | SchemeAndStackFoundations §5.4 | yes (`main`; same at this head) | yes: Chow Chern classes, Whitney sum, splitting principle, Chern character | supplier on `main` |
| §1.4, Check 2 | MotivesAndAlgebraicCycles §2.4 | yes | yes: the `r = 1` leading term gives `c₁([O_C]) = 3h` | |
| Layer 1, Dependencies | MotivesAndAlgebraicCycles §§2.4 and 2.7 | yes | yes | |
| Exact supplier contracts, From MotivesAndAlgebraicCycles | MotivesAndAlgebraicCycles §§2.4 and 2.7 | yes | yes | its Downstream consumers names §1.4 |

- Source locators checked against the text: 5, all in Milne-LEC v2.21 (Lemma 23.1 at Milne-LEC line 5324, p. 138; §23 cycle map, line 5341, p. 139; Theorem 23.3 and the Chern relation, lines 5375–5393, p. 140; Theorem 23.4, line 5459, p. 142). These are the locators of §§1.1–1.2 that §1.4 rests on, plus C01's; all exact.
- Seeded sample: §§1.1 and 1.2 were checked as inputs of §1.4 (above). The other 13 targets lie in text that the change neither touches nor affects, and were not checked. The README flags no locator as unverified, and §1.4 adds none.
- Library declarations opened at the pins: `TauCeti.gradedEulerChar` and `TauCeti.gradedDelta` (`TauCeti/LinearAlgebra/Graded/FrobeniusDuality.lean`). §1.4's only backticked name, `cycleClassFromChern`, is MotivesAndAlgebraicCycles' proposed name, not a declaration of this roadmap's `Suggested.lean`.
- Cross-roadmap citations resolved: 6 (the table above). The scopes of EtaleCohomologyFoundations §§0.9 and F.6 were read for the regular-immersion class.
- Record: against the merge base, 0 layers and 0 headings are removed or retitled, 2 headings are added (§1.4 and `### From MotivesAndAlgebraicCycles`), and 0 Lean declarations change.
- Elaboration of `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/Suggested.lean` with `lake env lean`: 7 `sorry` warnings and no error; no `set_option` and no sorried data. The elaborated type of every declaration was compared with the README. Of the three flagged binder drops, two are `[Category C]`, present under another universe name. The third is `FiniteDimensional` on `gradedDelta`, which `LinearEquiv.det` does not need and `poincareReciprocityExport` carries. All three are in untouched text, so there is no remark.
- Dependency check: `depcheck: 33 roadmaps, 141 edges, 0 problem(s)`, with no UPWARD or CYCLE line. MotivesAndAlgebraicCycles (merge order 99) is before this roadmap (116), and both are on `main`. The automatic checks all passed; the only note is the bare `import Mathlib`, which is form and is not raised.
- The pull request's text: the description's sentences on §1.4, the bookkeeping lines and the order of supply agree with the head. "§1.3 is unchanged" is true. No locator is added to this folder.

Downstream use: not run; this is a review of a change. The one new statement, weilCycleClassAgreement, has 5 clauses: `X` smooth projective over perfect `k` → SchemeAndStackFoundations carriers; `cl_X(α)` with `ℤ_ℓ` → §1.3; limit, rationalization and base change → §1.3's passage to the limit, with EtaleCohomologyFoundations §§F.4–F.6 of the supplier contracts; Weil cycle map → MotivesAndAlgebraicCycles §2.7; `cycleClassFromChern` → MotivesAndAlgebraicCycles §2.4.

Overlap check: read EtaleCohomologyFoundations, LefschetzPencilsAndVanishingCycles and ClassicalAdicEtaleCohomology (the closest lists), and MotivesAndAlgebraicCycles for the changed object. EtaleCohomologyFoundations §0.9 owns the regular-immersion class that §1.1 uses for smooth `Z`. MotivesAndAlgebraicCycles owns the Weil realization and `cycleClassFromChern` (§§2.4, 2.7), including §2.7's identification for smooth subvarieties, which §1.4 does not restate as its own target. This roadmap owns the singular-cycle classes of §1.1 and the comparison of §1.4 for every cycle. No other roadmap on `main` or in the open list states that comparison. Nothing else is shared.

Source independence: changed passages only. 5 changed passages (the statement of §1.4, its route, its two Checks, the Scope sentence, the supplier-contract paragraph) were compared with 1 source, Milne-LEC §23, pp. 138–142, the source that treats the comparison. Nothing is shared: Milne gives no proof, and his Chern-class map is built through the graded `K`-group, which the route does not follow. The largest share of locators is [BBD-1982], 79 of 323 bracketed citations. The diff adds no layer (§1.4 is a new section at the end of Layer 1), so the arrangement was not compared.

Research link: §1.4 is the comparison of the directly defined étale cycle map with Grothendieck's Chern-class cycle map (Grothendieck 1958, as Milne-LEC Theorem 23.4 states it). That comparison makes the ℓ-adic realization of MotivesAndAlgebraicCycles §2.7 a classical Weil cohomology, the setting of homological equivalence and the standard conjectures. This rests on the README, MotivesAndAlgebraicCycles §§2.2–2.7 and Milne-LEC.

## Not verifiable

- none

## Source issues

- **Misprint** in Milne-LEC at §23, p. 141: the map from cycles to `K(X)` is written as the alternating sum of the Chern characters of a resolution, which lands in cohomology; it should be the alternating sum of the classes `[E_i]` in `K(X)`; affects nothing (the author's note on p. 142 flags it).

## For the human reviewers

- none
