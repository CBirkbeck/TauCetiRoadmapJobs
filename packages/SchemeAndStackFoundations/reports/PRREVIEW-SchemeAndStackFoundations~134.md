# Review of SchemeAndStackFoundations (pull request #4787 at 03c711f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 23 lines changed since `8206d6e`. The previous report had no finding; its three small corrections are repaired: §1.27 now cites Tau Ceti's `StackInGroupoids.Hom`, `ofScheme` and `yonedaEquiv`, the consumers sentence names WeightedBlowUps §4.8, and §1.18 carries an *In Tau Ceti:* line whose eight names all exist at the pin with the statements §1.18 gives. Accepted with no finding and no small correction; three format notes (two carried over), none blocking. Nothing is left for a human to decide.

## N01 — Layer 1's opening paragraph (lines 2658–2667) lists what the layer builds and stops at Galois gerbs; one clause each for coarse spaces of finite locally free quotients (§1.26) and graded quasi-coherent algebras on stacks (§1.27) would keep that guide complete.

## N02 — §1.27 carries no locator. The 2-Yoneda lemma that §1.18 cites (Stacks, Categories, Lemma 4.41.2 (004B)) would anchor *ofSchemeEquiv*, and §1.22's citation (Stacks, Definition 96.11.1 (06WG)) the family description.

## N03 — §1.18's statement (line 3670) writes the fibrewise-equivalence predicate in code font as `IsFibrewiseEquiv`, while the *In Tau Ceti:* line added beneath it names `StackInGroupoids.Hom.IsFiberwiseEquiv`; a reader who searches the library for the first spelling finds nothing. Using the library's spelling in the statement would align the two.

## Previous findings

The previous report (of `8206d6e`) had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: §1.27 now reads "a 1-morphism of §1.18, Tau Ceti `StackInGroupoids.Hom`", "its stack `h_T` (Tau Ceti `TauCeti.AlgebraicGeometry.StackInGroupoids.ofScheme`)", "through Tau Ceti `StackInGroupoids.yonedaEquiv`"; the three names are on its *Needs:* line.
- C02 — repaired: "and through them its §§4.7, 4.8 and 6.5".
- C03 — repaired: §1.18 keeps its statement and adds an *In Tau Ceti:* line with eight declarations, each found at the pin.
- N01 — not repaired: N01 above.
- N02 — not repaired: N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.18 *In Tau Ceti:* `StackInGroupoids` | the structure at the pin against §1.18's definition | fields: `toSchPseudofunctor`, `isGroupoid` per scheme `T`, `isStack` for `Scheme.fppfTopology`; equals "groupoid fibres and an fppf stack" | same object | none |
| same: `Hom`, `Hom.IsFiberwiseEquiv` | definitions at the pin | `Hom X Y := Pseudofunctor.StrongTrans` of the underlying pseudofunctors; predicate: every `f.app (.mk (op T))` an equivalence; namespace `StackInGroupoids.Hom` | names and statements match | N03 |
| same: `ofSheaf`, `ofScheme` | definitions at the pin | `ofSheaf (F : Sheaf fppfTopology (Type u))`; `ofScheme X := ofSheaf (fppfTopology.yoneda.obj X)`; fibres discrete | match "stack in setoids of an fppf sheaf" | none |
| same: `yonedaEquiv` | type at the pin | `((ofScheme T) ⟶ 𝒳) ≌ 𝒳(T)`, defined as `Pseudofunctor.yonedaEquiv.{u+1}`; functor is evaluation at `𝟙 T`; tagged 004B | matches `Hom(h_T, X) ≃ X(T)` | none |
| same: `isFiberedInGroupoids`, `limit` | statements at the pin | `(CoGrothendieck.forget X).IsFiberedInGroupoids`; `limit : StackInGroupoids.{max u w}` for a small diagram of fppf stacks with groupoid fibres | match | none |
| §1.27 *ofSchemeEquiv* as a specialization | source of `Pseudofunctor.yonedaEquiv` with `F = GradedQCohAlg.pseudofunctor` | source `(ofScheme T).toSchPseudofunctor ⟶ F`, the same `h_T` that `StackInGroupoids.yonedaEquiv` uses; so `x^*R ↔ R_x` composes | consistent | none |
| Downstream consumers sentence | WeightedBlowUps §§3.5, 4.7, 4.8 at this head | §4.8 takes the image of `f^*I_• → 𝒪_{𝒳′}[t]` and cites 3.5 and 4.7, which use §1.27; now listed | complete | none |

The rows for the untouched statements stand as in the previous review, of `8206d6e`.

- Source locators checked against the text: 0 new (the diff adds none); the seeded sample (0.1 … 5.10) lies wholly in text the change neither alters nor cites.
- Library declarations opened at the pin: 8, all Tau Ceti, in `TauCeti/AlgebraicGeometry/Stack/StackInGroupoids.lean` (`StackInGroupoids`, `Hom`, `Hom.IsFiberwiseEquiv`, `isFiberedInGroupoids`, `ofSheaf`), `Stack/OfSheaf.lean` (`ofScheme`), `Stack/Yoneda.lean` (`yonedaEquiv`), `Stack/Limit.lean` (`limit`).
- Cross-roadmap citations resolved at this head: WeightedBlowUps §§3.5, 4.7, 4.8 and its *Needs:* lines citing §§1.26, 1.27.
- The record: against the merge base the folder has 162 insertions and no deletion; no layer or item removed or retitled.
- The pull request's text: the description states the revision, §§1.26–1.27, the §1.18 line, the consumers sentence with 4.8 and the rebase order against QuasicoherentSheavesOnPrestacks; nothing contradicted by the head.
- Automatic checks: all pass on this head; on rerun only the check on changes outside the folder reports (set aside below). Dependency check output: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged): exit 0, 66 `sorry` warnings, no other diagnostic. No declaration added or changed, so the binder comparison and the one-tactic probe had nothing new to test.

Overlap check: read PurityForFlatCohomology, StackPointsAndResidualGerbes, ModularCurves, FunctorOfPoints and QuasicoherentSheavesOnPrestacks as in the previous review; nothing shared with the changed passages. The id collision of §§1.26–1.27 with the open QuasicoherentSheavesOnPrestacks revision has its order stated in the description.

Source independence: changed passages only; 4 passages compared with 0 sources and 4 Tau Ceti docstrings, none shared (the added text is declaration names and three citing clauses); largest share stacks-project, 906 tagged locators of roughly 2,000; contents not compared, since no layer is added, removed or reordered.

Research link: §1.26 is the finite locally free case (Grothendieck–Gabriel, as Rydh 2013, Theorem (4.1)) beneath Layer 1's Keel–Mori theorem and the tame stacks of Abramovich–Olsson–Vistoli 2008; §§1.26–1.27 serve the weighted blow-ups of Abramovich–Temkin–Włodarczyk and Quek through WeightedBlowUps. Rests on the README (§1.23, Downstream consumers) and rydh-2013 §4.

## Not verifiable

- none

Automatic checks set aside as false positives: the check for changes outside the roadmap folder names the three files of `TauCetiRoadmap/WeightedBlowUps`, the new roadmap folder this pull request itself adds.

## Source issues

- none

## For the human reviewers

- none
