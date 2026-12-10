# Review of SchemeAndStackFoundations (pull request #4787 at 427d721)

**Verdict:** accepted

**Summary.** An incremental re-review of the 20 lines changed since `8206d6e`, and a check of the pull request's title and description against this head. The two small corrections the previous review made on the changed text are repaired: §1.27 now cites the pinned Tau Ceti declarations for the stack of a scheme, the morphisms of stacks in groupoids and the 2-Yoneda equivalence, and the consumers sentence lists WeightedBlowUps §4.8. The description agrees with the head sentence by sentence. There is no finding; one small correction on untouched text and three format notes remain, none blocking, and nothing is left for a human to decide.

## C01 — Untouched text: §1.18 gives as proposed names what the pinned Tau Ceti declares

§1.27 now cites Tau Ceti `StackInGroupoids.Hom`, `StackInGroupoids.ofScheme` and `StackInGroupoids.yonedaEquiv`, while §1.18 (lines 3668–3672), which it refers to for these objects, still writes *StackInGroupoids*, *StackInGroupoids.Hom*, *StackInGroupoids.ofSheaf* and the 2-Yoneda equivalence with no library name, so a reader of §1.18 alone cannot tell that they exist. The pinned Tau Ceti has `TauCeti.AlgebraicGeometry.StackInGroupoids`, `StackInGroupoids.Hom` and `StackInGroupoids.ofSheaf` (`TauCeti/AlgebraicGeometry/Stack/StackInGroupoids.lean`), `StackInGroupoids.ofScheme` (`Stack/OfSheaf.lean`) and `StackInGroupoids.yonedaEquiv` (`Stack/Yoneda.lean`). An `*In Tau Ceti:*` line after the statements of §1.18 would record them; the statements stay. This can go in a separate pull request.

## N01 — Layer 1's opening paragraph (lines 2658–2667) lists what the layer builds and stops at Galois gerbs; one clause each for §1.26 and §1.27 would keep that guide complete.

## N02 — §1.27 carries no locator. The 2-Yoneda lemma that §1.18 cites (Stacks, Lemma 4.41.2 (004B)) would anchor *ofSchemeEquiv*, and §1.22's citation (Stacks, Definition 96.11.1 (06WG)) the family description.

## N03 — Two lines of §1.27 that the repair rewrote (lines 4421 and 4426) now run well past the width of their neighbours; rewrapping them would keep the paragraph uniform.

## Previous findings

- The previous report (of `8206d6e`) had no finding (no R-numbered remark). Its other remarks:
- C01 — repaired: "its stack `h_T` (Tau Ceti `TauCeti.AlgebraicGeometry.StackInGroupoids.ofScheme`)"; "a 1-morphism of §1.18, Tau Ceti `StackInGroupoids.Hom`"; "through Tau Ceti `StackInGroupoids.yonedaEquiv`"; the three names are on the *Needs:* line.
- C02 — repaired: "and through them its §§4.7, 4.8 and 6.5".
- C03 — not repaired (untouched text, §1.18): C01 above.
- N01, N02 — not addressed: N01, N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.27 *ofSchemeEquiv*: source is Tau Ceti's stack of `T` | `StackInGroupoids.ofScheme` at the pin | `ofScheme X := ofSheaf (fppfTopology.yoneda.obj X)`; `ofScheme.objEquiv`: fibre over `T` is the discrete groupoid on `T ⟶ X` | the cited name is the object meant | none |
| §1.27 *ofSchemeEquiv* uses `Pseudofunctor.yonedaEquiv`, not the stack one | `F = GradedQCohAlg.pseudofunctor`; `StackInGroupoids.yonedaEquiv` | the latter needs a `StackInGroupoids` target; graded algebras have non-invertible morphisms (`ℤ → ℤ[t]`), so `F` is none; the former takes any `SchPseudofunctor` | the README's choice is the one that types | none |
| §1.27 scheme points "through `StackInGroupoids.yonedaEquiv`" | the declaration at the pin | `yonedaEquiv T 𝒳 : ((ofScheme T).toSchPseudofunctor ⟶ 𝒳.toSchPseudofunctor) ≌ 𝒳(T)`, defined as `Pseudofunctor.yonedaEquiv.{u+1}`, functor = evaluation at `𝟙 T` | a point `T → X` is an object of `X(T)` | none |
| §1.27 pullback along "a 1-morphism of §1.18, Tau Ceti `StackInGroupoids.Hom`" | the declaration at the pin | `Hom X Y := Pseudofunctor.StrongTrans X.toSchPseudofunctor Y.toSchPseudofunctor`: the strong transformations the bullet composes with | agrees | none |
| Downstream consumers sentence | WeightedBlowUps §§0.3, 1.5, 3.5, 4.7, 4.8, 6.5 at this head | §4.8 takes the image of `f^*I_• → 𝒪_{𝒳′}[t]` for Rees algebras of §3.5 (which cites §§1.22, 1.27); the sentence lists 4.7, 4.8, 6.5 | complete | none |
| Description: "by insertions alone: no existing statement of it changes" | diff of the folder against the merge base | 159 insertions, 0 deletions; 2 headings added (§1.26, §1.27), none removed; 0 Lean declarations changed | true | none |
| Description: the other open revision's §§1.26, 1.27 and the order | QuasicoherentSheavesOnPrestacks pull request's head of this README | its §1.26 effective descent with a relatively ample module, §1.27 twists by torsors; the heads conflict in this README; the order (this one rebases and renumbers) is stated | true | none |
| Description: consumers "0.3 uses §1.26 (… 1.3, 2.2, 2.3, 4.5, 6.3), 1.5 and 3.5 use §1.27 (… 4.7, 4.8, 6.5)"; §4.8 "on StackPointsAndResidualGerbes §§0.3 and 0.4" | WeightedBlowUps README at this head; StackPointsAndResidualGerbes on main | WeightedBlowUps §4.8 cites §0.4 for `ℐ·𝒪_𝒴` and §0.3 for closed substacks; main has "0.3 Immersions and substacks", "0.4 Closed substacks, quasi-coherent ideals …" | true | none |

The rows for the untouched statements (§1.26, the rest of §1.27) stand as in the previous review, of `8206d6e`.

- Source locators checked against the text: 0 new; the diff adds none, and no section of the seeded sample contains a changed passage (the changed passages are in §1.27 and under Downstream consumers).
- Library declarations opened at the pin: 4 (Tau Ceti `StackInGroupoids.Hom` in `TauCeti/AlgebraicGeometry/Stack/StackInGroupoids.lean`; `StackInGroupoids.ofScheme` and `ofScheme.objEquiv` in `Stack/OfSheaf.lean`; `StackInGroupoids.yonedaEquiv` in `Stack/Yoneda.lean`).
- Cross-roadmap citations resolved: WeightedBlowUps §§0.3, 1.5, 3.5, 4.7, 4.8 at this head; StackPointsAndResidualGerbes §§0.3, 0.4 on main; internal §§1.18, 1.22.
- The record: against the merge base `8767275` the folder has 159 lines added and none removed; no layer or item removed or retitled.
- The pull request's text: the title, the summary block and the prose were read against the head; no sentence is contradicted and the revision of this roadmap, its two new sections, the consumers sentence and the order against the other open revision are all stated.
- Automatic checks: all pass on this head; on rerun the check for changes outside the folder lists the WeightedBlowUps files (set aside below). Dependency check output: `depcheck: 30 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged): exit 0, 66 `sorry` warnings, no other diagnostic. No declaration changed, so the binder comparison and the one-tactic probe had nothing new to test.

Overlap check: read PurityForFlatCohomology, StackPointsAndResidualGerbes, VirtualFundamentalClassPartII, ModularCurves, FunctorOfPoints and QuasicoherentSheavesOnPrestacks (at its open head); nothing shared with the changed passages. QuasicoherentSheavesOnPrestacks adds different sections under the ids 1.26 and 1.27, an id collision whose order the description states, not a shared object.

Source independence: changed passages only; 3 passages compared with 3 Tau Ceti docstrings (the only texts the changed lines cite), none shared beyond the declaration names; largest share stacks-project, 906 tagged locators of roughly 2,000; contents not compared, since no layer is added, removed or reordered.

Research link: §1.26 is the finite locally free case (Grothendieck–Gabriel, as Rydh 2013, Theorem (4.1)) beneath Layer 1's Keel–Mori theorem and the tame stacks of Abramovich–Olsson–Vistoli 2008; §§1.26–1.27 serve the weighted blow-ups of Abramovich–Temkin–Włodarczyk and Quek through WeightedBlowUps. Rests on the README (§1.23, Downstream consumers) and rydh-2013 §4.

## Not verifiable

- none

Automatic checks set aside as false positives: the check for changes outside the roadmap folder names the three files of `TauCetiRoadmap/WeightedBlowUps`, the new roadmap folder this pull request itself adds.

## Source issues

- none

## For the human reviewers

- none
