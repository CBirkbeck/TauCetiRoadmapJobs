# Review of EllipticCurveModularity (pull request #4629 at a634f00)
**Verdict:** accepted

**Summary.** An incremental re-review of the 13 lines changed since `ff00df2`: three lists of AbelianSchemesAndArithmeticModuli sections gain their `§§`, the Dependencies of Layer R29.4 cite §§R29.3.2 and R29.3.4 in place of the whole of Layer R29.3, and two remarks leave the *Needs:* paragraph of the Dependencies of Layer R29.3. Every changed citation resolves to a section that states what is used, the stated needs have no cycle, and the file elaborates. There is no finding. One small correction (carried, on the description) and four format notes remain, none blocking; nothing is left for the human reviewers to decide.

## C01 — The description's entry for this roadmap does not say that the supplier contracts and the docstring were corrected

The description's opening paragraph says "Text is moved, not rewritten, except the *Needs:* paragraphs and what the entries below name", and the entry "EllipticCurveModularity: R29.1 → 4, R29.3 → 5, R29.4 → 4. …" names the conductor citation of §R29.3.3, the moved 37a1 Check and the change of `Suggested.lean` to `WeierstrassCurve.IsNewformOf`. At this head the folder also differs from `main` in "Exact supplier contracts", in the source paragraph of "Quadratic base change factorization" and in the module docstring, so a reader of the entry takes those passages for main's.

A sentence at the end of the entry would do: "Some library references are also corrected: the supplier contracts and the docstring of `Suggested.lean` say "the pinned Mathlib and Tau Ceti" in place of two superseded commits; the contracts name `TauCeti.normCoeff_eq_sum_absNormFiber`, `Newforms/StrongMultiplicityOne/Basic.lean` and `EllipticCurve/LFunction/Basic.lean` (the last also in Layer R29.6); and the docstring says that Tau Ceti also has a lower-numbering Artin conductor for representations of a group acting on a local ring."

## N01 — The attachment headlines keep the prefix `IsNewformOf.` in the roadmap's namespace

`IsNewformOf.coeff_int`, `IsNewformOf.localPolynomial_eq`, `IsNewformOf.coeff_eq` and `IsNewformOf.exists_entire_completed_LSeries` are `TauCetiRoadmap.EllipticCurveModularity.IsNewformOf.*`, while their hypothesis is a `WeierstrassCurve.IsNewformOf`, so `h.coeff_int` does not resolve; the README still writes `IsNewformOf E F` (line 465) for the predicate the *In Tau Ceti:* line of §R29.3.2 names in full. A clause at line 465 saying that this is Tau Ceti's `WeierstrassCurve.IsNewformOf` would do.

## N02 — Untouched text: three links into ModularForms point at headings that no longer exist

README lines 492, 583 and 1388: the anchors `#layer-5-strong-multiplicity-one-and-the-eigenform-characterization`, `#layer-8g-galois-stability-the-character-field-and-rationality` and `#layer-7-l-functions` match no ModularForms heading (its Layers 5 and 7 are now "cross-level strong multiplicity one" and "sharp L-series convergence").

## N03 — Untouched text: "Scope and ownership" names a consumer that is not a roadmap

README line 1622, "EllipticCurves Layer 7 and RankZeroOneBSD": the roadmap on `main` is RankZeroOneBSDPartII, as line 1510 writes it.

## N04 — The Dependencies of Layer R29.4 do not list the same suppliers as its sections

Line 883 now cites §§R29.3.2 and R29.3.4, as the sections do. The rest of the paragraph still differs from the sections' own *Needs:*: it lists ArithmeticGaloisRepresentations §§3.1–3.6, ModularCurvesPartII §§16.3–16.6 and FaltingsFinitenessAndIsogenyTheorems §R28.4.7, where the sections name only §3.3, §16.3 and §§R28.4.5–R28.4.6; and it omits EllipticCurves Layers 4 and 4.5a, EllipticCurves §8.4 and ModularForms Layer 4, which §§R29.4.2 and R29.4.4 need. The paragraph would read as the union of the four sections' lines.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 (previous) — not repaired: the entry still ends "… drops its own `IsNewformOf` for the pinned `WeierstrassCurve.IsNewformOf`, which unfolds to the same predicate" and names no library reference; carried as C01.
- C02 (previous) — repaired: "§R28.6.1; AbelianSchemesAndArithmeticModuli §§A0.2 and A1.6; ModularCurves Layer 1.3" (line 344).
- C03 (previous) — repaired: "AbelianSchemesAndArithmeticModuli §§A0.2 and A1.6" (lines 211–212) and "AbelianSchemesAndArithmeticModuli §§A4.1 and A6.5" (line 1481).
- N01 (previous) — not repaired: the four theorems keep the prefix; carried as N01.
- N02 (previous) — not repaired: the three anchors stand at lines 492, 583 and 1388; carried as N02.
- N03 (previous) — not repaired: "consumers include EllipticCurves Layer 7 and RankZeroOneBSD" (line 1622); carried as N03.
- N04 (previous) — partly repaired: "*Needs:* §§R29.3.2 and R29.3.4 (attachment and rationality)"; the supplier lists of the paragraph still differ from the sections'; carried as N04.
- N05 (previous) — repaired: the *Needs:* paragraph ends at "`Algebra.norm_eq_zero_iff`."; after a blank line, "§R29.4.2 uses nothing of this layer. Attachment uniqueness and rationality use only the attached-form hypothesis."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| "§R29.4.2 uses nothing of this layer" (new sentence, line 655) | the *Needs:* of §R29.4.2 (lines 740–742); the definition of `N_E` on 11a1 and 37a1 | needs: NeronModels §§5.3a, 5.3g, ArithmeticGaloisRepresentations §§2.1, 3.3, EllipticCurves; no R29.3 id. `N_E` = 11, 37 from `Δ = −11⁵`, `Δ = 37` alone, no newform involved | true | none |
| Needs between Layers R29.3 and R29.4 after the change (lines 649, 883) | every edge of the two Dependencies paragraphs and of the nine sections | R29.3 deps → R29.4.2; R29.4 deps → R29.3.2, R29.3.4; R29.3.2 → none inside; R29.3.4 → R29.3.2; R29.4.2 → none inside | acyclic: R29.3.2, R29.3.4, R29.4.2, R29.3.3, R29.4.1, R29.4.3, R29.4.4 | none |
| §R29.1.1 headline on `AbelianVariety ℚ` (its *Needs:* changed, line 212) | dimension 1 against dimension 0; `y² = x³ − x` | A0.2 gives field carriers inverse to each other, A1.6 the dimension-one equivalence with group law; the genus-zero identity scheme is excluded by A1.6; `End_ℚ = ℤ`, i not rational | the two cited sections cover the carrier comparison as used | none |

The rows of the previous review, of `ff00df2`, stand for the untouched statements; the diff changes no statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R29.1.1 | AbelianSchemesAndArithmeticModuli §§A0.2 and A1.6 | yes: "A0.2 Field and elliptic boundaries", "A1.6 Relative elliptic equivalence" | yes | A0.2: inverse equivalences of field carriers preserving zero and addition; A1.6: relative dimension one ↔ ModularCurves' elliptic curves, with group law |
| R29.1.1 | EllipticCurves Layer 1 | yes, "Layer 1: isogenies, the dual, the invariant differential, and formal groups" | yes | unchanged words |
| R29.1.1 | ModularCurves Layer 1.3 | yes, "1.3 Pole sheaves, Weierstrass coordinates, and variable changes" | yes | unchanged words |
| R29.1.1 | FaltingsFinitenessAndIsogenyTheorems §R28.6.1 | yes, "R28.6.1 Elliptic curves as one-dimensional abelian varieties" | yes | unchanged words |
| R29.1 Dependencies | AbelianSchemesAndArithmeticModuli §§A0.2 and A1.6 | yes | yes | as above |
| R29.1 Dependencies | EllipticCurves Layers 1, 2, 4 and 6; FaltingsFinitenessAndIsogenyTheorems §R28.6.1; ModularCurves Layer 1.3; ModularCurvesPartII §§3.9 and 5.6; ArithmeticGaloisRepresentations §§6.1–6.3 | yes, each heading found at this head | yes, as in the review of `ff00df2` | unchanged words |
| R29.3 Dependencies | EllipticCurveModularityTotallyReal §§4.2 and 4.4; GL2AutomorphicRepresentationsAndTransfer §§R16.6.1–R16.6.2; AutomorphicGaloisRepresentations §3.10; NeronModelsAndSemistableAbelianVarieties §5.3a; ModularForms Layers 4, 5 and §8.2 | yes, each heading found | yes, as in the review of `ff00df2` | only the own-section citation §R29.4.2 changed |
| R29.4 Dependencies | ArithmeticGaloisRepresentations §§2.1, 3.1–3.6, 5.3, 6.1–6.3; AutomorphicGaloisRepresentations §§1.5, 6.1, 6.4; ModularCurvesPartII §§16.3–16.6; FaltingsFinitenessAndIsogenyTheorems §§R28.4.5–R28.4.7, R28.6.2; NeronModelsAndSemistableAbelianVarieties §§5.3a, 5.3g, 5.3i | yes, each heading found | yes; wider than the sections use (N04) | only the own-section citation changed |
| R29.5 Dependencies | AbelianSchemesAndArithmeticModuli §§A4.1 and A6.5 | yes: "A4.1 The integral Tate module", "A6.5 Poincaré complete reducibility" | yes | the layer uses A6.5 for the complement and A4.1 for the Tate-module functor (lines 1086, 1130) |
| R29.5 Dependencies | ModularCurvesPartII §§16.3–16.7 and §17.3; FaltingsFinitenessAndIsogenyTheorems §§R28.6.2–R28.6.3; ArithmeticGaloisRepresentations §6.1; RepresentationTheory/SemisimpleAlgebras Layer 3; ModularForms Layers 4, 7 and §8.2; JacobianChallenge Layer F; EllipticCurves Layer 3; ArithmeticDirichletSeries Layers 1, 2 and 5 | yes, each heading found (ArithmeticDirichletSeries among the completed roadmaps) | yes, as in the review of `ff00df2` | unchanged words |

- Changed passages: five *Needs:* paragraphs (§R29.1.1 and the Dependencies of Layers R29.1, R29.3, R29.4, R29.5); no statement, Check, source or Lean declaration is added or changed; `Suggested.lean` is unchanged since `ff00df2`.
- Seeded sample: none of the sampled targets lies in a changed passage; no source locator was opened again.
- Cross-roadmap citations resolved: 52 section or layer headings of 14 roadmaps found at this head for the five changed paragraphs; A0.2 and A1.6 read in full.
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings and no error; no `set_option`, no sorry'd data.
- Dependency check: `depcheck: 152 roadmaps, 794 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Pull request text, read at this head: the title and the entry for this roadmap agree with the head except as C01 says; the change since `ff00df2` alters nothing they describe. Every file the pull request changes lies under one of its own roadmap folders or is its fingerprint-change record. `metadata.toml` has `core = true`.
- Overlaps: one other open pull request changes this roadmap and the two merge cleanly; no cited id is dropped and none is defined only by an open revision; this pull request drops no id of this roadmap; no layer of the README at the merge base is removed or retitled.
- Filed text: none found.

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AlgebraicModularFormsAndSerreWeights, EllipticCurveModularityTotallyReal; the change adds no object and nothing is owned twice.

Source independence: changed passages only: 5 changed passages (all *Needs:* paragraphs) hold section citations and two sentences of the roadmap's own; they cite no source, so 0 sources compared and none shared. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the modularity theorem for elliptic curves over ℚ with its equivalent forms (newform of level N_E, J₀ quotient, parametrisation, functional equation), as in Serre 1987 §4.6 and Darmon–Diamond–Taylor 2007 §3.6; existence is the `K=ℚ` case of EllipticCurveModularityTotallyReal §4.4. Rests on the README and that supplier's text.

Scope: mainstream mathematics — number theory; the pull request revises a roadmap on main and adds no section, target or source. The attachment relation and the newform formulation are Serre, Duke Math. J. 54 no. 1 (1987), §4.6 (journal and year read from the article's first page); no cited author is the pull request's author; the pinned Tau Ceti already has the predicate.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds the pull request's fingerprint-change record gives to this roadmap's units: no fingerprint report could be made for this head, and the kinds were not guessed.
- The counts in the description's opening paragraphs (thirty-nine layers divided, 2468 fingerprints in 86 roadmaps): they concern the whole pull request and were not recounted here.

## Source issues

- none

## For the human reviewers

- none
