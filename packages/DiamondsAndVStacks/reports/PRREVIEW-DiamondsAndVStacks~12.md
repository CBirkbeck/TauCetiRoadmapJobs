# Review of DiamondsAndVStacks (pull request #6707 at 1b74149)

**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `d76762b`, together with a first reading of the pull request's title and description against this head. The only change adds three items to the *Needs:* line of D2.7: PerfectoidSpaces §P1.1, AdicSpacesPartII §R0.4 and AdicSpacesPartIII §R3.9. All three sections are on `main`, state what the separatedness step of D2.7 uses, and create no upward or cyclic supply; the title and description agree with the head. Accepted with no finding. One small correction and one format note, both on untouched text and carried from the previous review, do not block; nothing is left for the human reviewers.

## C01 — Untouched text: `TauCetiRoadmap/DiamondsAndVStacks/Suggested.lean` still states with `sorry` theorems that the pinned Tau Ceti proves, and the README names none of them

A reader of `Suggested.lean` is told these are open targets, but the Tau Ceti pin `f98bd9c` proves them: `openCoversSplit_iff` and `IsWLocalSpace.isHomeomorph_connectedComponentsMk` (`TauCeti/Topology/Spectral/WLocal.lean`), `isFlasque_constantSheaf` (`TauCeti/Topology/Sheaves/Flasque/ConstantSheaf.lean`), `spectralSpace_quotient` (`TauCeti/Topology/Spectral/Quotient.lean`), and, as the previous review listed, `exists_isCutoffCardinal_gt`, `spectralSpace_inverseTopology`, `isSpectralSubmersion_limMap` and `t2Space_quotient_of_isClosed`. The README has no `*In Tau Ceti:*` line.

A separate pull request could keep every README item with its statement, add an `*In Tau Ceti:*` line naming the declaration that realises it, and drop those statements from `Suggested.lean`.

## N01 — Untouched text: README, D2.6 and D2.7 (lines 3448–3480 and 3539–3561): backticked names of this roadmap's own, such as `Geometry.O_isSheaf_v` and `Geometry.ORing`, are declared nowhere

A reader who searches `Suggested.lean` for these names finds nothing. They could be written in prose, as proposed names.

## Previous findings

- The previous report (of `d76762b`) had no finding. Its small correction on the D2.7 *Needs:* line is repaired: "PerfectoidSpaces §P1.1 (uniformity); AdicSpacesPartII §R0.4 (the Tate norm and the spectral seminorm); AdicSpacesPartIII §R3.9 (Berkovich's maximum formula)". Its other small correction and its format note concern untouched text and are C01 and N01 above.

## Verified sound

| Statement | Instances | Values computed on each side | Result | Change |
|---|---|---|---|---|
| D2.7 separatedness step with the new needs: for perfectoid `(R, R⁺)`, `R → ∏_x k(x)^` is injective | `R = K × K`, `f = (1, 0)`; `R = K[ε]/ε²`, `f = ε`; `R = 0` | `K × K`: `\|f\|_sp = 1`, a point of factor 1 gives `1 ≠ 0`. `K[ε]/ε²`: `\|ε\|_sp = 0`, every point kills `ε`, map not injective; excluded by §P1.1 (uniform). `R = 0`: `M(0) = ∅`, `0 → 0` | ✓ for uniform `R`; all inputs now cited | — |
| AdicSpacesPartII §R0.4 as cited: kernel of the spectral seminorm of `(R, d)` is `⋂ₙ ϖⁿR°°` | `R` uniform Hausdorff (`R°` bounded); `ℚ_p`, `d = (ℤ_p, p, 1/p)` | uniform: `⋂ₙ ϖⁿR°° ⊆ ⋂ₙ ϖⁿR° = closure of 0 = 0`, so a norm. `ℚ_p`: `\|x\|_sp = \|x\|_p`, kernel `0` | ✓ | — |
| AdicSpacesPartIII §R3.9 as cited: `lim ‖fⁿ‖^{1/n} = max_{α ∈ M(R)} α(f)` for a Banach ring | `R = ℚ_p`, `f = p`; `R = K[ε]/ε²`, `f = ε` | `ℚ_p`: `M` one point, both sides `1/p`. Dual numbers: both sides `0` | ✓; for `f ≠ 0` in uniform `R` gives `α(f) > 0`, and `α ≤ 1` on `R° ⊇ R⁺`, so `α ∈ Spa(R, R⁺)` | — |

The rows of the previous review for untouched statements stand as in that review, of `d76762b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D2.7 | PerfectoidSpaces §P1.1 | yes, on `main` ("P1.1 perfectoid Tate rings, perfectoid algebras and perfectoid Tate pairs") | yes: condition (a), `R°` bounded, and `IsPerfectoidTateRing.isReduced` | added by the change |
| D2.7 | AdicSpacesPartII §R0.4 | yes, on `main` ("R0.4 the spectral seminorm, uniformization and the uniform completed tensor product") | yes: *tate-ring-norm* (`tateNorm d`) and *spectral-seminorm* with its kernel `⋂ₙ ϖⁿA°°` | added by the change |
| D2.7 | AdicSpacesPartIII §R3.9 | yes, on `main` ("R3.9 the Gel'fand spectrum of a Banach ring") | yes: the maximum formula for a complete normed ring, no base field; the supremum is attained for `A ≠ 0` | added by the change |
| D2.7 | PerfectoidSpaces §P2.5 | yes, on `main` ("P2.5 completed residue fields") | yes: the map to the completed residue field of each point, kernel the support | unchanged item of the changed line |
| D2.7 | PerfectoidSpaces §§P0.5, P1.9, P2.7, P2.13 | yes, on `main` | yes, as the previous review recorded | unchanged items |

- Change: one line of the D2.7 *Needs:* line replaced by three. No heading, layer, item, locator or Lean declaration added, removed or renumbered; all seven layers of the merge base are present.
- Supplier citations resolved on `main` (e1bf4b3): the three added sections and §P2.5 opened and read; AdicSpacesPartII and AdicSpacesPartIII are on `main` and were already suppliers of this roadmap (the supplier contracts name both).
- Tau Ceti declarations reopened at `f98bd9c` for C01: `openCoversSplit_iff`, `isFlasque_constantSheaf`, `spectralSpace_quotient`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DiamondsAndVStacks/Suggested.lean` gives 21 `declaration uses sorry` warnings and nothing else; no `set_option`. The file is unchanged, so no one-tactic probe was rerun.
- Dependency check: `depcheck: 39 roadmaps, 128 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Automatic checks: all passed; the only note is the bare `import Mathlib`, which is form.
- Pull request text: the title names DiamondsAndVStacks; "one in DiamondsAndVStacks", "No section is added, renumbered or relabelled" and the *Needs:* bullet for D2.7 (§P2.5, and for the injectivity §P1.1, AdicSpacesPartII §R0.4 and AdicSpacesPartIII §R3.9) match the folder's diff against `main` word for word in substance; "the corrected text cites only sections that are on `main`" holds for this folder. No file changes outside the folders the pull request owns.
- Other open pull requests that change this roadmap: the source pull request of this split conflicts on this README (the description says the two differ on the D2.7 line and that whichever merges second is rebased); the core-roadmap marking merges cleanly. Ids dropped or added in common: none. The seeded sample lies outside the changed passage.

Overlap check: read PerfectoidSpaces, PerfectoidTowers, DiamondsAndVStacksPartII and DiamondEtaleCohomology (main) and AdicSpacesPartII (main and open revision). Uniformity is owned by PerfectoidSpaces §P1.1, the spectral seminorm by AdicSpacesPartII §R0.4, the Gel'fand spectrum and maximum formula by AdicSpacesPartIII §R3.9 (which names D5.13 of this roadmap as a consumer); all three are cited here, none restated. Nothing else is shared by the changed passage.

Source independence: changed passages only. The added words are three glosses of other roadmaps' section titles and contain no source wording, so 0 passages were compared with 0 sources. The largest share is [ECD], with 429 of 555 bracketed source citations. Contents were not compared, because no layer was added, removed or reordered.

Research link: D2.7 is the v-descent theorem of Scholze, Étale cohomology of diamonds (2017, Thm 1.2 and Thm 8.7), on which the diamond formalism of Scholze–Weinstein's Berkeley lectures (2020) and DiamondEtaleCohomology build. This rests on the README's summary and reference list.

Scope: mainstream mathematics — p-adic geometry. Scholze–Weinstein, Berkeley Lectures on p-adic Geometry, Annals of Mathematics Studies, Princeton University Press 2020 (publisher's page read) states diamonds, v-sheaves and `Y^◇`; Scholze, Étale cohomology of diamonds, is an arXiv preprint whose listing says final version to appear in Astérisque. No cited author matches the pull request's author.

## Not verifiable

- The journal data of Scholze, Perfectoid spaces ([Sch12]) could not be read from the publisher's page (it redirected to a sign-in); it carries no headline target and the changed passage adds no locator into it.

## Source issues

- none

## For the human reviewers

- none
