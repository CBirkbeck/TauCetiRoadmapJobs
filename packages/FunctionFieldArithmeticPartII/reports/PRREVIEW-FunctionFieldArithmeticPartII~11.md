# Review of FunctionFieldArithmeticPartII (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `c50442c`. The roadmap is accepted. §10.14 now identifies its quadratic idele character with the η_(F′/F) of FunctionFieldArithmetic §4.11 and adds §4.11 to its *Needs:* line. The identification is correct: it was computed at split, inert and branch places of s² = t over 𝔽₃ and on a principal idele, §4.11's hypotheses cover the double cover, and FunctionFieldArithmetic comes earlier in the merge order. There are five small corrections and no format notes. One correction concerns the change: the supplier contract and Layer 10's Dependencies do not name §4.11. The other four concern untouched text and belong in a separate pull request. Nothing is left for a human to decide.

## C01 — The FunctionFieldArithmetic supplier contract and Layer 10's Dependencies do not name §4.11, which §10.14 now needs

Someone who checks either list to see what this roadmap takes from FunctionFieldArithmetic will not find that Layer 10's quadratic character now comes from §4.11. The contract under *From TauCetiRoadmap.FunctionFieldArithmetic* (README line 9530) names §2.1, §§0.1, 4.1–4.2 and 4.5, and §§4.5–4.10. Layer 10's Dependencies (line 9444) name §§0.1, 4.1–4.2, 4.5 and 4.8–4.10. Only §10.14's *Needs:* line names §4.11.

Two additions would fix this:
- in the contract's first sentence, a clause such as "and §4.11's quadratic character η_{E/F} of a quadratic étale algebra";
- in the FunctionFieldArithmetic range of Layer 10's Dependencies, "4.11".

The description says that the supplier contracts and Dependencies name the new sections. These two additions would make that sentence true of this folder as well.

## C02 — Untouched text: §10.17 says η_(F′/F) comes from FunctionFieldArithmetic §0.1, which does not state it

In README line 9168, §10.17 reads "FunctionFieldArithmetic §0.1’s arithmetic reciprocity gives η_(F′/F)". §0.1 does two things: it compares idele degrees, and it computes the reciprocity map on constant-field extensions (its items 1 and 2). The quadratic character of a geometric double cover is stated in FunctionFieldArithmetic §4.11, as §10.14 now says. As a result, two sections of the same layer give the same character two different sources. The sentence could read: "FunctionFieldArithmetic §4.11 gives η_(F′/F), with §0.1's arithmetic normalisation".

## C03 — Untouched text: the *Needs:* line of §3.157 names two Tau Ceti declarations that do not exist at the pin

An implementer who looks up `TauCeti.AlgHom.instGroup` or `TauCeti.AlgHom.convInv_apply` (README line 5941) will find nothing. The pinned Tau Ceti has no `convInv_apply` and no group instance on convolution in a `TauCeti.AlgHom` namespace. The convolution group of algebra maps out of a Hopf algebra exists under these names:
- Tau Ceti `AlgHom.convGroupOfSemiring` and `AlgHom.convInvOfSemiring`, with the pointwise formula `WithConv.algHom_inv_apply` (`TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean`);
- Mathlib `AlgHom.convGroup` (`Mathlib/RingTheory/HopfAlgebra/Convolution.lean`), under its commutativity hypotheses.

Citing these names instead would fix the line.

## C04 — Untouched text: source locators give line numbers of a text extraction that readers do not have

More than 450 locators in the README have the form "[source] line N". Among them are 201 for TV17 and 127 for YZ19, including "[YZ19] line 7896" at §10.14 (line 9118) and at five other Layer 10 sections. Someone holding the published paper cannot resolve a line number. All but three of these locators already give the source's own theorem, section or printed page after the line number, for example "A.3.4, p. 525, first paragraph and proof of Proposition A.12" at §10.14. Deleting "line N" fixes those. For the three that end at the line number, the fix is to give the theorem, section or printed page.

## C05 — Untouched text: five supplier gaps remain in the README as "What … must provide" contracts

The README has five open gaps:
- `gap:coherent-site-universe-lifts` and `gap:invertible-sheaf-universe-lifts` (§2.9);
- `gap:finite-diagonalizable-coarse` (§2.13 and Layer 2's Dependencies);
- `gap:zero-dimensional-dm-residual-gerbes` (§5.23);
- `gap:normal-proper-hyperplane-covers` (§8.0).

Their contracts are at lines 9496–9500, 9514 and 9540. Until they are filled, these inputs have no owner. A separate pull request could state each one as a new section at the end of the supplier layer the contract names, and cite it:
- SchemeAndStackFoundations Layer 1 for the three SchemeAndStackFoundations gaps;
- AlgebraicVectorBundles Layer L0;
- EtaleCohomologyFoundations, after F.0.4 in the F.0 run.

A gap that only this roadmap needs could instead be stated here. For the residual-gerbe gap, StackPointsAndResidualGerbes, on main, owns residual gerbes and should be read first, in case it already states the result.

## Verified sound

| statement | instances tried | values computed (this roadmap / supplier or source) | result | change |
|---|---|---|---|---|
| §10.14: η is FunctionFieldArithmetic §4.11's η_(F′/F), F′ = k(X′) | s² = t over 𝔽₃, R = {0, ∞}; x = 1 and x = −1 | §10.14: +1, −1; §4.11 Check (c a square ⇔ +1): +1, −1; YZ19 Prop. A.12: split +1, inert −1 | agree | none |
| §10.14: η on units at x ∈ R | branch point 0, units with residue −1 and 1, q = 3 | norms a²−tb² have square residue: η₀(−1)=−1, η₀(1)=+1; ClassicalArithmeticCompletion §1.14 tame formula at n=2, v(b)=1: ū⁻¹ gives −1, +1 | agree | none |
| §10.14: trivial on principal ideles (via §4.11) | principal idele t, same cover | components at 0 and ∞: (−1)^((3−1)/2) = −1 each; elsewhere t is a unit at unramified places, 1; product +1 | agree | none |
| §10.14 second Check (degree-two points) | t² − t − 1 and t² + 1 over 𝔽₃ | values at 0,1,2: (−1,−1,1), (1,2,2), so irreducible; N(t)=−1, 1; a∈𝔽₉ square ⇔ N(a)=a⁴=1: inert −1, split +1 | Check true | none |
| §4.11 hypotheses against §10.14 | p = 2; R = ∅; constant extension 𝔽₉F/F | p ≠ 2 makes F′/F separable; X′ geometrically connected makes F′ a field with constants k, excluding 𝔽₉F; R = ∅: η unramified everywhere | covered | none |
| normalisation | arithmetic in §4.11 against inverse uniformizer and geometric Frobenius in §10.14 | η is ±1-valued, so η(π) = η(π⁻¹); at x = −1 over 𝔽₃ both give −1 | no sign issue | none |
| FunctionFieldArithmetic supplier contract and Layer 10 Dependencies | README lines 9444 and 9530 | they list §§0.1, 2.1, 4.1–4.2 and 4.5–4.10; §4.11 is absent; §10.14's *Needs:* lists it | incomplete | C01 |
| §10.17's source for η | FunctionFieldArithmetic §0.1, items 1–2 | idele degrees; constant-field reciprocity a ↦ φ^(deg a); no quadratic character of a geometric extension | wrong pointer | C02 |
| §3.157 *Needs:* names | Tau Ceti and Mathlib at the pins | `convInv_apply`: no occurrence; Tau Ceti `AlgHom.convGroupOfSemiring` (FunctorOfPoints.lean:129), `WithConv.algHom_inv_apply` (:119); Mathlib `AlgHom.convGroup` (Convolution.lean:169) | names absent | C03 |
| `Suggested.lean` (unchanged) | elaboration at the pins | exit 0; only `declaration uses sorry` at lines 89, 97 and 107 | builds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.14 | ClassicalArithmeticCompletion §1.14 | yes, on main ("The degree-n norm-residue symbol of a nonarchimedean local field") | yes: at n = 2 its tame formula gives the residue Legendre symbol on units against b with v(b) = 1 | not changed by this pull request |
| §10.14 | FunctionFieldArithmetic §0.1 | yes | yes: arithmetic normalisation, π_x ↦ φ_x, inverted for geometric Frobenius | — |
| §10.14 | FunctionFieldArithmetic §§2–4 | yes (Layers 2–4) | yes: ideles, local and global Artin maps, norm quotients | the range also takes in §4.11 |
| §10.14 | FunctionFieldArithmetic §4.11 | yes, added to FunctionFieldArithmetic by this pull request | yes: η_{E/F} for a separable quadratic field E, trivial on Fˣ, kernel N(C_E), +1 split and −1 inert | the unit character at R comes from ClassicalArithmeticCompletion §1.14, not from §4.11 |

Downstream use: §10.20, the quadratic trace theorem named in the README summary, has 4 clauses:
- the double cover X′ → X with reduced branch divisor R → the standing hypotheses of §§10.14–10.24;
- the all-degree root-Picard character sheaf → §§9.10, 10.11 and 10.24;
- the idele description π_x⁻¹ ↔ O_X(x)^♮ → §§6.3 and 10.13;
- η_(F′/F) → FunctionFieldArithmetic §4.11, through §10.14.

Overlap check: read AlgebraicModuliForArithmeticGeometry (on main and at its open heads), NeronModelsAndSemistableAbelianVarietiesPartII (on main and open) and StableReductionPartII (on main). None of them shares an object with the changed text. A search of main and the open heads for η_(F′/F) and for a quadratic idele class character found only this roadmap and a character over ℚ in HodgeClassesForJacquetLanglands. The function-field η_{E/F} has one owner, FunctionFieldArithmetic §4.11.

Source independence: changed passages only. One passage was compared, the rewritten first paragraph of §10.14, against one source, YZ19 A.3.4 and the proof of Proposition A.12 (YZ19 lines 7892–7916). The only shared wording is the notation η_{F′/F} and the words split and inert, which the mathematics forces. The largest share of locators belongs to TV17, 201 of 454 line-numbered locators. Contents were not compared, because the change adds, removes and reorders no layer.

Research link: Layer 10's quadratic trace theorem (§10.20), whose character §10.14 identifies, is Proposition A.12 of Yun–Zhang 2019, the geometric class field theory input to their ramified Taylor expansion of L-functions. Layers 1–3 build Talpo–Vistoli's 2017 infinite root stacks, whose DVR gerbes Bresciani 2024 uses. This rests on the README summary, its Downstream consumers section and YZ19 A.3.4.

- Source locators checked against the text: 2. YZ19 A.3.4 and Proposition A.12, pp. 525–526 (YZ19 lines 7880–7941), are as §10.14 states, including F′ = k(X′). The README's "p. 525" covers the statement; the proof ends on p. 526.
- Library declarations opened: Mathlib `AlgHom.convInv` and `AlgHom.convGroup` (`Mathlib/RingTheory/HopfAlgebra/Convolution.lean`:166, :169); Tau Ceti `AlgHom.convInvOfSemiring`, `WithConv.algHom_inv_apply` and `AlgHom.convGroupOfSemiring` (`TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean`:108, :119, :129).
- Cross-roadmap citations resolved: 4 on §10.14's *Needs:* line, plus ClassFieldTheory §7.2 (the local components of §4.11), FunctionFieldArithmetic Conventions, and the supplier contracts of FunctionFieldArithmetic and ClassicalArithmeticCompletion in this README. Internal citations §6.1 and §10.9 exist.
- Record: the merge-base README and the head have the same 10 layers. No heading or Lean declaration is removed, added or renamed.
- Dependency check of this README: `depcheck: 25 roadmaps, 109 edges, 0 problem(s)`. The same check on FunctionFieldArithmetic at this head reports `25 roadmaps, 115 edges, 0 problem(s)`. The merge order places FunctionFieldArithmetic at 390 and this roadmap at 422.
- Automatic checks: all passed. The bare `import Mathlib` was noted as a matter of form only.
- Elaboration of `TauCetiRoadmap/FunctionFieldArithmeticPartII/Suggested.lean`, which this pull request does not change: exit 0, with three `sorry` warnings and nothing else. The elaborated types of its six declarations show no lost binder.
- Open pull request #5417 also changes this folder and merges cleanly with this one. No id this README cites is dropped by an open pull request.

## Not verifiable

- None of the seeded sample (§§1.16, 1.50, 1.66, 1.68, 3.26, 3.29, 3.31, 3.54, 3.70, 3.77, 3.145, 3.147, 3.152, 3.169 and 7.6) lies in the changed or affected passages, so none was read against its source in this review of the change.
- That `TauCeti.AlgHom.instGroup` does not exist rests on a search of the pinned sources, not on a `#check`. Its sibling `TauCeti.AlgHom.convInv_apply` occurs nowhere at the pins.

## Source issues

- none

## For the human reviewers

- none
