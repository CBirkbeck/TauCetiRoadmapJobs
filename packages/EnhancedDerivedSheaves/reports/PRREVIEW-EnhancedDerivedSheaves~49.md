# Review of EnhancedDerivedSheaves (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `66d1f26`. I checked the split of Layer E5:spectra-comparison into §E5:spectra-comparison.1 and §.2, the six citations the change points at one section, the supplier rows it narrows, and the source locators in the changed paragraphs. All of them are correct: no statement, layer or item is lost, no section-level cycle arises, the old heading anchor is linked nowhere, and every supplier section §.2 cites exists on main and states what is used. There is no finding. There are two small corrections, neither blocking: the *Needs:* line of §.1 leaves out inputs that its own statement uses, and a pointer in untouched text sits under the wrong E4 section. Nothing is left for a human to decide.

## C01 — The *Needs:* line of the new §E5:spectra-comparison.1 omits inputs that its own statement and proof route use

The change makes this paragraph (line 1924) the list of what §.1 rests on. As it stands, someone who takes up §.1 alone is not told about two inputs, and two more are reached only indirectly.

- **Lax structure on the right adjoint.** The first sentence of §.1 takes the right adjoint of the unit functor `Sp → D(R)` and calls it "lax symmetric monoidal", so that `HR ∈ CAlg(Sp)`. That a right adjoint of a symmetric monoidal functor is lax is HA Corollary 7.3.2.7 (p. 1292, §7.3.2 on relative adjunctions). This roadmap takes that result from BordismFormalGroups F6.5, as §E5:abstract.3 records.
- **The Schwede–Shipley step.** The proof route invokes Schwede–Shipley (HA Theorem 7.1.2.1), which is not a target anywhere in the roadmap. HA proves it by checking the conditions of Proposition 4.8.5.8 (pp. 747–748), whose proof ends with the Barr–Beck corollary 4.7.3.16 (p. 689). In this roadmap that is *barrBeckLurie* (§E5:abstract.5).
- **Inputs reached only indirectly.** The right adjoint itself comes from *adjointFunctorTheorem* (§E3.2), and `CAlg` is *commutativeAlgebras* (§E5:abstract.2). These two are reached through the cited *spectra* (its *Needs:* at line 1673) and *leftModuleObjects*, which sits in §E5:abstract.2, but the line does not name them.

Appending "*adjointFunctorTheorem*; *commutativeAlgebras*; §E5:abstract.3 (the supplied relative adjunctions); *barrBeckLurie*" to line 1924 would make the list complete. No statement changes.

## C02 — Untouched text: the second *Needs:* line of §E5:spectra-comparison.2 (line 1952) places *completeSheaf* under E4.2, but it is a target of E4.1

A reader who looks in E4.2 for *completeSheaf* will not find it. It is stated at line 2674, inside §E4.1 (lines 2636–2698); E4.2 only uses it, in its *Needs:* at line 2717. Writing "E4.1 (*completeSheaf*); E4.2 (*regularIdeal_quotients*)" would fix the pointer. The line is the same on `main` and the change does not affect it, so this belongs in a separate pull request.

## Previous findings

- The previous report reviewed another pull request's head (`331e8ad`). It had no finding, and its one small correction and three format notes concern §E0.9 and §E5:presentability.8, which this head does not contain. Nothing from it applies here.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
| --- | --- | --- | --- |
| §.1 *moduleSpectra_equiv_derived* | R = 0 | D(0) = 0, H0 = 0 / `Mod_{H0}(Sp)` = 0 | holds |
| §.1 *eilenbergMacLane_homotopy* | any commutative R | `π_n HR = π_0 Map(R[n], R[0]) = H^{−n}(R[0])` / HA proof, p. 1213: R for n = 0, else 0 | holds |
| §.1 relative tensor | R = ℤ, M = N = ℤ/p | `π_0, π_1` of `M ∧_{Hℤ} N`: ℤ/p, ℤ/p / `H⁰, H⁻¹` of `(ℤ/p) ⊗ᴸ (ℤ/p)` = ℤ/p, Tor₁ = ℤ/p | holds; Check line 1920, Example line 1956 agree |
| §.1 shift convention | `ΣHR` against `R[1]` | `π_1(ΣHR) = R` / Mathlib `R[1]` has `H^{−1} = R` | matches Check line 1918 |
| §.1 first sentence | G right adjoint of the unit `Sp → D(R)` | `G(R[0])` has `π_n = H^{−n}(R)` / lax structure: HA Cor. 7.3.2.7, not in §.1's *Needs:* | C01 |
| line 45, arbitrary rings | R = ℤ⟨x, y⟩ | no monoidal claim, only `D(R) ≃ LMod_{HR}` / HA Remark 7.1.1.16, p. 1206: R discrete suffices | holds as stated |
| line 382, tensor–Hom adjunction | K = O[0]; L = O | `H⁰(C, Rℋom(L, M)) = Hom(L, M)`; `Rℋom(O, M) = M` / Stacks Lemmas 21.35.1–21.35.2 | holds |
| line 382, symmetry sign | `ℤ[1] ⊗ ℤ[1]` in `D(ℤ)` | `(−1)^{1·1} = −1` / §E5:abstract.4 Check: sign −1 on two degree-one classes | consistent |
| §.2 tower comparison | E = H𝔽_p | `cofib(0) = 𝔽_p ⊕ 𝔽_p[1]`; (p, id) gives id and 0; limit 𝔽_p / Check line 1947 | holds |
| §.2 tower comparison | E = Hℤ | `E/p^r = ℤ/p^r`, quotient transitions, limit `ℤ_p` / Check line 1946 | holds |
| §.2 *Needs:* line 1952 | E4.1 against E4.2 | *completeSheaf* at line 2674, in E4.1 / the line says E4.2 | C02 (untouched) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E5:spectra-comparison.2 | GeneralizedCohomology G2.1–G2.7 | yes, on main: "2.1 Pointed simplicial substrate…" to "2.7 Represented theories and ordinary adapters" | yes: Ω-spectrum fibrancy (G2.3), sequential/symmetric Quillen comparison (G2.5), concrete `HA` ring and `HM` modules (G2.7) | text unchanged, new section id |
| §E5:spectra-comparison.2 | GeneralizedCohomology G3.8–G3.9 | yes, on main: "3.8 Spectral homotopy limits and Postnikov covers", "3.9 Integral localization and derived prime completion" | yes: tower limit as fibre of 1 − shift; `S⁻¹` localization; `E/p^r` with (p, id) transitions | — |
| §E5:spectra-comparison.2 | BordismFormalGroups F6.5 | yes, on main: "6.5 Local group actions and completion comparisons (F6.5)" | yes: coherent model-diagram theorem, `Sp∞`, unit-adjoined monoidal localization, relative adjunctions, algebra/module operad rectification | via G2.11, as its supplier list says |
| §E5:spectra-comparison.1 | no other roadmap; Mathlib `DerivedCategory`, `ModuleCat` | `Mathlib/Algebra/Homology/DerivedCategory/Basic.lean`, `Mathlib/Algebra/Category/ModuleCat/Basic.lean` | yes | C01 for the omitted internal inputs |
| §0.3 | AlgebraicTopology Stage 6, item 0 | yes, on main: "6.0 Restriction towers and homotopy-square maps"; its numbering note maps Stage 6 item 0 to §6.0 | yes: homotopy-commutative tower maps and their cone maps, the generic tower theory beyond Tau Ceti's `TauCeti.ModuleTower`; §0.3's own statements use strict towers only | ownership pointer, lines 394 and 427; text untouched by the change |
| §0.3 | DerivedModuleAlgebra §§1.1–1.5 and §0.2 | yes, on main: "1.1 Derived limits of towers" to "1.5 When ordinary quotient towers compute completion"; "0.2 Derived tensor products on module derived categories" | yes: exactness of the derived limit (§1.1); completeness, reflector and unit with `I.FG`, derived Nakayama (§§1.2–1.3); Koszul tower (§1.4); weakly regular quotient comparison, ℓ a nonzerodivisor on ℤ (§1.5); §0.2's tensor for any `HasDerivedCategory` instance | lines 394, 409–411, 427, 433 and 442; `DerivedDeRham.derivedLimit` is that roadmap's own name for `TauCeti.ModuleTower.derivedLimit`; text untouched by the change |

- **The change.** 10 insertions and 8 deletions, in the README only. Two headings were added (`### E5:spectra-comparison.1 …`, `### E5:spectra-comparison.2 …`). The heading "Comparison with concrete spectra" gained its id with the same subject. Six citations of the layer were pointed at §.1 or §.2: lines 21, 45, 382, 3071, 3192 and 3193. §.1's *Needs:* gained Mathlib `DerivedCategory`, `ModuleCat`, matching the layer's Dependencies at line 1960.
- **The record.** The base README's 7 layers are all present, none retitled. Every unit, Check, Example and Dependencies line of the layer is kept word for word. The README has no section tags. The old anchor `#comparison-with-concrete-spectra` is linked by no roadmap on main or at the 314 open heads.
- **Section-level order.** §.2's targets are used only inside §.2. §.1's targets are used by §E5:animation.4 (lines 2074, 2086) and §E5 (lines 3004–3014), as the build-order sentence at line 21 says. E4.2 does not use §.2, so there is no cycle. The remaining layer citations (lines 1964, 2095, 2998, 3034, 3051) reach both sections.
- **Source locators checked against the text: 12.**
  - HA Theorem 7.1.2.13, p. 1212 (HA line 46530) and its proof, p. 1213.
  - HA Theorem 7.1.2.1, p. 1206 (46296).
  - HA Remark 7.1.1.16, p. 1206 (46277).
  - HA Proposition 4.8.2.18, p. 722 (27483).
  - HA Proposition 4.1.7.4, p. 486 (18583).
  - HA Example 4.1.7.6, p. 487 (18605).
  - HA Corollary 7.3.2.7, p. 1292 (49482).
  - HA Proposition 4.8.5.8, pp. 747–748 (28426).
  - HA Corollary 4.7.3.16, p. 689 (26287).
  - Stacks, Cohomology on Sites, §21.17 (tag 06YL), §21.35 (tag 08J7) and Lemmas 21.35.1–21.35.2 (tags 08JA, 08J9), read from the Stacks project's chapter PDF.

  The seeded sample: §0.3's changed paragraph is covered above. §§0.1, 0.2 and 0.4 lie in untouched text that the change does not affect.
- **Cross-roadmap citations resolved: 5** (table above), on main at `5f5b59e`, where this folder is identical to the merge base.
- **Pull request text.** Checked the title and the sentences that bear on this folder: "E5:spectra-comparison → 2"; sections closing on a *Needs:* paragraph; text moved, not rewritten, except *Needs:* paragraphs and citations naming a single section; "changes 87 READMEs" (87 files changed, all READMEs). All agree with the head.
- **Overlaps.** No id cited here is dropped by an open pull request, none is dropped here, and no id is added twice. #1330 conflicts in this folder; the description's shared-folders paragraph states the rule that the second to merge is rebased. #3923, #5417, #5451 and #5481 merge cleanly, and none touches this layer.
- **Automatic checks and Lean.**
  - Automatic checks: all passed. The note on `import Mathlib` is not a remark.
  - Dependency check: `depcheck: 34 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
  - Elaboration: `Suggested.lean` is unchanged since the merge base. `lake env lean` exited 0 with ten `sorry` warnings and nothing else.
  - Signatures: the elaborated types of the `IsGrothendieckAbelian.*` and `MonoidalCategory.IsInvertible*` declarations keep every category, abelian, Grothendieck and monoidal binder, as automatically named instances; no section binder is lost.

Overlap check: read QuasicoherentSheavesOnPrestacks, PresentableNCategories, DerivedInfinityCategories, PresheavesAndCompletions (open), DerivedModuleAlgebra, AnalyticStacks, SolidAnalyticRings (main). The change adds no object. Neither `Mod_{HR}(Sp) ≃ D(R)` nor the concrete-spectra comparison is stated in any of them; SolidAnalyticRings and QuasicoherentSheavesOnPrestacks cite it from this roadmap. Owned here; nothing shared.

Source independence: 5 passages compared (changed passages only) with 2 sources, none shared beyond forced phrases. They are line 45 against HA 7.1.2.13 and 7.1.1.16; line 382 against Stacks §21.35 with Lemma 21.35.2 and against HA 4.1.7.4/4.1.7.6; and §.1's statement against HA 7.1.2.13 and its proof. Largest share in the changed passages: HA, 9 of 11 locators. Contents not compared: no layer is added, removed or reordered.

Research link: the changed layer states Lurie's identification of `D(R)` with `HR`-module spectra (HA, 2017, Theorem 7.1.2.13) and its comparison with symmetric spectra (Nikolaus–Scholze, 2018, Theorem A.7). The README names PrismaticCohomology, HabiroRings, RefinedTraceMethods and StableHomotopyKTheory as its consumers. This rests on the README and on HA as read.

## Not verifiable

- The description's `check_sections.py` counts (48 unsectioned layers before, 0 after): they concern the whole tree, and the script is not available to this review.

## Source issues

- none

## For the human reviewers

- none
