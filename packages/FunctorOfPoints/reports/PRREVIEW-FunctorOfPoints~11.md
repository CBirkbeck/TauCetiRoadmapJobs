# Review of FunctorOfPoints (pull request #2465 at f06817b)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair introduces no new problem. `Suggested.lean` no longer carries a `set_option`; `descentComparisonAppIso` now elaborates under the pinned defaults, and the file elaborates with `sorry` as its only warning. The small correction and the format note of the previous review are repaired as well, so this report has no findings, no small corrections and no format notes. The questions left for the human reviewers are unchanged.

## Previous findings

- R01 — repaired: the `set_option … in` line before `descentComparisonAppIso` is gone and the rewrite is `erw [CategoryTheory.Functor.map_id, …]` (`Suggested.lean` lines 204–217); the file contains no `set_option` and elaborates at the pins.
- C01 — repaired: README lines 283–286 now read "Naturality and invertibility (`descentComparison_isIso`) then hold by construction … The substantive compatibility proof target is the unit identity"; the docstring of `descentComparison_isIso` begins "Sanity check, by construction".
- N01 — repaired: the rewrite list is broken over lines 215–216 of `Suggested.lean`; no line of the file exceeds 100 characters.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 `descentComparisonAppIso` | compatibility field of `isoMk` at indices `i, j`, elaborated with no option | left side `coaction ≫ f_i^* f_{j*}(𝟙)` rewrites to the coaction; right side `𝟙 ≫ f_i^*(η_j M)` to `f_i^*(η_j M)`; closed by `descentCoalgebraHom_ofObj`; file elaborates | data is `Iso.refl` on each `f_i^* M`; holds under the defaults | none |
| 1.4 `descentComparison_isIso` | components at `M`; README sentence against the Lean proof | each component is `(descentComparisonAppIso …).hom`, an `Iso.hom`; proof is `infer_instance` plus `NatIso.isIso_of_isIso_app`, no `sorry` | holds by construction, as README lines 283–286 and the docstring now say | none |
| 1.4 `descentCoalgebraHom_ofObj` (cited by the changed text as the remaining target) | statement at lines 198–202 against the previous head | unchanged; still admitted (warning at line 198); it is the only open obligation of the comparison | README's "substantive compatibility proof target is the unit identity" is accurate | none |

The rows for untouched statements stand as in the previous review, of `37a2358`.

- Source locators checked against the text: none new; the changed passages cite no source and no sampled target lies in them (§1.4's changed sentences carry no locator).
- Library declarations relied on by the changed proof: `DescentDataAsCoalgebra.isoMk` and `NatIso.isIso_of_isIso_app`, both resolved by the elaboration at the pin.
- Cross-roadmap citations: the changed passages add none; none is unresolved.
- Dependency check: `depcheck: 41 roadmaps, 334 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration at the pins: `sorry` the only warning (23 admitted theorems, the same as at the previous head); no `set_option`; no definition with a `sorry` body; no change outside the folder.
- Elaborated types of `descentCoalgebraHom_ofObj`, `descentComparisonAppIso`, `descentComparison`, `descentComparison_isIso` read again: each keeps `[Category C]`, `[HasPullbacks C]` and the base-change hypothesis; unchanged by this head.
- Pull request text: the description's "a specified invertible natural transformation to the canonical coalgebra comparison, with identity components" and "Only the expected admitted-target warnings remain" agree with this head; nothing in it is contradicted or left unstated by the change.

Overlap check: read SemiringSchemes (open), SchemeAndStackFoundations (main), QuasicoherentSheavesOnPrestacks (open), AlgebraicModuliForArithmeticGeometry (main), as in the previous review; nothing shared is added by this change, which alters one proof, one docstring and three README sentences and introduces no object.

Source independence: changed passages only; 2 passages compared (README lines 283–286, the docstring of `descentComparison_isIso`) with 0 sources, since they cite none and paraphrase none; largest share Stacks project, 40 of about 54 distinct in-text locators; contents compared with the Stacks project in an earlier review: independent (no layer added, removed or reordered). Demazure–Gabriel, Jantzen, Eisenbud–Harris, EGA II and Bosch–Lütkebohmert–Raynaud could not be read.

Research link: Layers 0–3 are the commutative-ring case of the relative schemes of Toën–Vaquié (2009), consumed by the SemiringSchemes roadmap; Layer 2 is the module theory over functors of Strickland (1999), §2.6 and §3. Rests on the README's Scope and References and on Strickland's text.

## Not verifiable

- Demazure–Gabriel, Jantzen, Eisenbud–Harris, EGA II, Bosch–Lütkebohmert–Raynaud: as in the previous review, not readable; none is cited in the changed passages.

Automatic checks set aside as false positives: of the six backticked names reported as claimed declarations of this roadmap, two are library declarations cited as suppliers (Mathlib's closed-immersion lemma for a surjective ring map, Tau Ceti's properness of the Grassmannian) and four are names the README's Naming paragraph declares to be proposed interfaces. The report that the four descent-comparison declarations lost `[Category C]` and `[HasPullbacks C]` is wrong: both binders are in their elaborated types.

## Source issues

- none

## For the human reviewers

- Scope: README lines 35–43 and 63–76 require the native theory (quasi-compact, separated, proper, LFP, smooth, valuative criteria, Chevalley) proved without Mathlib's scheme theory, which already has these for `Scheme`; the repository README asks not to grow "a redundant theory" beside Mathlib.
- Scope: step 3 of §2.3 and SchemeAndStackFoundations §1.1 (`qcoh_fpqc_descent`) each need the affine descent theorem for modules; this roadmap states it, the one on main uses it unnamed.
- Scope: the headline theorems are textbook results (Demazure–Gabriel 1970, EGA II 1961, Stacks project); the research articles in References are Toën–Vaquié 2009 and Strickland 1999.
- Licence: the description says the text is the author's draft from a `jamesborger/semirings` workspace, contributed under Apache 2.0, integrated with AI assistance; that workspace was not read.
- Not tested: Layers 2, 3 and 5 cite Demazure–Gabriel Chapitre I (§§1, 2, 4); its table of contents could not be read, so their arrangement was not compared with it.
- Process: the description asks that review results go to James Borger and that nothing merge without his approval.
