# Review of StableLevyTrees (pull request #5305 at 8930568)

**Verdict:** needs changes

**Summary.** One finding remains, and it is about order, not mathematics: `Suggested.lean` imports the `Suggested` module of StableHeightProcess, which is still an open pull request, so the file does not build at this head. Merging main repaired the other half of that finding (StableSupremumLadder's module is now in the branch), and the seven changed lines are correct: the summary now carries the support hypothesis of §1.4, and the two deprecated lemma names are replaced without changing a type. No small correction and no format note; the two points for the human reviewers stand.

## R01 (P2) — `Suggested.lean` still does not build at this head: the module of StableHeightProcess is absent from the branch

An acceptance test that cannot be elaborated tests nothing at the head a reader checks out. Line 6 of `TauCetiRoadmap/StableLevyTrees/Suggested.lean` imports `TauCetiRoadmap.StableHeightProcess.Suggested`; the folder `TauCetiRoadmap/StableHeightProcess/` is in no branch but its own pull request's, so the build of the module reports "bad import" and elaboration stops at line 1 ("object file … of module TauCetiRoadmap.StableHeightProcess.Suggested does not exist"). The import of StableSupremumLadder (line 5) now resolves, since main is merged into the branch.

The statements are not the problem. On a copy that puts StableHeightProcess's `Suggested.lean`, as it is at the head of its pull request, in front of this file, everything elaborates at the pins: no error, `sorry` on this file's 25 targets, and no other warning. So no change of text is asked for: the file builds once StableHeightProcess is on main and main is merged into this branch again, as the description says. Restating the supplier's definitions here would duplicate them and is not asked for.

## Previous findings

- R01 — partly repaired: main is merged, so line 5 (`StableSupremumLadder`) resolves; line 6 still imports `TauCetiRoadmap.StableHeightProcess.Suggested`, absent from the branch, and the module does not build. Raised again as R01.
- C01 — repaired: the summary now reads "started from a finite `μ` carried by some `[0, A]` and charging every open subinterval of `[0, A]`", the hypothesis of the item of §1.4 and of its Lean statement.
- C02 — repaired: the description lists StableSupremumLadder under "Merged" and says the file "builds upstream once #5303 is on `main` and `main` is merged into this branch".
- N01 — repaired: `toUnit` and `unitTime` use `continuous_induced_dom`; the probe copy shows no deprecation warning, and both types are unchanged.

## Verified sound

Adversarial table for the changed passages (values computed on each side).

| statement | instances tried | README / Lean side | computed / source side | result | change |
|---|---|---|---|---|---|
| Summary, first headline (changed) against §1.4 `exists_isPoissonRandomMeasure_graftPointMeasure_killedHeight` | `μ = δ_1` (`A = 1`); `μ = cδ_0`, `μ = 0` (`A = 0`); `μ = Leb` on `[0, 1]` | summary: finite, carried by `[0, A]`, charging every open subinterval | Lean: `μ (Icc 0 A)ᶜ = 0`, `0 < μ (Ioo c d)` for `0 ≤ c < d ≤ A`. `δ_1`: `μ(Ioo 0 ½) = 0`, excluded; `A = 0`: no `c < d ≤ 0`, vacuous, admitted; Lebesgue: `d − c > 0`, admitted | summary, §1.4 item and Lean agree | none |
| `toUnit` (changed body) | elaborated type | README §1.1: restriction of a path of `C(ℝ≥0, ℝ)` to `[0, 1]` | `toUnit : C(ℝ≥0, ℝ) → C(↑I, ℝ)`; pinned Mathlib proves `continuous_subtypeVal` by `continuous_induced_dom`, old name a deprecated alias | type unchanged, warning gone | none |
| `unitTime` (changed body) | elaborated type; `a = 0` | README §1.1: `s ↦ g(a s)` on `[0, 1]` | `unitTime : ℝ → C(ℝ≥0, ℝ) → C(↑I, ℝ)`; `a = 0` gives the constant `g(0)`, as before | type unchanged | none |
| `Suggested.lean` at the pins (R01) | this head; copy with StableHeightProcess's file at its open head in front | module build | head: missing object file for line 6, "bad import". Copy: no error, 25 `sorry` warnings from this file (41 from the supplier's), nothing else | fails at this head only | R01 |

The rows for the statements the change does not touch stand as in the previous review, of `8729431`.

Supplier citations of the changed passage.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary | StableHeightProcess §4.5 | yes (open head) | yes | "The two height paths at a mark of the level local time"; `IsExcursionHeight.lintegral_levelLocalTime_height_pair` with `IsAncestralPairLaw`, read in its `Suggested.lean` |
| Summary (via §1.4) | StableHeightProcess §3.4 | yes (open head) | yes | `killedHeight H μ x`, the height started from a measure; the changed sentence's `H^μ` |
| Summary (via §1.4) | SpatialPointProcessFoundations §5.1 | yes (main) | yes | `IsPoissonRandomMeasure`, "Definition, existence and uniqueness" |

- Source locators checked against the text: none new; the diff changes no locator (the seven checked in the previous review, all in DLG05, stand).
- Library declarations opened at the pin: `continuous_subtypeVal`, `continuous_induced_dom` and the deprecated alias `continuous_subtype_val` (Mathlib `Topology/Constructions.lean`).
- Supplier declarations opened: StableHeightProcess `killedHeight`, `IsHeightProcess`, `ancestralExponent`, `IsAncestralPairLaw`, `IsExcursionHeight.lintegral_levelLocalTime_height_pair` (its `Suggested.lean` at the open head); BienaymeGaltonWatsonTrees `PlaneForest.heights_getD_eq` (main).
- Cross-roadmap citations resolved in the changed passage: 3 of 3.
- Elaboration: at this head `lake env lean` stops at the import of line 6; on the copy described in R01, no error and `sorry` the only warning. `#check` of the two changed definitions on that copy gives the types in the table; no other declaration changed.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: none against the merge base (the head's first parent is main's commit at the merge). The diff adds, removes and reorders no layer, heading or Lean declaration.
- Pull request's text read against this head: no sentence contradicted; it states the supplier still open, the merged one, and the replacement of the deprecated name.

Overlap check: read StableHeightProcess (open), ContinuumRandomTrees, StableSupremumLadder, SpectrallyPositiveLevyProcesses, SkorokhodSpace (main) as in the previous review; nothing shared: the killed height and the mixture law of the two height paths are StableHeightProcess's, the graft measures and their Poisson law are this roadmap's.

Source independence: changed passages only; 1 passage compared (the summary sentence, a restatement of the roadmap's own §1.4 hypothesis, citing no source), none shared; largest share DLG, as in the previous review; the diff adds, removes and reorders no layer, so the contents comparison stands. D03 could not be read.

Research link: the headlines are Duquesne–Le Gall (2002, 2005, 2006) on the stable tree and its dimension, and Duquesne (2003) by the route of Kortchemski (2013) on conditioned trees; the README's consumers name Addario-Berry–Donderwinkel–Kortchemski (arXiv:2311.06163). Rests on the README and on DLG, DLG05, DLG06, K as read.

## Not verifiable

- D03 (Duquesne, Ann. Probab. 2003), the printed page numbers of K, and Feller, vol. II, §XVII.5, Theorem 3: as in the previous review; the change touches none of their locators.

Automatic checks set aside as false positives: BienaymeGaltonWatsonTrees' `PlaneForest.heights_getD_eq` was read as a name this roadmap claims to declare, because `Suggested.lean` declares another name under `PlaneForest.`; the README cites it as the supplier's, with its section, and the supplier declares it. The imports of roadmap modules that are on main (ContinuumRandomTrees, FractalGeometry, SpectrallyPositiveLevyProcesses, StableSupremumLadder) follow what those roadmaps' own files do; only the import of the module that is not on main is raised (R01).

## Source issues

- none

## For the human reviewers

- Licence: four short names of `Suggested.lean` (`forestHeight`, `forestHit`, `forestContour`, `recordCount`) also occur in the author's library random-trees-lean (tag `v1.0.1`, Apache-2.0), per the README's prior-work section; that repository was not read.
- Not tested: D03, cited for the bridge (§4.1), the walk in §4.2 and a remark on its normalisation at `α = 2` (Conventions), could not be read; wording and locators were not compared with it.
