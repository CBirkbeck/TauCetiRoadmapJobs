# Review of EigenvalueApproximationAndAdaptiveFiniteElements (pull request #3253 at ce61a7b)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 27 lines changed since 26883ce; the previous report had no finding, and its one small correction and two format notes are all repaired without a new problem. The rewritten comparison of the quasi-norm of 6.2 with Pietsch's was checked against ApproximationSpaces AS-A03 to AS-A05 on main and the two changed Checks were recomputed. There are no small corrections and no format notes; one question for the author concerns a new sentence about a proof in an article that could not be read. Boffi, Cascón–Kreuzer–Nochetto–Siebert, Verfürth, Brenner–Scott and Bartels remain unread, which is left to the human reviewers.

## Questions for the author

- The new sentence of 6.2 (README lines 536–539) says that the proof of Lemma 6.8, p. 24, of Cascón–Kreuzer–Nochetto–Siebert "leaves this step out" and describes its (6.6). The mathematics of the sentence is right: with the supremum over `N > 0` and weights `N^s`, the smallest admissible `N` is `max(1, ⌈(|u|_s/ε)^{1/s}⌉)`, which is not `≲ (|u|_s/ε)^{1/s}` when `ε ≫ |u|_s` (in the README's example, `ε = 0.2`: `(0.14434/0.2)² = 0.52 < 1`, while the one-cell error is `0.28868 > 0.2`). What (6.6) says, and that the proof does not treat this case, could not be checked: the article is refused by its publisher's page and the preprint was not found. Is the description of (6.6) taken from the preprint's text at that locator?
- Carried from the previous reviews: do the Augsburg-preprint numbers given for Cascón–Kreuzer–Nochetto–Siebert agree with the journal version cited in the references? Neither could be read.
- Carried from the previous reviews: is the description of the hypotheses of Boffi, Proposition 7.6, in 1.3 exact? Boffi could not be read.

## Previous findings

- The previous report (of 26883ce) had no finding (R); its other remarks at this head:
- C01 — repaired: "It has the weights `(N + 1)^s` of Pietsch's quasi-norm with `q = ∞` … for the family `𝒜_N` …, which begins at `V_k(M₀)` instead of `{0}` and so is not an approximation scheme in the sense of AS-A03" (README lines 529–532).
- N01 — repaired: "`approxClassNorm` of a `y ∈ V_k(M₀)` is `0` for `M₀ ∈ 𝒯` … For `𝒯 = ∅` every infimum is `⊤` and the value is `⊤`" (lines 561–562); the docstring of the definition has the same condition (`Suggested.lean` lines 1002–1003).
- N02 — repaired: "The best error with `N + 1` cells is `1/(√12 (N + 1))` (last Check)" (line 564); the last Check of 6.2 is the one that computes it.
- First question of the previous report — answered by the change ("leaves this step out" replaces "implicit"); the source remains unread, see the first question above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.2 comparison of `approxClassNorm` with AS-A05 | AS-A03 scheme (`A 0 = {0}`), AS-A04 `E_0(f) = N f`, `q = ∞`, `n = 0`; family `𝒜_N` here at `N = 0`, `M₀ ∈ 𝒯` | AS-A05 weight `(n+1)^{s−1/q} = (n+1)^s`, term at `0`: `1 · ‖∇y‖`; here: `1 ·` best error on `V_k(M₀)` | new sentences true; weights agree, index-0 set differs as stated | none |
| 6.2 Check: zero on `V_k(M₀)` | `y ∈ V_k(M₀)`, `M₀ ∈ 𝒯`; `𝒯 = ∅`; `s < 0`, `s = 0` | `M = M₀`, `v = y`: `ofReal ‖∇0‖ = 0`, `(N+1)^s` finite, product `0`; empty infimum `⊤`, `(N+1)^s ≠ 0`, product `⊤` | true in both cases, for the Lean body as written | none |
| 6.2 negative control (weights `N^s`) and its pointer | uniform mesh, `N = 0, 1, 2, 3`; `s = 1/2` | `(N+1)^{-1/2}/√12`: 0.28868, 0.20412, 0.16667, 0.14434; `N^{1/2}/(√12 (N+1))`: 0.14434, 0.13608, 0.12500 | true; `1/(√12 (N+1))` is computed in the last Check | none |
| 6.2 new sentence on (6.6) (`N > 0`, weights `N^s`) | `|u|_s = 0.14434`, `ε = 0.2`; `u` in the space of a one-step refinement but not `V_k(M₀)` | `(|u|_s/ε)^{1/s} = 0.52 < 1` while one-cell error `0.28868 > ε`; `|u|_s = 0` with initial error `> 0` | the claimed gap is real for `ε ≫ |u|_s`; attribution to (6.6) unread | question |
| 6.2 `exists_adaptive_optimal_rate` with `approxClassNorm` (body unchanged) | hypothesis `∀ n, T n ∈ 𝒯` at `n = 0` | `M₀ = T 0 ∈ 𝒯`, so the `N = 0` term is the best error on `V_k(T 0)` as the prose now requires | statement unchanged; consistent with the new condition | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of 26883ce.

- Source locators checked against the text: 1 (ErnGuermondII lines 6028–6055: (34.26) has the supremum over `N > 0` with weights `N^s`, (34.28) the misprinted exponent). The locators of the changed passage into Cascón–Kreuzer–Nochetto–Siebert (§6.1 p. 21, Lemma 6.8 p. 24, (6.6)) are in an unread text.
- Library declarations opened at the pin: none new; the diff changes one docstring and no statement or body.
- Cross-roadmap citations resolved: 3 (ApproximationSpaces AS-A03, AS-A04, AS-A05 on main, README lines 128–149).
- Automatic checks: all pass except the rule against a definition choosing its value, set aside below; no file changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings and the output of its `#check` pins, nothing else. No statement changed, so the one-tactic probe and the comparison of section binders of the earlier reviews stand.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Pull-request text: nothing in the title or description is contradicted by this head (27 named headlines, 24 `sorry`, suppliers unchanged); the reworded comparison in 6.2 needs no mention there.
- Overlap check: read GalerkinMethodsAndLagrangeFiniteElements, MixedAndNonconformingFiniteElements, ParabolicAndSpectralGalerkinMethods, VariationalMethods, EigenvalueIterations, ApproximationSpaces; Pietsch's approximation quasi-norms and spaces are ApproximationSpaces' (AS-A05, AS-A06), cited, and 6.2 keeps only its one quasi-norm, now said not to be a scheme of AS-A03; otherwise as in the previous review, nothing shared.

Source independence: changed passages only: 4 passages compared with 1 source (ErnGuermondII lines 6028–6055), none shared; largest share ErnGuermondII, 32 of 81 locators; contents not compared again (no layer added, removed or reordered). Boffi, Cascón–Kreuzer–Nochetto–Siebert, Verfürth, Brenner–Scott and Bartels could not be read.

Research link: Layers 2–3 state the Babuška–Osborn (1991) spectral approximation theory as surveyed by Boffi (2010); Layer 5 the Prager–Synge and equilibrated-flux estimates; Layer 6 the contraction and optimal rate of Cascón–Kreuzer–Nochetto–Siebert (2008). Rests on the README's references and ErnGuermondII lines 5962–6058, 13214–13270, 15763–15912.

## Not verifiable

- Cascón–Kreuzer–Nochetto–Siebert 2008 (the locators §6.1 p. 21, Lemma 6.8 p. 24 and (6.6) of the changed passage, and those of 6.1 and 6.2): the publisher's page for the DOI refuses access and no open copy was found.
- Verfürth 2013, Boffi 2010, Brenner–Scott 2008, Bartels 2015: as in the previous reviews.

Automatic checks set aside as false positives: the check that a definition must not pick its value by choice, raised for the neighbouring cell across a facet: in a conforming mesh that cell is unique, the docstring says why, and the definition is the supplier's, copied verbatim.

## Source issues

- **Misprint** in ErnGuermondII at (34.28), §34.4 (open-archive version, page 128): the source says the error is bounded by a constant times the class seminorm times the cardinality difference to the power minus one over s; it should be to the power minus s; affects a stated result.

## For the human reviewers

- **Licence.** Five proved declarations carry the names of `NASC/VariationalEigenproblems.lean` in the pull request author's own repository `bjbraams/lean-NASC` at commit 92a6dba; the README's section on prior formalization states Apache License 2.0; the repository was not opened.
- **Not tested.** Boffi 2010, the only source of most locators of Layers 1–3, could not be read; its sections 7, 9, 10 are cited in Layers 1, 2, 3 in that order, so the arrangement was not compared.
- **Sources.** Cascón–Kreuzer–Nochetto–Siebert is cited by the numbering of an Augsburg preprint that could not be read, and 6.2 now says its proof of Lemma 6.8 omits a step; Verfürth, Brenner–Scott and Bartels are paywalled. Layer 7, plain convergence and Layer 6's primary locators rest on them unread.
