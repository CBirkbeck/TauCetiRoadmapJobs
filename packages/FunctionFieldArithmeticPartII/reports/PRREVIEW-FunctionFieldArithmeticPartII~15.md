# Review of FunctionFieldArithmeticPartII (pull request #6714 at abaf36a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `4600424`. The change adds one sentence to §10.14 and updates three pointers (the §10.14 *Needs* line, the Layer 10 Dependencies and the FunctionFieldArithmetic supplier note), all naming the new FunctionFieldArithmetic §4.11 as the source of the quadratic idele character. This review checked those passages and the later Layer 10 sections that use η (§§10.17, 10.20, 10.22, 10.24, and the Summary). The identification of η with §4.11's η_(F′/F) is correct: §4.11 covers this cover (F′ = k(X′) is a separable quadratic field because p is odd and X′ is geometrically connected), and on the 𝔽₃ double cover s² = t the split and inert values, the ramified unit values and the reciprocity products all agree between the two sections. There are no findings; there is one small correction in affected text, three small corrections on untouched text (titled `Untouched text:`, for a separate pull request), and one format note, none blocking. Nothing is left for a human to decide.

## C01 — §10.17 still credits η_(F′/F) to FunctionFieldArithmetic §0.1, which does not construct it

The opening paragraph of §10.17 (README line 9168) says that "FunctionFieldArithmetic §0.1's arithmetic reciprocity gives η_(F′/F)". A reader who follows that pointer finds only the degree conventions and constant-field reciprocity: §0.1, item 2, gives the image of an idele class in `Gal(𝔽_{q^r}F/F)`, not the quadratic character of a ramified double cover. This change makes FunctionFieldArithmetic §4.11 the section that defines the character, and §10.14, which §10.17 cites, now says so. So §10.17 points to a different section for the same object. Nothing is unowned, because §10.17's *Needs* line already lists FunctionFieldArithmetic §§2–4. A possible wording: "FunctionFieldArithmetic §4.11 gives η_(F′/F):F×\A_F×→{±1}, with the arithmetic normalisation of §0.1, …".

## C02 — Untouched text: five supplier gaps inherited from main

These five supplier gaps, written as `gap:` tokens, were on `main` before this change:
- §2.9 (README lines 2610 and 2627): `coherent-site-universe-lifts` and `invertible-sheaf-universe-lifts`;
- §2.13 (line 2698) and the Layer 2 Dependencies (line 2751): `finite-diagonalizable-coarse`;
- §5.23 (line 7298): `zero-dimensional-dm-residual-gerbes`;
- §8.0 (line 8197): `normal-proper-hyperplane-covers`.

The matching five "What … must provide" lines are under Exact supplier contracts (lines 9496–9540). They leave those statements with no owner. The repair, for a separate pull request: state each one as a new section at the end of the supplier layer the gap names, and cite that section. The supplier sections are SchemeAndStackFoundations §§1.18, 1.20 and 1.23, AlgebraicVectorBundles L0A–L0B, and the run of EtaleCohomologyFoundations §F.0.2. Alternatively, state a gap in this roadmap if it is special to it.

## C03 — Untouched text: about 620 locators carry line numbers of a plain-text extraction

Throughout the README, source locators give a line number alongside the theorem and page. An example is the source line of §10.14 (README line 9118), "line 7896 — A.3.4, p. 525". No reader of the published paper or of the arXiv version can use those numbers. Proposition A.12 is on printed p. 525 of the Annals paper, which the locator already gives. The repair, for a separate pull request: delete "line N" from each locator and keep the theorem, section or printed page that it already carries.

## C04 — Untouched text: two Tau Ceti names in the *Needs* line of §3.157 do not exist at the pin

The *Needs* line of §3.157 (README line 5941) names `TauCeti.AlgHom.instGroup` and `TauCeti.AlgHom.convInv_apply`. Neither exists in the pinned Tau Ceti, and no `convInv_apply` lemma exists in Mathlib either. The pinned `TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean` declares the convolution inverse `f⁻¹ = f ∘ S` and the group structure as the instances `AlgHom.convInvOfSemiring` and `AlgHom.convGroupOfSemiring`, in namespace `AlgHom`. A reader who searches for the cited names finds nothing. Name those two instances instead.

## N01 — In the FunctionFieldArithmetic supplier note, the letter E has two meanings

In the same paragraph, the supplier note uses E for the quadratic étale algebra (η_(E/F)) and for §4.8's divisor E(b). Writing η_(F′/F) directly, or using another letter for the algebra, would avoid the clash.

## Verified sound

Adversarial table: one row for each statement the change adds or alters, for each section a remark touches, and for each headline of `Suggested.lean`.

| statement | instances tried | this roadmap | supplier or source | result |
|---|---|---|---|---|
| §10.14: η is §4.11's η_(F′/F), split and inert values | s²=t over 𝔽₃, R={0,∞}; x=1, x=−1 | η(π_1⁻¹)=+1; η(π_(−1)⁻¹)=−1 (−1 nonsquare in 𝔽₃) | §4.11 Check: η(ϖ)=1 iff c square; c=1 gives +1, c=2 gives −1 | agree |
| §10.14 ↔ §4.11: triviality on principal ideles | ideles t, t+1, t−1 | component values from §10.14's Checks | t: (−1)(−1)=1; t+1: (−1)(−1)(+1)=1; t−1: (+1)(−1)(−1)=1 | agree |
| §10.14, Check 2: degree-two points | t²−t−1, t²+1 over 𝔽₃ | N(t)=−1, so nonsquare in 𝔽₉: −1; N(t)=1, so square: +1 | principal products: (−1)(+1)(−1)=1 and (+1)(+1)(+1)=1 | agree |
| §10.14, Check 3: ramified units | units with residue −1 and 1 at t=0, q=3 | −1 and +1 | ClassicalArithmeticCompletion §1.14 tame formula at n=2: ū^(−(q−1)/2) gives −1 and +1; §4.11 Check gives (−1)^((q−1)/2)=−1 | agree |
| §10.14 with R empty | ν étale, X′ geometrically connected | Q = Pic(X) | §4.11: η unramified everywhere, a character of Pic(X) | agree |
| §10.14 excluded input | constant cover X⊗𝔽₉ | excluded: X′ not geometrically connected | §4.11 Check: η=(−1)^deg, a constant character | excluded by hypothesis; consistent |
| §4.11's hypotheses against this use | F′=k(X′), p odd | separable quadratic field | §4.11 asks for E a separable quadratic field or F×F | covered |
| sign convention π against π⁻¹ | x=−1 | η(π⁻¹)=−1 | η(π)=−1, since η takes values ±1 | no conflict |
| supplier note: η_(E/F) trivial on F^×, +1 split, −1 inert | §4.11 text, quadratic-character paragraph | as stated | "trivial on Fˣ"; η(ϖ_v)=1 split, −1 inert | agree |
| YZ19 locator of §10.14 | A.3.4 and proof of Proposition A.12, p. 525 | F′=k(X′); η(π_x⁻¹)=±1 at split and inert x | YZ19 defines η_(F′/F) on F^×\A^×/O^×_√R with these values | supports |
| §10.17 pointer (affected) | §0.1, item 2 | "§0.1's arithmetic reciprocity gives η_(F′/F)" | §0.1 gives only constant-field reciprocity, φ^(deg a) | C01 |
| headline `rootChartComparison_injective_iff` | A=ℤ, n=2, f=2 and f=0; n=1 | matrix of Θ on bases {1,t,s,ts} and {1,h}⊗{1,t} has determinant ±f | f=2: injective; f=0: not injective; n=1: isomorphism | agree |
| headline `rootChartComparison_surjective_iff` | A=ℤ, n=2, f=2 and f=−1 | determinant ±2 is not a unit; ±1 is a unit | not surjective for f=2, bijective for f=−1, as n=1 ∨ IsUnit f says | agree |
| headline `rootChartCoaction_eq_includeRight_iff` | n=2; b=t; b=a∈A | δ(t)=h⊗t≠1⊗t; δ(a)=1⊗a | the coefficient of h^i⊗t^i in δ(b) is b_i, so b is fixed iff b∈A | agree |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.14 | ClassicalArithmeticCompletion §1.14 | yes, main | yes: tame formula at n=2 gives the residue Legendre symbol on units; local fields of either characteristic | item already on main |
| §10.14 | FunctionFieldArithmetic §0.1 | yes, main | yes: arithmetic Frobenius normalisation of reciprocity | |
| §10.14 | FunctionFieldArithmetic §§2–4 | yes | yes: ideles (§2.1), local Artin (§§4.1–4.2), ray characters and covers (§§4.5, 4.10) | |
| §10.14 | FunctionFieldArithmetic §4.11 | yes, this head | yes: η_(E/F) for a quadratic étale E, trivial on F^×, ±1 at split and inert places, kernel N(C_E) | added by this pull request |
| Layer 10 Dependencies | SchemeAndStackFoundations §3.5 | yes, main | yes: norms of invertible sheaves | item already on main |
| Layer 10 Dependencies | FunctionFieldArithmetic §§0.1, 4.1–4.2, 4.5, 4.8–4.11 | yes | yes | 4.11 added by this pull request |
| Layer 10 Dependencies | ClassicalArithmeticCompletion §1.14 | yes | yes | |
| supplier note | FunctionFieldArithmetic §2.1 | yes | yes: divisor lattices in the completed adeles | |
| supplier note | FunctionFieldArithmetic §§0.1, 4.1–4.2, 4.5 | yes | yes | |
| supplier note | FunctionFieldArithmetic §§4.5–4.10 | yes | yes: ray characters, rigidified Picard objects, ray covers | |
| supplier note | FunctionFieldArithmetic §4.8 | yes | yes: b ↦ O(D) with rigidification b_v⁻¹, matching the stated inversion | |
| supplier note | FunctionFieldArithmetic §4.11 | yes, this head | yes: trivial on principal ideles, +1 split, −1 inert | added by this pull request |

- Source locators checked against the text: 1 (YZ19 A.3.4 and the proof of Proposition A.12, printed p. 525). None of the 15 seeded sample targets falls in the changed or affected passages, so none of them was checked in this review of the change.
- Record check: at the merge base and at this head the README has the same 10 layers, with no layer or heading removed, retitled or added. This folder's README is byte-identical to its version in #6292, as the description claims.
- Library declarations opened: `AlgHom.convInvOfSemiring` and `AlgHom.convGroupOfSemiring` (`TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean`), `TauCeti/Algebra/HopfAlgebra/Antipode.lean`. `#check @` was run for all 6 `Suggested.lean` declarations: their types match README §§1.7, 1.17, 1.92, 1.93 and 2.3, and no binder is lost. The file is unchanged by this pull request.
- Cross-roadmap citations resolved: 12 rows above. The FunctionFieldArithmetic sections cited were read at this head; ClassicalArithmeticCompletion and SchemeAndStackFoundations were read on main.
- Dependency check: `depcheck: 37 roadmaps, 151 edges, 0 problem(s)`. FunctionFieldArithmetic is at position 396 of the merge order, before this roadmap at 428, and §4.11's *Needs* line cites nothing in this roadmap.
- Automatic checks: all pass for this folder; the five inherited gaps are C02. Elaboration with `lake env lean` of `Suggested.lean` gives three `sorry` warnings and nothing else.
- Overlap check: read AlgebraicModuliForArithmeticGeometry on main (its five open multi-roadmap revisions were not read separately), NeronModelsAndSemistableAbelianVarietiesPartII and StableReductionPartII. None of them owns the quadratic idele character of a function-field double cover, the only object the change touches; its owner is FunctionFieldArithmetic §4.11, cited here. AlgebraicModuliForArithmeticGeometry's root gerbe of an invertible sheaf is untouched by the change. Across all open roadmap pull requests, η_(F′/F) occurs only in this roadmap's text and in FunctionFieldArithmetic.
- Downstream use: not run, since this is a review of a change.

Source independence: changed passages only. 4 passages were compared with 1 source (YZ19, A.3.4 and Proposition A.12, p. 525) and with the text of FunctionFieldArithmetic §4.11; they share nothing beyond the notation η_(F′/F) and the split and inert values. The largest share of locators is TV17, about 243 of some 620. Contents were not compared, because no layer was added, removed or reordered.

Research link: Layer 10's quadratic trace comparison is Proposition A.12 of Yun–Zhang (Shtukas and the Taylor expansion of L-functions II, Annals 2019), the geometric class field theory input of their ramified Taylor-expansion theory. Layers 1–3 develop Talpo–Vistoli's infinite root stacks (2017), which the README ties to Bresciani's section-conjecture arguments (2024). This rests on the README summary, its Downstream consumers and YZ19 A.3.4.

## Not verifiable

- none

Automatic checks set aside as false positives: when the checks were rerun by hand, the check for changes outside the roadmap folder counted the edits to AnalyticNumberTheoryPartI, ClassFieldTheory, FunctionFieldArithmetic and IdelicReciprocityCountsAndCyclotomicClassGroups. Those are folders this pull request revises, and each has its own review.

## Source issues

- none

## For the human reviewers

- none
