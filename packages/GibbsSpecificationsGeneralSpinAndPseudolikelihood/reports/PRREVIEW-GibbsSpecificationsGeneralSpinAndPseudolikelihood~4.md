# Review of GibbsSpecificationsGeneralSpinAndPseudolikelihood (pull request #3388 at f08134e)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 5 lines changed since `0853e5d`, all in the uniqueness sentence of the proof route of 4.1. The route now names the cylinder events on the nested windows `[−n, n]` together with `∅`, which do form a π-system, generate the product σ-algebra and have their probabilities fixed by (3.3); the previous small correction is repaired and the repair introduces nothing new. There are no findings, no small corrections and no format notes. As before, none of the cited texts could be read from a legal place, so the locators, the two public formalisations and the two defects the README asserts in Gaetan–Guyon are left to the human reviewers.

## Previous findings

- C01 (small correction; the previous report had no findings) — repaired: "the cylinder events on the windows `[−n, n]`, `n ∈ ℕ`, together with `∅`, form a π-system (two of them are disjoint or one contains the other), they generate the product σ-algebra, and (3.3) fixes their probabilities."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1 uniqueness route (changed) — π-system | `E = {a, b}`; `{ω_0 = a}` with the `[−1,1]`-words `(b,a,a)` and `(b,b,a)`; two distinct words on one window | `(b,a,a)`: intersection is the smaller cylinder; `(b,b,a)`: `∅`; same window, distinct words: `∅`, so `∅` is needed when `|E| ≥ 2` | holds | none |
| 4.1 uniqueness route — generation and probabilities | `E = {a,b}`, `P ≡ ½`, `α = (½, ½)`; event `{ω_2 = b}` | union of 16 cylinders on `[−2,2]`, each `½ · (½)⁴ = 1/32`, total `½ = α(b)`; the 8 words on `[−1,1]` sum to `8 · ⅛ = 1` | holds | none |
| `IsStationaryMarkovChain` (cited by the change) | definition at the head with `i = −n`, length `2n + 1` | gives `μ` of the `[−n,n]`-cylinder `= α(x_{−n}) ∏ P(x_k, x_{k+1})`: the windows of the route are instances of the definition's cylinders | holds | none |
| `existsUnique_isStationaryMarkovChain` (cited by the change) | elaborated at the head | positive stochastic `P`, `∃! μ`, probability and stationary chain; `[Nonempty E]`, `[DiscreteMeasurableSpace E]` in the signature; two probability measures, so `MeasureTheory.ext_of_generate_finite` applies | holds | none |

The rows for the untouched statements stand as in the previous review, of `0853e5d`.

- Source locators checked against the text: 0; the change adds no locator, and no cited text is readable from a legal place (as in the previous reviews). The seeded sample falls in the changed passage only at 4.1, whose locators (Georgii, (3.3), p. 45; Appendix 3.A) are untouched and unreadable.
- Library declarations opened at the pin: `MeasureTheory.ext_of_generate_finite` (Mathlib, pinned by a `#check` in `Suggested.lean`, which elaborates).
- Cross-roadmap citations in the changed passage: none added or altered; ClassicalErgodicTheory 0.3 (item 3) and MarkovChainsAndRenewal 3.2, cited beside it, are found on main.
- Dependency check: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` (unchanged since `0853e5d`) elaborates with 32 `sorry` warnings, no error and no other warning; no `set_option`; the single `import Mathlib` and five `TauCeti.*` imports.
- Pull request text against this head: the description says of 4.1 only that existence is taken from ClassicalErgodicTheory 0.3 item 3 and that uniqueness is owned here; the change contradicts no sentence and leaves nothing unstated. No change outside the folder.
- The automatic checks reported one item, set aside below.

Overlap check: read GibbsMeasuresAndTheIsingModel, MarkovRandomFieldsAndAutoModels, DimerModelsAndLozengeTilings, FiniteGibbsPointProcesses, ConstructiveFieldTheoryPhi4, ClassicalErgodicTheory (scopes as read for the previous review; the change touches no ownership); nothing shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only — 1 changed prose passage (the uniqueness sentence of the route of 4.1) read; 0 compared with 0 sources, since Georgii, Gaetan–Guyon, Besag and van Lieshout remain unreadable; largest share Georgii, 37 of 49 locators; the change adds, removes or reorders no layer, so the arrangement was not compared again (previous result: independent on the evidence of the README's own locators, table of contents not read).

Research link: Layers 1–3 are the existence and Dobrushin uniqueness theory of Georgii (2011), Layer 5 the coding and pseudolikelihood asymptotics of Besag (1974) and Gaetan–Guyon (2010, Theorems 5.4, 5.6), a prerequisite of the Comets–Janzura normality the README lists as beyond; rests on the README.

## Not verifiable

- Every locator into Georgii, *Gibbs Measures and Phase Transitions* (2nd ed., 2011): no legal copy was found; includes the claims about Example (2.27), the remark after (8.8) and Comment (3.8)(2).
- Every locator into Gaetan–Guyon (2010): paywalled; includes the README's statements about the proof of Lemma 5.1 and the normalisation of `I_n^C` on p. 199.
- Besag (1974), §6.1, pp. 211–212, and van Lieshout (2019), p. 64: not readable.
- The contents of the two public formalisations named under *Prior formalization* were not opened.

Automatic checks set aside as false positives: the section comment before the closing `#check` lines of `Suggested.lean` was reported as having no declaration under it; the `#check` pins of library declarations are what stands under it, and they are allowed.

## Source issues

- none

## For the human reviewers

- **Not tested.** Georgii (2011) carries 37 of the README's 49 locators and could not be read: neither the wording nor the table of contents was compared with it. Gaetan–Guyon, Besag and van Lieshout were unreadable too.
- **Licence.** The README's *Prior formalization* says that `IsQuasilocalFun`, `IsNearestNeighbour` and `IsPositiveHomogeneousMarkov` are also names in or4nge19/GibbsMeasure (Apache-2.0 per the README), and that lean-MSSS (the author's) proves variants; neither repository was opened to compare statements.
- **Source claims.** The README asserts two defects in Gaetan–Guyon (proof of Lemma 5.1, p. 194; the normalisation of `I_n^C`, p. 199) and adapts both statements; someone with the book should confirm them before they enter the errata register.
