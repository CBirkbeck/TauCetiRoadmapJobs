# Review of StableLevyTrees (pull request #5305 at 8729431)

**Verdict:** needs changes

**Summary.** The one finding of the previous review still blocks, and it is still about order and not mathematics: `Suggested.lean` imports the `Suggested` modules of StableSupremumLadder (on main since the branch was cut, but not in the branch) and of StableHeightProcess (still an open pull request), so the file does not build at this head. The 66 changed README lines are sound: the mixture law is now derived with its test functions as a stated consequence, the two Duquesne–Le Gall page locators are right, and on a copy that puts both suppliers' files as they are today in front of this file everything elaborates. There are two small corrections and one format note, none blocking; the two points for the human reviewers stand.

## R01 (P2) — `Suggested.lean` still does not build at this head: two imported modules are absent from the branch

An acceptance test that cannot be elaborated tests nothing at the head a reader checks out. Lines 5–6 of `TauCetiRoadmap/StableLevyTrees/Suggested.lean` import `TauCetiRoadmap.StableSupremumLadder.Suggested` and `TauCetiRoadmap.StableHeightProcess.Suggested`. The branch's merge base with main predates StableSupremumLadder, and StableHeightProcess is in no branch but its own pull request's; elaboration stops at the first import ("object file … of module TauCetiRoadmap.StableSupremumLadder.Suggested does not exist"), and the build of the module reports "bad import" for both.

The statements are not the problem. On a copy that prepends StableSupremumLadder's `Suggested.lean` as it is on main and StableHeightProcess's as it is at the head of its pull request, the file elaborates at the pins with no error: `sorry` on the 25 targets and the two deprecation warnings of N01. So no change of text is asked for. Merging main into the branch brings the first module; the second arrives when StableHeightProcess is on main (or now, if the branch is based on that pull request's). Restating the suppliers' definitions here would duplicate them and is not asked for.

## C01 — The summary's sentence on the Poisson law of a killed height omits the support hypothesis that §1.4 carries

The first headline now says that "§1.4 states the Poisson law, of intensity `μ(dt) ⊗ N(h ∈ ·)`, of the grafts of the killed height `H^μ` started from `μ`" (lines 17–18), with no condition on `μ`. The item of §1.4 (lines 349–356) assumes `μ` finite, carried by some `[0, A]` and charging every open subinterval of `[0, A]`, and its Route 1 gives the reason: for `μ = δ_1` the killed height jumps from `1` to `0` at `T_1`, so it is not a continuous path and the identification with `graftPointMeasure` is not the one stated. Nothing downstream is affected, since `M_a`-almost every `(μ, ν)` satisfies the hypothesis (§1.3 (a)). Adding "for a finite `μ` of full interval support" to the summary sentence would make it the statement the layer makes.

## C02 — The description still lists StableSupremumLadder as an open supplier

Under "Suppliers" the description says "Open (depends-on block above): StableSupremumLadder #5302 (…), StableHeightProcess #5303", and later that the file "builds upstream once #5302 and #5303 are on `main`". StableSupremumLadder is on main now (the dependency block at the top of the description already ticks it); only StableHeightProcess is open. The text that would be right: move StableSupremumLadder to the "Merged" paragraph, and say that the file builds once StableHeightProcess is on main and main is merged into this branch.

## N01 — Two warnings besides `sorry`: `continuous_subtype_val` is deprecated at the pinned Mathlib

Unchanged from the previous review: in `toUnit` (line 55) and `unitTime` (line 90) of `Suggested.lean`; the pin asks for `continuous_subtypeVal`.

## Previous findings

- R01 — not repaired: lines 5–6 of `Suggested.lean` still import the `Suggested` modules of StableSupremumLadder and StableHeightProcess; neither folder is in the branch, and the module does not build. Raised again as R01.
- C01 — repaired: §1.4 now has "**The mixture form** (a consequence of the first item, not a target)" with the σ-algebra on point measures and the test functions `G(P^k, P^{k'})`; the summary names the two stated forms. The new summary sentence drops a hypothesis (C01 of this report).
- N01 — not repaired: `continuous_subtype_val` at lines 55 and 90 of `Suggested.lean`, which the change does not touch. Written again as N01.
- N02 — repaired: "DLG05, pp. 29–30" for the mixture reading of Theorem 4.5, and "Theorem 4.2, p. 21, and its proof, p. 22" for `ℓ^a` as the image of `dΛ^a_s`; both read at those pages.

## Verified sound

Adversarial table for the changed passages (values computed on each side).

| statement | instances tried | README / Lean side | computed / source side | result | change |
|---|---|---|---|---|---|
| §1.4 mixture form (changed) | `G = 1`; `α = 2`; `G = e^{−⟨P + P', Φ⟩}` with `w ≡ 4`, `a = 1`, `α = 3/2`; `μ = δ_1` | total mass 1; two independent Poisson of intensity `dt ⊗ N`; `e^{−3}`; excluded by `A`-support hypothesis | `N(Λ^a_ζ) = 1 = M_a(1)`; `ancestralExponent 2 u v = u + v`, sum `2 dt` (Bismut); `α·4^{1/2}·1 = 3`; `H^μ` jumps at `T_1` | agrees with item 2 of §1.4 and StableHeightProcess §4.5 | none |
| Summary, first headline (changed) | exponent at `u = v`; `Φ = 0`; `μ` atomic | `(u^α − v^α)/(u − v)`; `exp(−α∫_0^a w^{α−1})`; no hypothesis on `μ` | supplier's `ancestralExponent α u u = αu^{α−1}`; `w = 0` gives 1; §1.4 asks full interval support | formula agrees; hypothesis missing in summary only | C01 |
| §1.4, DLG05 locators (changed) | (17), (iii), Cor. 3.5, pp. 29–30 | future with `ρ_s` by (17), past with `η_s` by (iii), p. 17; Cor. 3.5 p. 18; intensity `1_{[0,a]}(t) dU_t Θ(dT)` | DLG05 lines 766–774 (p. 17), 824–848 (p. 18: `Q_{η_s}(F₂)Q_{ρ_s}(F₁)`), 1493–1509 (pp. 29–30) | agree; drift `0` here, so `e^{−αa} = 1`, `U` unkilled | none |
| §1.2 locator (changed) | Theorem 4.2 and its proof | theorem p. 21; `ℓ^a` image of `dΛ^a_s` in proof, p. 22 | DLG05 line 1037 (p. 21), lines 1083–1092 (p. 22) | agree | none |
| Conventions, `α = 2` (changed) | `X = √2 B`; `X = B/√2` | exponents `λ²` and `λ²/4` | `E e^{−λ√2 B_t} = e^{tλ²}`; `E e^{−λB_t/√2} = e^{tλ²/4}`; K (arXiv v3, line 364) has `√2` | arithmetic agrees; D03's own text unread | none |
| `Suggested.lean` at the pins (R01) | this head; copy with both suppliers' files as they are now prepended | module build | head: missing object file / "bad import" twice. Copy: no error, `sorry` on 25 targets, 2 deprecation warnings | fails at this head only | R01, N01 |

The rows for the statements the change does not touch stand as in the previous review, of `329f4ad`.

Supplier citations of the changed passages.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary | StableHeightProcess §4.5 | yes (open head) | yes | mixture over `M_a`, past with `μ`, future with `ν`; statement and Lean signature read |
| 1.4 | StableHeightProcess §4.5 | yes (open head) | yes | `IsExcursionHeight.lintegral_levelLocalTime_height_pair`, `F` measurable for the product σ-algebra, `a > 0` |
| 1.4 | StableHeightProcess §1.5 | yes (open head) | yes | `IsAncestralPairLaw`, `ancestralExponent` (diagonal value `αu^{α−1}`) read in its `Suggested.lean` |
| 1.2 | StableHeightProcess §2.4 | yes (open head) | yes | `IsExcursionHeight.ae_shape_of_excursionMeasure` under "Shape and regularity" |
| 1.2 | StableHeightProcess §3.2 | yes (open head) | yes | `IsLevelLocalTime`, `levelApprox` defined there |
| 1.2 | StableHeightProcess §3.3 | yes (open head) | yes | `IsExcursionHeight.exists_isLevelLocalTime`, jointly measurable `Λ` under `N` |
| 1.2 | SpectrallyPositiveLevyProcesses §4.1 | yes (main) | yes | `lifetime` and `excursionSet` defined in "The excursion space" |
| 1.4 | StableHeightProcess §1.6 | yes (open head) | yes | `IsHeightProcess` ("The continuous height process") |
| 1.4 | StableHeightProcess §2.2 | yes (open head) | yes | `IsHeightProcess.ae_eq_excursionHeight` |
| 1.4 | StableHeightProcess §2.4 | yes (open head) | yes | shape of `h` under `N`; continuity and `h = 0` from `ζ` on |
| 1.4 | StableHeightProcess §3.2 | yes (open head) | yes | level local times under `Q` |
| 1.4 | StableHeightProcess §3.3 | yes (open head) | yes | level local times under `N`, exploration at a mark |
| 1.4 | StableHeightProcess §3.4 | yes (open head) | yes | local time at a level of the height started from a measure, which the killed height `H^μ` needs |
| 1.4 | SpectrallyPositiveLevyProcesses §4.2 | yes (main) | yes | `IsExcursionMeasure`, the excursion point measure as a Poisson random measure of intensity `Leb ⊗ n` |
| 1.4 | SpatialPointProcessFoundations §5.1 | yes (main) | yes | `IsPoissonRandomMeasure`: definition, existence, uniqueness |
| 1.4 | SpatialPointProcessFoundations §5.2 | yes (main) | yes | `expNeg` (`expNeg ∞ = 0`), `IsPoissonRandomMeasure.laplaceFunctional_eq_expNeg` |
| 1.4 | SpatialPointProcessFoundations §6.1 | yes (main) | yes | mapping theorem `IsPoissonRandomMeasure.map` |
| 2.4 | StableSupremumLadder §1.1 | yes (main) | yes | `reverseAt`, `map_reverseAt` for every Lévy process on `D` |
| 2.4 | StableSupremumLadder §3.2 | yes (main) | yes | `IsSupLocalTime.exists_measurable_stop` (prefix functionals) |
| 2.4 | StableHeightProcess §1.2 | yes (open head) | yes | `tendstoInMeasure_heightApprox` ("The height at a fixed time") |
| 2.4 | StableHeightProcess §1.6 | yes (open head) | yes | `IsHeightProcess Q H`, the hypothesis of the changed sentence |
| 2.4 | ContinuumRandomTrees §5.3 | yes (main) | yes | `walkHeight` of a word, in "Height and contour functions" |
| 2.4 | SkorokhodSpace §1.2 | yes (main) | yes | `Cadlag.tendsto_iff_exists_orderIso` |
| 2.4 | SkorokhodSpace §1.5 | yes (main) | yes | `Cadlag.concat`, `Cadlag.concat_stop_shift`, `Cadlag.continuousAt_concat` |
| 2.4 | SkorokhodSpace §2.2 | yes (main) | yes | Skorokhod's representation on a Polish space |
| 2.4 | SkorokhodSpace §2.5 | yes (main) | yes | tightness criterion `Cadlag.isTightMeasureSet_iff` |
| 2.4 | SkorokhodSpace §3.3 | yes (main) | yes | `Cadlag.continuousWithinAt_comp` |
| 2.4 | SkorokhodSpace §4.4 | yes (main) | yes | `existsUnique_levyLaw` |
| 2.4 | SkorokhodSpace §4.5 | yes (main) | yes | `tendstoInDistribution_stepPath_of_domainOfAttraction` |
| 2.4 | LevyProcesses §5.1 | yes (main) | yes | `IsLevyProcessInLaw.strongMarkov`, for a stopping time finite almost surely; a fixed time is one |
| 2.4 | SpectrallyPositiveLevyProcesses §1.4 | yes (main) | yes | `IsStableSpectrallyPositive` ("The stable case") |
| 2.4 | BienaymeGaltonWatsonTrees §3.3 | yes (main) | yes | `isGaltonWatson_generationSize` |
| 2.4 | BienaymeGaltonWatsonTrees §3.4 | yes (main) | yes | `bgwLaw_degrees_eq` |

- Source locators checked against the text: 7, all in DLG05 ((17) and (iii), p. 17; Corollary 3.5, p. 18; Theorem 4.2, p. 21; its proof, p. 22; Theorem 4.6 (i), p. 29; the reading of Theorem 4.5, pp. 29–30).
- Library and supplier declarations opened: StableHeightProcess `ancestralExponent`, `IsAncestralPairLaw`, `IsExcursionHeight.lintegral_levelLocalTime_height_pair` (its `Suggested.lean` at the open head).
- Cross-roadmap citations resolved in the changed passages and the *Needs:* lines of the changed sections (1.2, 1.4, 2.4): 33 of 33, each section heading and named declaration found in the cited roadmap.
- Elaboration: at this head `lake env lean` stops at the first missing import; on the copy described in R01 it reports no error, `sorry` on this file's 25 targets, two deprecation warnings. `Suggested.lean` is unchanged since `329f4ad`, so the signature comparison of the previous review stands.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: none. The diff adds, removes and reorders no layer, heading or Lean declaration.

Overlap check: read StableHeightProcess (open), StableSupremumLadder, ContinuumRandomTrees, SpectrallyPositiveLevyProcesses, SkorokhodSpace (main) as in the previous review, and StableHeightProcess §4.5 again at its head; nothing shared: the mixture law of the two height paths is StableHeightProcess's, the graft measures and their law are this roadmap's.

Source independence: changed passages only; 3 passages compared with 1 source (DLG05, pp. 17–18, 22, 29–30), none shared; largest share DLG, as in the previous review; the diff adds, removes and reorders no layer, so the contents comparison stands. D03 could not be read.

Research link: the headlines are Duquesne–Le Gall (2002, 2005, 2006) on the stable tree and its dimension, and Duquesne (2003) by the route of Kortchemski (2013) on conditioned trees; the README's consumers name Addario-Berry–Donderwinkel–Kortchemski (arXiv:2311.06163). Rests on the README and on DLG, DLG05, DLG06, K as read.

## Not verifiable

- D03 (Duquesne, Ann. Probab. 2003): the changed locators "(H), p. 1005" (Conventions, §2.4, References) and the new sentence that p. 1002 writes `X = B/√2` while fixing `ψ(λ) = λ^α`; the DOI's landing page gives no readable file and no arXiv version was found. The other D03 locators remain unread, as before.
- K, printed page numbers, and Feller, vol. II, §XVII.5, Theorem 3: as in the previous review.

Automatic checks set aside as false positives: BienaymeGaltonWatsonTrees' `PlaneForest.heights_getD_eq` was read as a name this roadmap claims to declare, because `Suggested.lean` declares another name under `PlaneForest.`; the README cites it as the supplier's, with its section. The imports of roadmap modules that are on main (ContinuumRandomTrees, FractalGeometry, SpectrallyPositiveLevyProcesses) follow what those roadmaps' own files do.

## Source issues

- none

## For the human reviewers

- Licence: four short names of `Suggested.lean` (`forestHeight`, `forestHit`, `forestContour`, `recordCount`) also occur in the author's library random-trees-lean (tag `v1.0.1`, Apache-2.0), per the README's prior-work section; that repository was not read.
- Not tested: D03, cited for the bridge (§4.1), the walk in §4.2 and now for a remark on its normalisation at `α = 2` (Conventions), could not be read; wording and locators were not compared with it.
