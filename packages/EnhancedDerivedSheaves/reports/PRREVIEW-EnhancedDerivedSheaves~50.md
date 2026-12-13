# Review of EnhancedDerivedSheaves (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `66d1f26`. I checked the split of Layer E5:spectra-comparison into §E5:spectra-comparison.1 and §E5:spectra-comparison.2, the six citations the change points at one of the two sections, the two supplier rows it narrows, the source locators of the changed paragraphs and the supplier sections §.2 cites. No statement, layer or item is lost, no section-level cycle arises, and every cited section exists on main and states what is used, so there is no finding. Two small corrections remain from the previous review, neither blocking: the *Needs:* line of §.1 omits inputs its own statement uses, and a pointer in untouched text names the wrong E4 section. Nothing is left for a human to decide.

## C01 — The *Needs:* line of the new §E5:spectra-comparison.1 omits inputs that its own statement and proof route use

The change makes this paragraph (line 1924) the list of what §.1 rests on, and someone who takes up §.1 alone is not told of two inputs, while two more are reached only through other targets.

- The first sentence of §.1 takes the right adjoint of the unit functor `Sp → D(R)` and calls it "lax symmetric monoidal", so that `HR ∈ CAlg(Sp)`. That a fibrewise right adjoint of a symmetric monoidal functor is a map of ∞-operads is HA Corollary 7.3.2.7 (p. 1292). This roadmap takes relative adjunctions from BordismFormalGroups F6.5, as the opening of §E5:abstract.3 (line 1497) records; §.1 does not cite that section.
- The proof route invokes Schwede–Shipley (HA Theorem 7.1.2.1), which is no target of the roadmap. HA proves it (pp. 1206–1207) by verifying the conditions of Proposition 4.8.5.8, a monadicity argument; here that input is *barrBeckLurie* (§E5:abstract.5).
- The right adjoint itself comes from *adjointFunctorTheorem* (§E3.2) and `CAlg` is *commutativeAlgebras* (§E5:abstract.2). They are reached through the cited *spectra* (whose own *Needs:*, line 1673, lists the adjoint functor theorem) and *leftModuleObjects*, but the line does not name them.

Appending "*adjointFunctorTheorem*; *commutativeAlgebras*; §E5:abstract.3 (the supplied relative adjunctions); *barrBeckLurie*" to line 1924 would make the list complete. No statement changes.

## C02 — Untouched text: the second *Needs:* line of §E5:spectra-comparison.2 (README line 1952) places *completeSheaf* under E4.2, but it is a target of E4.1

A reader who looks in E4.2 for *completeSheaf* does not find its statement there: it is stated at line 2674, inside §E4.1 (which begins at line 2636; §E4.2 begins at line 2699 and only lists it among its needs, line 2717). "E4.1 (*completeSheaf*); E4.2 (*regularIdeal_quotients*)" would be right. The line is the same on `main` and the change does not affect it, so this is for a separate pull request.

## Previous findings

- The previous review, of head `233ef48`, had no finding. The folder is identical at that head and at this one (the later commits change other folders), so its two small corrections stand as C01 and C02 above; neither was taken up, and neither blocks.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
| --- | --- | --- | --- |
| §.1 *moduleSpectra_equiv_derived* | R = 0 | `D(0) = 0`, `H0 = 0` / `Mod_{H0}(Sp) = 0` | holds |
| §.1 *eilenbergMacLane_homotopy* | any commutative R | `π_n HR = Ext^{−n}(R, R)` / HA proof of 7.1.2.13, p. 1213: `H_n(M) ≃ Ext^{−n}(R, M)`; R for n = 0, else 0 | holds |
| §.1 relative tensor Check | R = ℤ, M = N = ℤ/p | `π₀, π₁` of `M ∧_{Hℤ} N` = ℤ/p, ℤ/p / `H⁰, H⁻¹` of `(ℤ/p) ⊗ᴸ (ℤ/p)`: ℤ/p, `Tor₁ = ℤ/p` | holds; agrees with the Example of line 1956 |
| §.1 shift convention | `ΣHR` against `R[1]` | `π₁(ΣHR) = R` / `R[1]` has `H⁻¹ = R` | matches the Check, line 1918 |
| §.1 first sentence | right adjoint G of the unit `Sp → D(R)` | `G(R[0])` has `π_n = H^{−n}(R)` / lax structure is HA Cor. 7.3.2.7, absent from the *Needs:* | C01 |
| line 45, arbitrary ring | R noncommutative, discrete | only `D(R) ≃ LMod_{HR}` claimed / HA Remark 7.1.1.16, p. 1206: R discrete suffices, no monoidal claim | holds as stated |
| line 382, derived tensor and Hom | K = O[0]; L = O | `O ⊗ᴸ M = M`, `Rℋom(O, M) = M` / Stacks, Cohomology on Sites, Definition 17.13 and §35 | holds |
| §.2 tower comparison (cites §.1) | E = Hℤ; E = H𝔽_p | `ℤ/p^r`, limit `ℤ_p`; `cofib(0) = 𝔽_p ⊕ 𝔽_p[1]`, (p, id) gives id and 0, limit 𝔽_p / Checks, lines 1946–1947 | holds |
| §.2 *Needs:* line 1952 | E4.1 against E4.2 | *completeSheaf* stated at line 2674, in E4.1 / line says E4.2 | C02 (untouched) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E5:spectra-comparison.1 | no other roadmap; Mathlib `DerivedCategory`, `ModuleCat` | `Mathlib/Algebra/Homology/DerivedCategory/Basic.lean`, `Mathlib/Algebra/Category/ModuleCat/Basic.lean` at the pin | yes | C01 for the omitted internal inputs |
| §E5:spectra-comparison.2 | GeneralizedCohomology G2.1–G2.7 | yes, on main: "2.1 Pointed simplicial substrate…" to "2.7 Represented theories and ordinary adapters" | yes: Ω-spectra (G2.3), sequential/symmetric Quillen comparison (G2.5), concrete `HA` and `HM` (G2.7) | text unchanged; new section id |
| §E5:spectra-comparison.2 | GeneralizedCohomology G3.8–G3.9 | yes, on main: "3.8 Spectral homotopy limits and Postnikov covers", "3.9 Integral localization and derived prime completion" | yes: tower limit as fibre of 1 − shift; `E/p^r` with (p, id) transitions | text unchanged |
| §E5:spectra-comparison.2 | BordismFormalGroups F6.5 | yes, on main: "6.5 Local group actions and completion comparisons (F6.5)" | yes: coherent model-diagram theorem with `Sp∞`, relative adjunctions, algebra/module operad rectification, unit-adjoined monoidal localization | text unchanged |
| 0.3 | DerivedModuleAlgebra §1.1 (derived-limit paragraph) | yes, on main: "1.1 Derived limits of towers" | yes: "Exactness of the derived limit" makes `TauCeti.ModuleTower.derivedLimit A` triangulated for every associative unital ring; the name `DerivedDeRham.derivedLimit` resolves there to that declaration | text unchanged; the diff changes only the section's first paragraph, which cites no roadmap |
| 0.3 | DerivedModuleAlgebra §§1.1–1.5 (*Needs:*, and `moduleDerived` in the completion paragraph) | yes, on main: "1.1 Derived limits of towers", "1.2 Derived ideal completeness", "1.3 The derived completion reflector", "1.4 The derived Koszul completion tower", "1.5 When ordinary quotient towers compute completion" | yes: completeness predicate (1.2), reflector `Λ_I` and unit `η` (1.3, `DerivedDeRham.completionUnit`), Koszul tower (1.4), quotient-tower comparison for a weakly regular sequence (1.5; ℓ in ℤ qualifies); `moduleDerived` is the instance 1.2 uses | text unchanged |
| 0.3 | AlgebraicTopology Stage 6, item 0 (*Needs:*) | yes, on main: "6.0 Restriction towers and homotopy-square maps", which the README's numbering note identifies with Stage 6 item 0 | yes: it states the homotopy-square maps and says the other generic tower algebra is Tau Ceti's `TauCeti.ModuleTower`, as 0.3 says | text unchanged; named as owner, 0.3 itself uses the Tau Ceti declarations |

- The change: 10 insertions and 8 deletions, README only. Two headings added; the heading "Comparison with concrete spectra" gains its id with the same subject. Citations pointed at §.1: lines 21, 45, 382; at §.2: lines 3071, 3192, 3193. §.1's *Needs:* gains Mathlib `DerivedCategory`, `ModuleCat`, as the layer's Dependencies (line 1960) already say.
- The record: all layer headings of the README at the merge base are present at the head with the same titles; every unit, Check, Example and Dependencies line of the layer is kept word for word. The old anchor of the renamed heading is linked by no README on main or in this branch. Ten other roadmaps on main cite the layer by its id, which is kept.
- Section-level order: §.2 uses §.1 (*eilenbergMacLane*, *moduleSpectra_equiv_derived*); §.1 uses nothing of §.2; E4.2 does not use §.2. No cycle.
- Source locators checked against the text: 10. HA Theorem 7.1.2.13, p. 1212 (HA line 46530) with its proof, p. 1213; Theorem 7.1.2.1, p. 1206 (46296); Remark 7.1.1.16, p. 1206 (46277); Proposition 4.8.2.18, p. 722 (27483); Proposition 4.1.7.4, p. 486 (18583); Example 4.1.7.6, p. 487 (18605); Proposition 1.4.2.24, p. 147 (5569); Corollary 7.3.2.7, p. 1292 (49482); Stacks, Cohomology on Sites, §17 with Definition 17.13 and §35 (the chapter's own text). Page markers of the HA text agree with its running heads. Seeded sample: the changed paragraph of §0.3 is covered; §§0.1, 0.2 and 0.4 lie in untouched text the change does not affect.
- Cross-roadmap citations resolved: 6 (table), on main at `6586a17`, where this folder's README equals the merge base's (main has since changed only the folder's generated progress files).
- Pull request text: "EnhancedDerivedSheaves: E5:spectra-comparison → 2", sections closing on a *Needs:* paragraph, text moved and not rewritten apart from *Needs:* paragraphs and single-section citations, "changes 87 READMEs" (87 files, all READMEs): all agree with the head. The shared-folders paragraph names the four other pull requests that change this folder and gives the rule for whichever merges second; one of them (the E1.6 revision) conflicts with this head and is covered by that rule.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 145 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean` (unchanged since the merge base): exit 0, ten `sorry` warnings and nothing else. The elaborated types flagged as having lost a binder keep their category, abelian, Grothendieck and monoidal instances as automatically named arguments.

Overlap check: read QuasicoherentSheavesOnPrestacks, PresentableNCategories, DerivedInfinityCategories, PresheavesAndCompletions (open), DerivedModuleAlgebra, AnalyticStacks, SolidAnalyticRings (main); the change adds no object, and the comparison `Mod_{HR}(Sp) ≃ D(R)` and the concrete-spectra comparison are owned here only; nothing shared.

Source independence: 5 passages compared (changed passages only) with 2 sources, none shared beyond forced phrases: line 45 against HA 7.1.2.13 and against 7.1.1.16, §.1's statement against the proof of 7.1.2.13, its proof route against the proof of 7.1.2.1, line 382 against Stacks, Cohomology on Sites, §§17 and 35; largest share in the changed passages HA, 9 of 11 locators; contents not compared, since no layer is added, removed or reordered.

Research link: the changed layer states Lurie's identification of `D(R)` with `HR`-module spectra (Higher Algebra, 2017, Theorem 7.1.2.13) and its comparison with symmetric spectra (Nikolaus–Scholze, Theorem A.7); the README names PrismaticCohomology, HabiroRings, RefinedTraceMethods and StableHomotopyKTheory among its consumers. Rests on the README and on HA as read.

## Not verifiable

- The description's section-checker counts (48 unsectioned layers before, 0 after; unresolved and cycle counts): they concern the whole tree and the script was not run in this review.
- Nikolaus–Scholze Theorem A.7, pp. 130–131, cited in the unchanged text of §.2: not among the texts read for this review.

## Source issues

- none

## For the human reviewers

- none
