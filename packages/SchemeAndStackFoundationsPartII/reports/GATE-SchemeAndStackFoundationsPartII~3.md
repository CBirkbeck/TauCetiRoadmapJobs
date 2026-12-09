# GATE-SchemeAndStackFoundationsPartII~3: answer to human review at 7fca6d3

There is one comment, by loefflerd: the pull request has been unblocked and "will need a merge of master (if it is still relevant)". It makes two points, numbered H01 (the merge) and H02 (relevance). The repair is one commit on top of `7fca6d3`, new head `e2095932`, not pushed. It changes 25 lines of `TauCetiRoadmap/SchemeAndStackFoundationsPartII/README.md`, all in the two library-supplier tables of `## Exact supplier contracts`, and leaves `Suggested.lean` unchanged.

## H01 (loefflerd) — applied differently

The branch (merge base `45f58dbe`, 2447 commits behind) merges into main (`32b7b48`) with no conflicts, checked with `git merge-tree` both before and after the repair. The merge commit itself is left to the worker, because this job may only commit inside the roadmap folder. What the merge changes for this roadmap is the pin: the lake manifest moves from Tau Ceti `2fd255d` / Mathlib `1b1ccf4` (Lean v4.36.0-rc2) to Tau Ceti `f98bd9c` / Mathlib `9a422c5` (Lean v4.37.0-rc1). The README was repaired for those pins in two ways:

- **Line numbers.** Both tables say that file and line numbers are those of the content repository's pin, but 25 of their line numbers had moved on main. Each row now points at its declaration line at main's pin, checked mechanically row by row; every row passes. The changes are: `HenselianRing` 81→80, `AdicCompletion.flat_of_isNoetherian` 378→375, `CategoryTheory.HasExt` 55→54, `hasExt_of_hasDerivedCategory` 88→87, `Abelian.extFunctor` 437→433, `presheafToSheaf` 74→76, `cohomologyPresheafFunctor` 70→73, `UniformSpace.Completion` 291→292, `Completion.algebra` 198→201, `Unitization.instCommRing` 559→551, `Unitization.fstHom` 662→675; `CommAlgCat.fppfTopology` 61→89, `isCoverDense_algSpec` 99→145, `pointsPresheaf_isSheaf` 57→65, `pointsFppfSheaf` 72→80, `AlgHom.mapValue` 143→178, `convCommGroupOfSemiring` 232→322, `smoothAffineGroupSchemeProperty_inverseImage` 99→95, `coordinateHopfAlgebra` 298→289, `cartierDual` 321→312, `Henselization.completionEquiv` 155→154, `WeilRestriction` 228→244, `baseChangeAlgEquiv` 431→481, `WeilRestriction.instSmooth` 60→58, `multiplicativeGroupPoints` 65→75 (naturality 89→111), `cohomologyZeroSectionsEquiv` 195→231 and `cohomologyPresheafObjIsoOverH` 141→243.
- **One description was wrong at main's pin.** The row for `CategoryTheory.Sheaf.cohomologyPresheafObjIsoOverH` (README line 418) said:
  - **old:** "… the slice site over U, when restriction to the slice and its left adjoint are exact; stated for sheaves valued in abelian groups of the site's morphism universe."
  - **new:** "… the slice site over U, for sheaves valued in abelian groups of the site's morphism universe, given sheafification and `Ext` groups on the site and on the slice; the exactness of restriction to the slice and of its left adjoint, on which it rests, is proved there and not assumed."

  At the branch's pin the declaration took the instance arguments `IsRightAdjoint` and `PreservesFiniteColimits` on `J.overPullback`, and `PreservesFiniteLimits` on the sheaf pullback along `Over.forget U`. At main's pin, `TauCeti/CategoryTheory/Sites/SheafCohomology/Over.lean:243` takes only `HasSheafify` and `HasExt` on `J` and on `J.over U`. The §2.0 bullet that uses this declaration (line 186) describes the argument, not the hypotheses, and stays correct.

Everything else the README and `Suggested.lean` say about the libraries holds at main's pin unchanged:

- **The Lean file.** `Suggested.lean` elaborates against main's pinned Mathlib and Tau Ceti with only the two `sorry` warnings (lines 102 and 130).
- **Library names.** All 27 Mathlib and Tau Ceti names in the README that live in modules built at main's pin resolve in a scratch `#check` file with 0 errors. For the modules not built there (Points, CartierDuality.BaseChange, Henselization, WeilRestriction, Laurent.Smooth, MultiplicativeGroup.WeilRestriction), the declaration headers are textually identical at both pins and their namespaces are unchanged. Among the built modules, the only signature change is the one to `cohomologyPresheafObjIsoOverH` above.
- **The universe claim.** README §2.0 line 171 and the module docstring say that sheafification of `AddCommGrpCat.{u}`-valued presheaves on the affine fppf site is not available at the pins, while for `AddCommGrpCat.{u+1}` it is. This still holds at main's pin. `#synth HasWeakSheafify (TauCeti.CommAlgCat.fppfTopology R) AddCommGrpCat.{u+1}` succeeds (`instHasWeakSheafifyOfHasSheafify`), and the same query for `AddCommGrpCat.{u}` and for `Type u` fails. Main's new `HasCofinalSmallCovers` machinery (`TauCeti/CategoryTheory/Sites/CofinalSmallCovers.lean`) has instances only for the Zariski, étale and fppf topologies of `Scheme.{u}` (`TauCeti/AlgebraicGeometry/Sites/Big/Sheafify.lean:101–112`) and their slices. No Tau Ceti file gives an instance for `CommAlgCat.fppfTopology`. The new `TauCeti.CommAlgCat.fppfSheafEquiv` (`Fppf.lean:169`) takes the equivalence of pushforward as a hypothesis.

## H02 (loefflerd) — answered

The roadmap is still relevant, and main expects it.

- **Main expects it.** Main has no `TauCetiRoadmap/SchemeAndStackFoundationsPartII` folder, so this is not a second copy. Main's PurityForFlatCohomology names this roadmap as the importer of its Layer 3 and §7.10, in its *Scope and ownership* ("Owned here and to be imported by later roadmaps", README lines 234–244) and in *Downstream consumers* (line 3312). Main's PerfectoidQuotientsPartII lists it as the consumer of its §§Q7.1–Q7.3 (line 1652).
- **No one else plans this content.** No roadmap on main or at any open head states the results this roadmap owns: CS24 Lemmas 5.6.2–5.6.5, Theorem 5.6.6, Example 5.6.7, Remark 5.6.8, Corollaries 5.6.9–5.6.13, Lemma 5.7.1 and Theorem 5.7.2, and BC22 §2.1. A `roadmaps grep` for these locators, for Bouthier–Česnavičius and for henselian nonunital subrings finds only this pull request and one citing sentence. That sentence is PurityForFlatCohomology §0.3 (line 971), which names Corollary 5.6.9 as a consumer of its limit formalism. PurityForFlatCohomology's ownership stops at CS24 §§5.2.4–5.2.10, 5.3.7–5.3.8, 5.4.3–5.4.5 and 5.5.
- **The pinned Tau Ceti does not already have it.** Tau Ceti at main's pin has no fppf cohomology of finite locally free groups. Its new sheaf-cohomology material is the Kummer sequence on big sites of schemes (`TauCeti/AlgebraicGeometry/Sites/Big/Kummer.lean`) and nonabelian H¹ of commutative group objects (`TauCeti/CategoryTheory/Sites/NonabelianCohomology/Abelian/GrpObj.lean`). So `pointsAddFunctor`, `coefficientSheaf`, `flatCohomology` and `IsHenselianNonunitalSubring` duplicate nothing at that pin.
- **Every citation resolves on main.** The cross-roadmap citations of the README were written while their targets were still open pull requests. They now all resolve on main with the content assumed of them:
  - SchemeAndStackFoundations §§0.12, 0.14 (*henselian_pair_characterisations*, *henselian_pair_permanence*, *henselian_smooth_lifting*), 0.15, 0.21, 1.13–1.15, 1.18–1.22, 2.1–2.7, 2.9, 2.9a (*fppfCohomology_algSpec*, supports, long exact sequence, excision), 2.10, 2.11 (`fppf_kummer_sequence` for every n≥1, `finite_pushforward_exact`), 2.15, 2.22 and Layer 4;
  - PurityForFlatCohomology §§0.2, 0.3, 2.1, 3.2–3.6 and 7.10;
  - PrismaticCohomologyPartIII §6.0 (`perfectDieudonneComparison`, `pContinuity`, `excision`; the F/V convention of the Conventions agrees with its Checks for ℤ/p^r and μ_(p^r));
  - HeightsRationalPointsAndObstructions §2.6c (`Brauer.affine_comparison`, line 1050);
  - EnhancedDerivedSheaves E2:towers.1 and E5:animation.1–.4 (with `tot_filteredColimit_of_bounded`);
  - DerivedModuleAlgebra §§0.K.1 and 1.1–1.9;
  - DerivedDeRhamCohomology §1.22 (`DerivedDeRham.completionExchanges`);
  - PerfectoidQuotients §§0.1, 0.4 and 0.6 (`perfectoid_sharp_ideal_completion`);
  - PerfectoidQuotientsPartII §§Q7.1–Q7.3 and Q9.6;
  - ArcTopologyAndDescent §§11.2, 11.5 and 12.7.
- **The four leads in `citations.md` are not defects.** They are names of those roadmaps, not of the pinned libraries.

## Note for after the merge

Main's Tau Ceti proves SP Tag 09XI (1)⇔(5), Gabber's root criterion for an ideal, as `TauCeti.henselianRing_iff_forall_exists_isRoot_X_pow_mul_X_sub_one_add` (`TauCeti/RingTheory/Henselian/RootCriterion.lean:148`). The §2.0 bullet on `IsHenselianNonunitalSubring` (line 202) takes the same input from SchemeAndStackFoundations §0.14 *henselian_pair_characterisations*, which states it. That citation is correct, so it is not a defect. Once the pins are main's, the bullet can name the Tau Ceti theorem as its input. The name was not added in this round because it does not exist at the branch's current pin.

Main's Tau Ceti also now realises several SchemeAndStackFoundations §0.14 items that this README imports by section: `TauCeti/RingTheory/Henselian/SmoothSection.lean` (Elkik lifting), `FilteredColimit.lean` and `Integral.lean`. Those items belong to that roadmap, and the citations by section stay correct.

## Adversarial pass on the changed and re-verified statements

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Row `cohomologyPresheafObjIsoOverH` (line 418) | elaborated signature at both pins | branch pin: 5 instance arguments, including `IsRightAdjoint`, `PreservesFiniteColimits` and `PreservesFiniteLimits`. Main pin: 2 section instances (`HasSheafify J`, `HasExt (Sheaf J)`) plus 2 local (`HasSheafify (J.over U)`, `HasExt (Sheaf (J.over U))`). Conclusion `H' F n U ≅ AddCommGrpCat.of (H (F.over U) n)` at both pins | old text stated a hypothesis the pinned declaration no longer has | reworded (H01) |
| Same row, n=0 | `cohomologyZeroSectionsEquiv` at U, and degree 0 over the terminal object `Over.mkIdTerminal` of the slice | both sides are the sections F(U) | consistent | none |
| §2.0 line 171 and docstring: u-level sheafification unavailable, u+1 available | `#synth` at main's pin for `AddCommGrpCat.{u+1}`, `AddCommGrpCat.{u}` and `Type u` | `instHasWeakSheafifyOfHasSheafify`; failure; failure | true at main's pin | none |
| 25 supplier rows with file:line plus 3 inline "(line N)" | the line text at main's pin for each row | 28 of 28 lines carry the named declaration (e.g. `Over.lean:243` `noncomputable def cohomologyPresheafObjIsoOverH`, `Unitization.lean:675` `def fstHom`) | 25 stale before the repair, 0 after | line numbers moved |
| `pointsAddFunctor`, `coefficientSheaf`, `flatCohomology`, `flatCohomology_henselian_invariance`, `IsHenselianNonunitalSubring`, `flatCohomology_algebraization` | `#check @name` at main's pin, compared with `signatures.md` (branch pin) | six elaborated types identical, e.g. `flatCohomology_algebraization : ∀ {B} [CommRing B] [UniformSpace B] [IsUniformAddGroup B] [IsTopologicalRing B] [HasExt (Sheaf (fppfTopology B) AddCommGrpCat)] (B') …, 2 ≤ n → Bijective …` | no binder lost, no hypothesis changed | none |
| §2.0 bullet (line 202): (A,I) henselian ⟺ I a henselian nonunital subring | I=3ℤ_(3)⊂ℤ_(3) (Check line 209) and I=pℤ_p⊂ℤ_p | 3ℤ_(3): I⊂Jac holds, but T(T−1)−3 has discriminant 13, a non-square in ℚ, so it has no root; both sides false. pℤ_p: both sides true. Tau Ceti `RootCriterion.lean:148` states the same equivalence with I≤Jac(R) in place of quasi-inverses, and these agree: x∈I has quasi-inverse in I ⟺ 1+x is a unit for all x∈I ⟺ I⊂Jac | consistent | none (see note) |

## Checks of the brief

- **`#check` pass.** A scratch file with `#check @name` for the six declarations of `Suggested.lean` was elaborated at main's pin. All six types equal those in `signatures.md` and the README statements of §§2.0, 2.2 and 2.3; nothing in the Lean file changed. A second scratch file with `#check @name` for the 27 library names cited from built modules elaborated with 0 errors.
- **Ownership against open work.** The 36 open roadmap checkouts and all heads indexed by `roadmaps grep` were searched by object, as listed under H02. No other owner exists, and PurityForFlatCohomology on main cedes these results to this roadmap.
- **Sources.** No new source was cited or needed, and no `needs-references.toml` was written.
- **Suspicious text.** The comment contains no instruction beyond the merge request.

## Build, gate and dependency check

- `lake build TauCetiRoadmap.SchemeAndStackFoundationsPartII.Suggested`: `Build completed successfully (18288 jobs).` There are two warnings, `Suggested.lean:102:8` and `:130:8`, both "declaration uses `sorry`".
- Gate at `e2095932`: `gate SchemeAndStackFoundationsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`. It adds the form note about `import Mathlib` on line 3, which is never a finding.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`. There are no UPWARD, CYCLE or `moved:` lines, and every supplier named is on main.
