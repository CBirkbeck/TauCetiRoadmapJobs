# Review of RestrictedBoltzmannMachines (pull request #2980 at 1ae89d1)

**Verdict:** accepted

**Summary.** Accepted: the 59 added lines (a paragraph and a section on the prior Lean formalizations by Cipollina, Karatarakis and Wiedijk and by M. Cipollina) change no statement, and every claim they make about the two repositories that could be checked at the cited commits holds, including the comparison of Doeblin's bound with 4.1. There are two small corrections (the DOI of the paper does not resolve; the pull request's description does not mention the new section) and three format notes, none blocking. For the humans who approve: the licence of the HNBM repository (an MIT file, Apache-2.0 headers) and the points of the previous review.

## C01 — The DOI given for the LPAR paper does not resolve

In the first bullet of *Prior formalization* (README line 536) the paper is cited as "LPAR-26, EPiC Series in Computing 112 (2026), 250–270, doi:10.29007/25fj". A reader who follows the DOI finds nothing: `doi.org/10.29007/25fj` answers 404 and Crossref has no record of it (the prefix is EasyChair's), on 2026-11-30. The arXiv record of 2512.07766 (v2, 15 September 2026) says only "to appear in the proceedings of LPAR-26 (EPiC Series in Computing)", so I could confirm neither the volume nor the pages.

If the DOI is registered but not yet active, it can stay; otherwise cite what resolves, "arXiv:2512.07766v2, to appear in the proceedings of LPAR-26 (EPiC Series in Computing)", and add volume, pages and DOI when they do.

## C02 — The pull request's description does not mention the prior formalization the README now credits

The description's **Prior work** paragraph ends "No outside formalization was used." and names no formalization, while the README at this head has a section on HNBM and or4nge19/MCMC, says which of 1.1, 2.1, 4.1 and 4.2 have variants there, and tells an implementer that both may be reused. A reader of the description alone does not learn of it. One sentence would do, for example: "The README's *Prior formalization* records the Lean 4 developments of Cipollina, Karatarakis and Wiedijk (mkaratarakis/HNBM) and of M. Cipollina (or4nge19/MCMC), which prove variants of 1.1, 2.1, 4.1 and 4.2 in the setting of general Boltzmann machines with single-site samplers; the drafting did not use them."

## N01 — Library names are given without their namespaces

Unchanged from the previous reviews: for example `Kernel.IsReversible` is `ProbabilityTheory.Kernel.IsReversible`, `Measure.compProd` is `MeasureTheory.Measure.compProd`, `klDiv` is `InformationTheory.klDiv`. The supplier contracts give the files, so each is findable.

## N02 — Two leftovers of the earlier rewording

Unchanged: the reflow in the Summary (README lines 19–22) and in the route of 1.2 (lines 107–108) left short broken lines; the docstrings of `cdGradient` and `abs_sub_cdGradient_le` in `Suggested.lean` (lines 196–204) say "the `k`-step contrastive divergence approximation" without "expected".

## N03 — The opening of *Prior formalization* narrates the history of the text

README lines 530–531: "were formalized in Lean 4 before this roadmap, which should have said so from the start. Its drafting did not use that development". A README is read without its history; a timeless wording would be "Boltzmann machines are formalized in Lean 4 by … ; this roadmap is independent of that development, but one shape coincides: …". The acknowledgement of the coincidence of `Params ι κ` with HNBM's parameter space is worth keeping as it is.

## Questions for the author

- Carried from the previous reviews, still open: is "Theorem 2.4" (and "Lemma 2.1", "Theorem 2.3", "Appendix 5.1–5.3") the numbering of the Neural Computation article that the References cite, or only of the preprint? Montúfar–Ay refer to the `s + 1` theorem as "Theorem 2 in Le Roux & Bengio (2008)" (MontufarAy2010 lines 76–82, 113–114). I could read neither version of Le Roux–Bengio.
- README line 538 says that a9a7755 is "the commit the paper links to". The extracted text of arXiv:2512.07766v2 shows a link symbol but not its target, and the arXiv record links the repository without a commit; which place in the paper gives the commit?

## Previous findings

- The previous report (of `5e94446`) has no finding: its R-list is empty. R01 of the first review (the factor `exp(b · v)` in the route of 1.2) stays repaired; README lines 105–106 are untouched by this change.
- N01, N02 (format notes) — unchanged; written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| New 4.1 bullet: with `ν` uniform, `α = minorizationConst θ`, steps 1–2 give `α • ν ≤ Q x` | standard example (`m = 1`); `θ = 0` | `η = σ(−log 3) = 1/4`, `α·ν({z}) = (1/2)(1/2) = 1/4`; `θ = 0`: `α = 1`, `Q x = ν`, equality | hypothesis holds; in general `α·2^(−m) = η ≤ Q(x, {z})` | none |
| Same bullet: "the bound of 4.1 adds the factor `tvDist μ (visibleLaw θ) / 2`" | standard example, `μ = δ_1`, `k = 1`; `θ = 0`, `n ≥ 1` | Doeblin: `(1 − 1/2)^1 = 1/2`; 4.1: `(1/2)(1/3) = 1/6`; `θ = 0`: both `0` | 4.1 is Doeblin's bound times a factor in `[0, 1]`; consistent | none |
| `tvDist_bind_visibleChain_pow_le` (cited by the changed text; untouched) against the external statement | read at or4nge19/MCMC 581afc0, `Doeblin.lean` 131–138 | external: `|(Pⁿ ∘ₘ μ)(s) − π(s)| ≤ (1 − α)ⁿ`, `π` invariant, `s` measurable, `α • ν ≤ P x`; README quotes it so | quoted correctly; weaker than 4.1, so no duplication | none |
| "`Params ι κ` … is the shape of HNBM's Θ U" | both definitions opened | here `EuclideanSpace ℝ ((κ × ι) ⊕ ι ⊕ κ)`; HNBM `EuclideanSpace ℝ (U × U ⊕ U)` (`BoltzmannLearningQuiver/Stat.lean` 26–29) | as described | none |

The rows of the earlier reviews for the untouched statements (1.1–1.3, 2.1, 3.1, 3.2, 4.1, 4.2, 5.1–5.3, the total variation convention) stand as in the previous review, of `5e94446`.

- External repositories read at the cited commits (mkaratarakis/HNBM a9a7755, 2026-06-12; or4nge19/MCMC 581afc0, 2026-11-27): 13 named declarations found where the README puts them (ZeroOneVisibleHidden `bmvisible/Network.lean:37`; hasGradientAt_negLogLik, _scaled, convexOn_negLogLik `bmvisible/Learning.lean:29, 34, 42`; randomScan_ergodicUniqueInvariant `Quiver/BM/Ergodicity.lean:756`; distribution_converges_to_stationarity `MCMC/Convergence.lean:256`; tvDist_contract, tvDist_eq_one_sub_sum_min `MCMC/TotalVariation.lean:156, 513`; cdLearningDirection_tendsto_learningDirection in both `CDConvergence.lean`; probPos `TwoState.lean:464`; singleSiteKernel_reversible, randomScanKernel_reversible `DetailedBalanceBM.lean:768, 797`; the two Doeblin theorems `Doeblin.lean:117, 133`), each statement read.
- `sorry` claims: the import closure of the three HNBM roots is 85 modules of the repository, none with `sorry` or `axiom`; the only file with `sorry` is `MCMC/Gibbs.lean`, outside the closure. `Doeblin.lean` and the 7 files of or4nge19/MCMC it imports have none. `MCMC/Finite/Gibbs.lean` defines the kernel updating one factor of `α × β`; its theorems are inside comments.
- Setting claims: symmetric weights with zero diagonal (`TwoState.lean:253`), temperature `T`, single-site and sweep samplers, hidden units of the data state set to `0` (`bmvisible/Clamp.lean:29`), no occurrence of "restricted Boltzmann" or "bipartite" in the repository; restricted machines named as an extension in the paper (arXiv:2512.07766v2 lines 811–814). Licences: MIT file and Apache-2.0 headers in HNBM; Apache-2.0 in or4nge19/MCMC.
- Source locators: none added or changed in the layers; the seeded sample falls in no changed passage.
- Cross-roadmap citations: none added or changed. Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean` (unchanged since `ba40f7b`): 10 `sorry` warnings, nothing else. No file outside the roadmap folder is changed; no layer or statement is added, removed or reordered.
- Pull request text against this head: the title and the other sentences of the description remain true; the one omission is C02.

Overlap check: read EvidenceLowerBound, SimulatedAnnealing, HopfieldModelThermodynamics, HopfieldNetworks, MarkovRandomFieldsAndAutoModels, MarkovChainMixing, MathematicalStatisticsFoundations, GibbsMeasuresAndTheIsingModel (the lines that name Boltzmann machines or the two repositories); the change adds no owned object. Shared objects as before: the Gibbs measure on a finite set and Dobrushin's coefficient (owner SimulatedAnnealing 3.1, 1.1–1.2, cited), `bit` (owner QuantumOptimization 1.1, cited), the gradient of the log partition function (owner MathematicalStatisticsFoundations 3.3, cited); EvidenceLowerBound and ScoreMatchingAndContrastiveEstimation cite this roadmap for the machine; no object has two owners.

Source independence: changed passages only: 6 passages of the new section compared with 3 texts (arXiv:2512.07766v2; the HNBM and or4nge19/MCMC sources and docstrings), none shared beyond declaration and file names and one formula; largest share FischerIgel2014, 12 of 23 locators; the diff adds, removes or reorders no layer, so the contents comparison stands as in the previous review: independent. Le Roux–Bengio (8 locators) could not be read and was not compared.

Research link: Layer 5 states the universal approximation theorems of Le Roux–Bengio (2008) and Montúfar–Ay (2010); Layer 4 gives a bound of the form of Fischer–Igel's (2011) bias bound for contrastive divergence, quoted in Fischer–Igel (2014, Theorem 2), with its own constant. Rests on the README and on FischerIgel2014, MontufarAy2010.

## Not verifiable

- The volume, pages and DOI of the LPAR-26 paper (C01): the DOI does not resolve and Crossref has no record; only the arXiv version was read.
- "the commit the paper links to" (README line 538): the link targets are not in the extracted text of the arXiv PDF.
- Le Roux–Bengio (2008), §1.1.1, eq. (1), Lemma 2.1, Theorems 2.3 and 2.4, Appendix 5.1–5.3: not readable from a legal place in the earlier reviews; the change does not touch these locators.
- Fischer–Igel (2014) was read in the preprint on an author's page, which the README says is the version it cites; the journal pagination was not compared.

## Source issues

- **Misprint** in FischerIgel2014 at eq. (17), p. 9: the source says the left side is the unnormalised `|μP^k − π|` while the right carries the factor ½; it should be the same normalisation on both sides (false at `k = 0` as printed); affects nothing.
- **Misprint** in FischerIgel2014 at eqs. (28)–(29), p. 13: the source says the averaged products are of `v_i h_j`; it should be `h_i v_j`, as hidden units carry the index `i` and visible units `j` in (18) and (27); affects nothing.
- **Misprint** in FischerIgel2014 at Theorems 1 and 2, pp. 14–15: the source says these are Theorems 1 and 2, numbers already used on pp. 5 and 8; it should be distinct numbers; affects nothing.
- **Misprint** in MontufarAy2010 at §2.1, first sentence, p. 4: the source says Theorem 1 sharpens Theorem 2 of Le Roux–Bengio (2010); it should be the 2008 paper, as its introduction says; affects nothing.

## For the human reviewers

- **Licence.** mkaratarakis/HNBM at a9a7755 has an MIT licence file while its Lean files carry Apache-2.0 headers; the README (lines 492–494, 537–538) invites an implementer to reuse or adapt it. or4nge19/MCMC is Apache-2.0.
- **Licence.** `Params ι κ` of `Suggested.lean` (line 58) has the shape of HNBM's parameter space (`BoltzmannLearningQuiver/Stat.lean` 26–29); the README says so and that the drafting did not use HNBM. Names, binders and statements otherwise differ.
- **Scope.** The explicit rate `1 − Π_j 2σ(−A_j)` of 4.1 and the bias bound of 4.2 are proved in the README and stated in no cited source; Fischer–Igel's Theorem 2 has another constant (README 4.1, 4.2; FischerIgel2014 line 836).
- **Scope.** The subject is the theory of a machine-learning model; the three sources are a tutorial (Pattern Recognition 2014), a Neural Computation article (2008) and an arXiv preprint (1005.1593v2).
- **Not tested.** Le Roux–Bengio (2008), 8 of 23 locators, could not be read from a legal place: its wording and numbering were not compared with 5.1.
