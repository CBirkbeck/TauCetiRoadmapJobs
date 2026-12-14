# Review of ScholzeFunctorAndModpCohomologyOfTheLubinTateTower (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 63 lines changed since `a3c0f35`: two supplier contracts became citations (the local almost-finite-image estimate is now AInfCohomology §AI.3.4, the arithmetic finite-presentation theorem is ProetaleCohomologyOfPAdicCurvesAndTowers §7.7), and `Suggested.lean` replaces a deprecated Mathlib name. Both cited sections exist on `main` and state what §§1.3, 5.4 and 6.2 use, with the same hypotheses; the file elaborates with `sorry` as its only warning and the dependency check is clean. There is no finding. Two small corrections, both about the pull request's description, and one format note remain, none blocking; nothing is left for a human to decide.

## C01 — The description does not say that two contracts of this roadmap became citations

The description's only sentence about this folder's content is "In ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, `Suggested.lean` only replaces a deprecated lemma name", and the supplier table names §12.23 of EndoscopicTransferAndUnitaryTraceComparison. A reader is not told that the README also turns two contracts into citations of sections already on `main`, nor that four stay declared: neither AInfCohomology nor ProetaleCohomologyOfPAdicCurvesAndTowers occurs in the description, although both closures are in its totals (the title's count rose by two with the commit that made them).

A sentence beside the one quoted would do: "Its README cites AInfCohomology §AI.3.4 (almost finitely generated restriction images on toric charts) and ProetaleCohomologyOfPAdicCurvesAndTowers §7.7 (finite copresentation of the mod `p^k` cohomology of the Drinfeld levels), both on main, in place of two contracts, in §§1.3, 5.4 and 6.2, Scope and ownership and the supplier contracts; its four other contracts stay declared."

## C02 — "51 README files and nine Lean files" is eight Lean files at this head

Against its merge base this head changes 51 README files and eight `Suggested.lean` files (ArithmeticLocallySymmetricSpaces, CountingBundlesAndHallAlgebrasOfCurves, GeometricSatakeAndFusionPartII, HodgeClassesForJacquetLanglands, ReductiveGroupsPartII, ReductiveGroupsPartIII, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, ShimuraVarietiesPartII). The branch has moved since: the pull request's file list now shows eleven Lean files, this folder untouched by the later commits. The count is best taken again at the branch tip when the description is next edited.

## N01 — Locators of the form "<source> line N" stay on 74 lines

Among them the two changed contract paragraphs (line 824, "SCH13 line 1432", "SCH18 line 505"; line 898, "CDN23 line 923, line 1280") and "CDN23 line 2021" on lines 680 and 776. They name lines of a text extraction, not of the articles; the lemma, theorem and page numbers beside each suffice, and dropping the line references loses nothing.

## Deferred findings

- D01 — stands

## Previous findings

The previous review (of `a3c0f35`) had no finding; its remarks:

- C01 — partly repaired: two of the six contracts are now citations ("AInfCohomology §AI.3.4", line 192; "ProetaleCohomologyOfPAdicCurvesAndTowers §7.7", lines 605 and 657); the four remaining are deferred (D01).
- N01 — not repaired: "CDN23 line 2021" stays on lines 680 and 776; kept in N01.
- N02 — not repaired: the line locators stay on 74 lines; folded into N01.
- N03 — repaired: lines 103, 130 and 131 of `Suggested.lean` now use `continuous_subtypeVal`; the elaboration's only warnings are the three `sorry`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract paragraph on AInfCohomology §AI.3.4, line 824, and §1.3 route, line 183 | U=∅; n=0, U=V=point; closed disc with U=V; disc of radius \|p\| in unit disc | §AI.3.4: image 0; H⁰=O_C/p finite; U=V fails at Gauss point; radius-\|p\| disc strict. README Checks lines 188–189, 829: same | agree | none |
| Same paragraph against its sources | L=𝔽_p; general 𝔽_p-local system | SCH13 Lemma 5.6(ii): local system L, rational strict subset, almost f.g. image. SCH18 Lemma 3.5: L=𝔽_p, good coordinates. README: general L, §1.3 uses L=𝔽_p | agree | none |
| Contract paragraph on Proetale §7.7, line 898; *Needs:* of §§5.4, 6.2 | n=0, q=0, K=F and K⊇F₂; F≠ℚ_p, n>0 | §7.7: H⁰=𝔽_p for K=F, 𝔽_p² for K⊇F₂; dual f.p., not admissible for F≠ℚ_p, K large. README: arithmetic H⁰ need not equal geometric H⁰; no admissibility claimed | agree | none |
| Reordered clause "dual of smooth f.p., hence profinite", line 898 | M smooth over O_L/pᵃ, countable union of finite submodules | CDN23 Thm 2.1: dual of smooth f.p. representation, "in particular" profinite. README now derives profinite from the duality, as the source does | agree | none |
| `coindEvalOne`, `continuousCohomology_coind_iso` (proof term renamed only) | J=H, φ=id; J=⊥, i=0 | J=H: evaluation at 1 has inverse x↦(h↦h·x), map iso. J=⊥, i=0: H-invariants of C(H,X) are constants, X=H⁰(1,X). Elaborated types unchanged | agree | none |

The rows for untouched statements stand as in the previous review, of `a3c0f35`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | AInfCohomology §AI.3.4 | yes, "Local almost finiteness of restriction images" (on main) | yes | smooth affinoid with toric coordinates, 𝔽_p-local system, valuative strict containment, every i≥0 |
| 1.3 | AdicSpacesPartII R0.10–R0.18 | yes, nine headings R0.10–R0.18 | yes | separatedness, valuative criteria, étale and smooth local structure; the good-germ statement itself is D01 |
| 1.3 | PerfectoidSpaces P0, P3 | yes, "Layer P0: almost mathematics over a basic setup", "Layer P3: almost purity and the étale site" | yes | almost finitely generated modules; almost purity |
| 5.4 | ProetaleCohomologyOfPAdicCurvesAndTowers §7.7 | yes, "Finite copresentation of mod `p^k` cohomology" | yes | every finite F/ℚ_p (layer convention), K/F finite, k≥1, q≥0 (CDN23 Thm 2.1) |
| 5.4 | ModpRepresentationsOfGL2OverLocalFields §0.3, §1.5 | yes | yes | unchanged since `a3c0f35` |
| 5.4 | PadicLocalLanglandsForGL2Qp §§2.1–2.7 | yes | yes | unchanged |
| 5.4 | EndoscopicTransferAndUnitaryTraceComparison §12.19 | yes | yes | unchanged |
| 6.2 | ProetaleCohomologyOfPAdicCurvesAndTowers §7.7 | yes | yes | used for every F, as §7.7 states it |
| 6.2 | ClassicalAdicEtaleCohomology (Hochschild–Serre, named as a gap) | no section cited | no | D01 |
| 6.2 | EndoscopicTransferAndUnitaryTraceComparison §12.19 | yes | yes | unchanged |
| 6.2 | ModpRepresentationsOfGL2OverLocalFields §0.3, §0.4 | yes | yes | unchanged |
| 6.2 | ClassFieldTheory Layer 5 | yes | yes | unchanged |
| 6.2 | PadicLocalLanglandsForGL2Qp §0.3 | yes | yes | unchanged |
| Scope and ownership, supplier contracts | AInfCohomology §AI.3.1, §AI.3.4 | yes | yes | §AI.3.1 primitive comparison; §AI.3.4 the local estimate |
| supplier contracts | ProetaleCohomologyOfPAdicCurvesAndTowers §§7.1, 7.2, 7.6–7.7 | yes | yes | §7.7 as above |

- Source locators checked against the text: 3 (SCH13 Lemma 5.6(ii) at SCH13 line 1432; SCH18 Definition 3.4 and Lemma 3.5 at SCH18 lines 501–508; CDN23 Théorème 2.1 at CDN23 line 923).
- Seeded sample: of the fifteen targets, §§1.3, 5.4 lie in changed text and were checked as in the tables; the other thirteen are untouched.
- Library declarations opened: `continuous_subtypeVal` (Mathlib, `Topology/Constructions.lean`), of which `continuous_subtype_val` is a deprecated alias at the pin.
- Cross-roadmap citations resolved: every citation of the three changed sections and the changed scope and contract paragraphs, in eight suppliers, at this head; no open pull request drops an id this README cites, and this pull request drops none of this roadmap's ids. The other open pull request that changes this roadmap merges cleanly with this one.
- Elaboration: `Suggested.lean` elaborates with `sorry` warnings at lines 70, 120 and 138 and no other message. No statement changed, so no one-tactic probe was run.
- Dependency check output: `depcheck: 24 roadmaps, 126 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed; the four inherited gaps are D01. Every file the pull request changes lies in one of the 51 roadmap folders it names as its own.
- Record: against the merge base the folder changes 22 lines of the README and 6 of `Suggested.lean`; 0 headings, layers or ids removed or retitled; 0 Lean declarations added, removed or restated.

Overlap check: read ModpRepresentationsOfGL2OverLocalFields, CompletedCohomologyAndLocalGlobalCompatibility, HilbertModularVarietiesAndShimuraCurvesPartII (on main); the changed lines share no object with them; the two objects newly cited are owned by AInfCohomology (§AI.3.4) and ProetaleCohomologyOfPAdicCurvesAndTowers (§7.7); nothing shared.

Source independence: changed passages only: 2 passages (the contract paragraphs on lines 824 and 898) compared with 3 sources (SCH13 Lemma 5.6, SCH18 Lemma 3.5, CDN23 Théorème 2.1), none shared; largest share CDN23, 31 of 75 parenthetical citations that open with a source key; the diff adds, removes or reorders no layer, so the contents were not compared.

Research link: Layers 1–2 build Scholze's functor (Scholze 2018); Layers 5–6 reach the finite-length, multiplicity and smooth-vector theorems of Colmez–Dospinescu–Nizioł 2023 (Theorems 4.1 and 4.26 among them), used in their factorisation of the p-adic étale cohomology of the Drinfeld tower. Rests on the README summary and CDN23 §4.

## Not verifiable

- BW00, Chapter IX, Proposition 2.3: recorded as uncertified, cited by locator only; untouched by the diff.

## Source issues

- **Error** in CDN23 at footnote 23, p. 37: the source says the hypothesis p>2 of Chapter 4 is used only in Proposition 4.5; it should also name the proof of Lemma 4.28 (p. 49), which needs H²(SL₂(ℚ_p),𝔽_p)=0, false at p=2 since μ(ℚ₂)={±1}; affects nothing.

## For the human reviewers

- none
