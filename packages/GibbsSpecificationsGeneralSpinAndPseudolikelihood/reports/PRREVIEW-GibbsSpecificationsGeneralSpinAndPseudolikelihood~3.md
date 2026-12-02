# Review of GibbsSpecificationsGeneralSpinAndPseudolikelihood (pull request #3388 at 0853e5d)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 68 lines changed since `3991ef3`. The existence half of 4.1 is now taken from ClassicalErgodicTheory 0.3, item 3, which is on main and says what is claimed of it; the two Tau Ceti declarations newly named exist at the pin with the stated content; and the constant `δ` of the conditional central limit theorem of 5.2 is now a real number in both the README and the Lean statement. There are no findings, one small correction (a phrase in the uniqueness route of 4.1) and no format notes. As before, none of the cited texts could be read from a legal place, so the locators, the two public formalisations and the two defects the README asserts in Gaetan–Guyon are left to the human reviewers.

## C01 — The cylinders of consecutive sites are not a π-system as the route of 4.1 says

The proof route of 4.1 (README lines 445–446) ends "Uniqueness is the π-system of cylinder events of consecutive sites, which generates the product σ-algebra". The family of all cylinders on windows of consecutive sites is not closed under intersection: for `|E| ≥ 2`, `{ω_0 = a} ∩ {ω_2 = b}` is the union over `c` of the cylinders `{ω_0 = a, ω_1 = c, ω_2 = b}` and is not itself one. An implementer who applies `MeasureTheory.Measure.ext_of_generateFrom_of_iUnion` to that family is stuck on the π-system hypothesis.

The argument is sound for the cylinders on the nested windows `[−n, n]` together with the empty set (two of them are disjoint or one contains the other), which generate the product σ-algebra and whose probabilities (3.3) fixes. It would be enough to say "the π-system of cylinder events on the windows `[−n, n]`".

## Previous findings

- none: the previous review, of `3991ef3`, had no findings, small corrections or format notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `tendstoInDistribution_codingSum` (changed hypothesis), 5.2 | elaborated type at the head; `p = 1`, zero potential, `ρ` fair on `{±1}`, `Y_i = ω_i` | `∃ δ > (0 : ℝ)`, bound `(δ * ↑#{…}) • 1` in ℝ; instance: `V_n = N_n`, `δ = 1` admissible, `S_n/√N_n → N(0,1)`; README says "some real `δ > 0`" | holds | none |
| 4.1 existence via ClassicalErgodicTheory 0.3, item 3 | `κ x = ∑_y P(x,y) δ_y`, `E` finite, `α P = α`; start site `i` arbitrary | supplier item: Markov kernel on countable `S`, invariant probability, two-sided extension by the countable projective limit; stationarity gives (3.3) at every `i`, as `IsStationaryMarkovChain` asks | holds | none |
| `markovChainLaw_map_prefix_apply_singleton` as "the products (3.3)" | `#check` at the pin | prefix law of `{w}` is `ν {w 0} * ∏ i, κ (w i.castSucc) {w i.succ}`; with `ν = α`, `κ` from `P`: `α(x_0) ∏ P(x_k, x_{k+1})` | holds | none |
| 4.1 uniqueness route (C01) | `E = {a, b}`, cylinders `{ω_0 = a}`, `{ω_2 = b}` | intersection = union of 2 cylinders on `[0,2]`, not a cylinder; nested windows `[−n,n]`: intersection is `∅` or the smaller set | phrase loose, result holds | C01 |
| `existsUnique_isStationaryMarkovChain` (cited by the change) | elaborated type at the head | unchanged: positive stochastic `P`, `∃! μ` probability with `IsStationaryMarkovChain P μ`; `[Nonempty E]`, `[DiscreteMeasurableSpace E]` present | holds | none |

The rows for the untouched statements stand as in the previous review, of `3991ef3`.

- Source locators checked against the text: 0; the change adds no locator into a source, and no cited text is readable from a legal place (as in the previous review).
- Library declarations opened at the pin (Tau Ceti `2fd255d`, Mathlib `1b1ccf4`): `TauCeti.Probability.markovChainLaw`, `TauCeti.Probability.markovChainLaw_map_prefix_apply_singleton` (`TauCeti/Probability/Process/MarkovChain.lean`), `TauCeti.Measure.exists_isProjectiveLimit_of_countable`; all three elaborate under `#check`. The pinned Tau Ceti has no two-sided Markov shift, so the supplier citation duplicates nothing in the library.
- Cross-roadmap citations resolved for the changed passages: ClassicalErgodicTheory 0.3, item 3 (on main, README lines 254–259); MarkovRandomFieldsAndAutoModels 1.2, 2.1, Layer 3, 5.1 (now on main, so the new relative link resolves); MarkovChainsAndRenewal 3.2 (on main).
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 32 `sorry` warnings and no other message; no `set_option`; the five `TauCeti.*` imports exist at the pin. The removed `#check` of `MeasureTheory.IsProjectiveMeasureFamily` is no longer named in the README.
- Pull request text against this head: the description names the new supplier ClassicalErgodicTheory 0.3 item 3, the fifth imported module and `markovChainLaw`; "Suppliers, on main" holds for all eight roadmaps named; 37 headlines, 32 `sorry`; no change outside the folder.
- The automatic checks reported one item, set aside below.

Overlap check: read GibbsMeasuresAndTheIsingModel, MarkovRandomFieldsAndAutoModels, DimerModelsAndLozengeTilings, FiniteGibbsPointProcesses, ConstructiveFieldTheoryPhi4, ClassicalErgodicTheory; nothing shared. The change moves the existence of the two-sided stationary chain to ClassicalErgodicTheory 0.3 (owner); uniqueness and the correspondence of 4.2–4.3 stay here.

Source independence: changed passages only — 4 changed prose passages (the overview's bullet on ClassicalErgodicTheory, the guide to the build, the route of 4.1, the bullet of 5.2) read; 0 compared with 0 sources, since Georgii, Gaetan–Guyon, Besag and van Lieshout remain unreadable; largest share Georgii, 37 of 49 locators; the change adds, removes or reorders no layer, so the arrangement was not compared again (previous result: independent on the evidence of the README's own locators, table of contents not read).

Research link: Layers 1–3 are the existence and Dobrushin uniqueness theory of Georgii (2011), Layer 5 the coding and pseudolikelihood asymptotics of Besag (1974) and Gaetan–Guyon (2010, Theorems 5.4, 5.6), a prerequisite of the Comets–Janzura normality the README lists as beyond; rests on the README.

## Not verifiable

- Every locator into Georgii, *Gibbs Measures and Phase Transitions* (2nd ed., 2011): no legal copy was found; includes the claims about Example (2.27), the remark after (8.8) and Comment (3.8)(2).
- Every locator into Gaetan–Guyon (2010): paywalled; includes the README's statements about the proof of Lemma 5.1 and the normalisation of `I_n^C` on p. 199.
- Besag (1974), §6.1, pp. 211–212, and van Lieshout (2019), p. 64: not readable.
- The contents of the two public formalisations named under *Prior formalization* were not opened.

Automatic checks set aside as false positives: the section comment before the closing `#check` lines was reported as having no declaration under it; the `#check` pins of library declarations are what stands under it, and they are allowed.

## Source issues

- none

## For the human reviewers

- **Not tested.** Georgii (2011) carries 37 of the README's 49 locators and could not be read: neither the wording nor the table of contents was compared with it. Gaetan–Guyon, Besag and van Lieshout were unreadable too.
- **Licence.** The README's *Prior formalization* says that `IsQuasilocalFun`, `IsNearestNeighbour` and `IsPositiveHomogeneousMarkov` are also names in or4nge19/GibbsMeasure (Apache-2.0 per the README), and that lean-MSSS (the author's) proves variants; neither repository was opened to compare statements.
- **Source claims.** The README asserts two defects in Gaetan–Guyon (proof of Lemma 5.1, p. 194; the normalisation of `I_n^C`, p. 199) and adapts both statements; someone with the book should confirm them before they enter the errata register.
