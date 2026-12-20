# Review of EllipticCurveModularity (pull request #4629 at 7bbc75a)
**Verdict:** accepted

**Summary.** An incremental re-review of the 17 lines changed since `d6ad8f0`: the README and the docstring of `Suggested.lean` now refer to "the pinned Mathlib and Tau Ceti" instead of two superseded commits, three Tau Ceti paths and one declaration name are brought to the pin, and the docstring's sentence on what Tau Ceti has of Artin conductors is widened. Every changed name and path exists at the pin and the widened sentence is true there; the small correction of the previous review is repaired and the file elaborates. There is no finding. One small correction (the description's entry for this roadmap does not mention these corrections) and four format notes on untouched text remain, none blocking; nothing is left for the human reviewers to decide.

## C01 — The description's entry for this roadmap does not say that the supplier contracts and the docstring were corrected

The description's opening paragraph says "Text is moved, not rewritten, except the *Needs:* paragraphs … except where an entry below says otherwise", and the entry "EllipticCurveModularity: R29.1 → 4, R29.3 → 5. …" names the *In Tau Ceti:* line of §R29.3.2 and the change of `Suggested.lean` to `WeierstrassCurve.IsNewformOf`, nothing else. At this head the folder also differs from `main` in "Exact supplier contracts", in the source paragraph of "Quadratic base change factorization" and in the module docstring, so a reader of the entry takes those passages for main's.

A sentence at the end of the entry would do, in the form the entries for AutomorphicGaloisRepresentations and AdicCoefficientsAndComparisons use: "Some library references are also corrected: the supplier contracts and the docstring of `Suggested.lean` say "the pinned Mathlib and Tau Ceti" in place of two superseded commits; the contracts name `TauCeti.normCoeff_eq_sum_absNormFiber`, `Newforms/StrongMultiplicityOne/Basic.lean` and `EllipticCurve/LFunction/Basic.lean` (the last also in Layer R29.6); and the docstring says that Tau Ceti also has a lower-numbering Artin conductor for representations of a group acting on a local ring."

## N01 — Untouched text: the attachment headlines keep the prefix `IsNewformOf.` in the roadmap's namespace

`IsNewformOf.coeff_int`, `IsNewformOf.localPolynomial_eq`, `IsNewformOf.coeff_eq` and `IsNewformOf.exists_entire_completed_LSeries` are `TauCetiRoadmap.EllipticCurveModularity.IsNewformOf.*`, while their hypothesis is a `WeierstrassCurve.IsNewformOf`, so `h.coeff_int` does not resolve; the README still writes `IsNewformOf E F` (for example line 526) for the predicate line 517 names in full. A clause at line 465 saying that this is Tau Ceti's `WeierstrassCurve.IsNewformOf` would do.

## N02 — Untouched text: three links into ModularForms point at headings that no longer exist

README lines 492, 588 and 1377: the anchors `#layer-5-strong-multiplicity-one-and-the-eigenform-characterization`, `#layer-8g-galois-stability-the-character-field-and-rationality` and `#layer-7-l-functions` match no ModularForms heading.

## N03 — Untouched text: "Scope and ownership" names a consumer that is not a roadmap

README line 1611, "EllipticCurves Layer 7 and RankZeroOneBSD": the roadmap on `main` is RankZeroOneBSDPartII.

## N04 — Untouched text: §§R29.3.2 and R29.3.3 can only cite the conductor as the whole of Layer R29.4, whose Dependencies need Layer R29.3

The *Needs:* paragraphs of §R29.3.2 (line 513, "R29.4, used by the 37a1 Check only") and §R29.3.3 (line 558, "R29.4, **Conductor specialization**, for `N_E` (it uses nothing of R29.3)") need only the definition of `N_E`, but Layer R29.4 has no numbered sections, so the citation is of the layer, and line 870 makes that layer need "Layer R29.3 attachment and rationality". Read by sections this is a loop, although the mathematics has none, and the two parenthetical remarks stand inside *Needs:* paragraphs. Giving "The conductor and its semistable comparison" a section id of its own and citing that id would say what is meant.

## Previous findings

The previous report had no finding (R); its small correction, format notes and question are accounted for here.

- C01 (previous) — repaired: "At the pinned Mathlib and Tau Ceti, the Artin conductor of …" (docstring) and "The library reference points are the pinned Mathlib and Tau Ceti" (README line 1618); no commit hash is left in either file. The repair brings out C01 above.
- N01 (previous) — not repaired: the four theorems keep the prefix; carried as N01.
- N02 (previous) — not repaired: the three anchors stand at lines 492, 588 and 1377; carried as N02.
- N03 (previous) — not repaired: "consumers include EllipticCurves Layer 7 and RankZeroOneBSD"; carried as N03.
- Question (previous, order against the other pull request that changes this README) — answered by the description: "No order is fixed against a pull request listed under “Also changed by”: whichever of the two merges second is rebased onto the first", and #7218 is listed there for this roadmap.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `LFunction_LSeriesSummable` (Elliptic coefficient summability), through the contract's `summable_absNorm_rpow_ideal_iff` | K = ℚ at s = 1 and s = 2; the majorant exponent `Re s − 1/2` at `Re s = 3/2` | `∑ n⁻¹` diverges, `∑ n⁻² = π²/6`: summable iff `1 < s`, as the pin states; `3/2 − 1/2 = 1`, the boundary, so the strict `3/2 < Re s` is needed | holds; contract sentence "exactly for t>1" agrees with the pinned statement | none |
| Contract name `normCoeff_eq_sum_absNormFiber` (changed) | K = ℚ, n = 6; K = ℚ(i), n = 2, 3, 5 | fibre of ideals of norm n: 1 ideal; 1, 0, 2 ideals, so the coefficient is a sum of 1, 1, 0, 2 values (finite, empty sum 0 at n = 3) | the pinned theorem is a finite sum over `Ideal.absNormFiber`; old name `normCoeff_eq_sum_normFiber` occurs nowhere at the pin | none |
| Contract row for `Newform.level_eq_and_coe_eq_of_forall_notMem_prime_eigenvalue_eq` (path changed) | N = M with both characters trivial; N = 11, M = 37 | pinned hypothesis: characters agree modulo `lcm N M`, eigenvalues agree at primes coprime to N and M outside a finite S; conclusion N = M; 11 ≠ 37 so the two forms differ at infinitely many primes | row states the pinned hypotheses; file is `StrongMultiplicityOne/Basic.lean` | none |
| Docstring: what Tau Ceti has of Artin conductors (changed) | characters; a representation of a finite group acting on a local ring; an ℓ-adic representation of `Gal(ℚ̄/ℚ)` | `artinConductorExponent K L χ` for a homomorphism of the Galois group of a finite extension of local fields; `Representation.lowerArtinConductor ρ S : ℚ` weighted by `#Gᵢ/#G₀`; nothing global or ℓ-adic | sentence true at the pin; "cannot be stated here" stands | none |

The rows of the previous review, of `d6ad8f0`, stand for the untouched statements.

- Changed passages: five README lines (one in the source paragraph of "Quadratic base change factorization", four in "Exact supplier contracts") and one docstring paragraph of `Suggested.lean`. No section, target, source, layer, Lean statement or supplier citation is added or changed, so there is no table of supplier citations: the changed lines cite library files and declarations only.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): `TauCeti.normCoeff_eq_sum_absNormFiber` (`NumberTheory/ArithmeticDirichletSeries/NormCoeff.lean`), `normCoeff_convolution` (`Convolution/Basic.lean`), `summable_absNorm_rpow_ideal_iff` (`Convergence.lean`), `Newform.level_eq_and_coe_eq_of_forall_notMem_prime_eigenvalue_eq` (`NumberTheory/ModularForms/Newforms/StrongMultiplicityOne/Basic.lean`), `Newform.eq_of_forall_notMem_eigenvalue_eq` (`StrongMultiplicityOne/Nebentypus.lean`), `WeierstrassCurve.isMultiplicative_LFunction`, `LFunction_apply_one`, `analyticOrderAt_ne_top_of_isContinuationOn` (`AlgebraicGeometry/EllipticCurve/LFunction/Basic.lean`), `quadraticTwist`, `isElliptic_quadraticTwist`, `quadraticTwistPointEquiv`, `quadraticTwistPointEquiv_map_eq_quadraticCharacter_smul_map` (`QuadraticTwist/Basic.lean`), `WeierstrassCurve.IsSemistable` (`MinimalModel/Semistable.lean`), `algorithmicConductor` (`TateAlgorithm/Reduction/Conductor.lean`), `Representation.lowerArtinConductor` (`RingTheory/LocalRing/RamificationGroup/ArtinConductor.lean`), `artinConductorExponent` (`NumberTheory/LocalField/Herbrand/ArtinConductor.lean`): 16; Mathlib `AlgebraicGeometry/EllipticCurve/LFunction.lean` and `NumberTheory/LSeries/Convolution.lean` exist: 2.
- Source locators: none in the changed passages. Of the seeded sample, "Elliptic coefficient summability" and "Quadratic base change factorization" are the targets the changed lines serve; the change there is a file path and a declaration name, and no locator is touched.
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings and nothing else; no `set_option`, no sorry'd data; no statement changed since `d6ad8f0`.
- Dependency check: `depcheck: 53 roadmaps, 190 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `CYCLE: EllipticCurveModularity.R29.3.2 -> EllipticCurveModularity.R28.6.2 -> EllipticCurveModularity.R29.3.2`, `sections: 1 finding(s)`; set aside below, with N04.
- Pull request text, read in full at this head: the title and the entry for this roadmap agree with the head except as C01 says (nine headings gain the ids R29.1.1–R29.1.4 and R29.3.1–R29.3.5; one Lean definition removed; no layer removed or retitled). The opening paragraph's account of the reported cycle agrees with the README (lines 513, 702 and 870). Every file the pull request changes lies under one of its own roadmap folders.
- Overlaps: no cited id is dropped and none is defined only by an open revision; the order against the other pull request that changes this README is stated in the description (see "Previous findings").

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AlgebraicModularFormsAndSerreWeights, EllipticCurveModularityTotallyReal; the change adds no object and nothing is owned twice.

Source independence: changed passages only: 2 changed passages (the contract lines, the docstring paragraph) hold library names and one sentence about the library, no source prose; compared with 0 sources, none shared. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the modularity theorem for elliptic curves over ℚ with its equivalent forms (newform of level N_E, J₀ quotient, parametrisation, functional equation), as in Serre 1987 §4.6 and Darmon–Diamond–Taylor 2007 §3.6; existence is the `K=ℚ` case of EllipticCurveModularityTotallyReal §4.4. Rests on the README and that supplier's text.

Scope: mainstream mathematics — number theory; the pull request revises a roadmap on main and adds no section, target or source. The attachment relation and the newform formulation are Serre, Duke Math. J. 54 no. 1 (1987), §4.6 (journal and year read from the article's first page); no cited author is the pull request's author; the pinned Tau Ceti already has the predicate.

## Not verifiable

- The counts of `check_sections.py` lines in the description's opening paragraph (10 CYCLE, 702 UNRESOLVED, … against the merge base): the script was not run over the whole tree.
- Whether the heads of this pull request and of the other one that changes this README conflict: no checkout of the other head was read; the description states the order either way.

Automatic checks set aside as false positives: the section check prints a cycle through a section "R28.6.2" of this roadmap, which does not exist: it is the bold citation of FaltingsFinitenessAndIsogenyTheorems §R28.6.2 that begins line 702, inside the unsectioned Layer R29.4, read as a unit of that layer. Joining that line to the one before moves the report to the next bold citation that begins a line (§§6.1–6.3), and taking the Check-only citation out of §R29.3.2 moves it to §R29.3.3. What is behind it is the layer-level citation of N04, which is marked as used by a Check only or as using nothing of R29.3; the text is unchanged since the previous review.

## Source issues

- none

## For the human reviewers

- none
