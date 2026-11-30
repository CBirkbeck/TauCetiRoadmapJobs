# Review of NilsequenceEquidistribution (pull request #3272 at 157ad9b)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `157ad9b`, which accepted it, and this round read the pull request's title and description against the head. The correction and the format note of the previous review are both repaired in the description. There is one small correction (one sentence of the description's points for review states the side-length condition of 3.2 and 4.3 the wrong way round) and one format note, neither blocking. Two points are left for the human reviewers, as before.

## C01 — The description attributes the smallness alternative of 3.2 and 4.3 to Green–Tao's one-parameter statements, where the README and the sources have it only for several parameters

Under "Points for review" the description says "The multiparameter forms of 3.2 and 4.3 keep a smallness alternative that Green–Tao state only for one parameter." A reader who checks the departures from the sources is sent to the wrong place. At this head 3.2 has the alternative `min_i N_i ≤ (M/δ)^{C d^E}` and says "For `ℓ = 1` the first alternative is absorbed into the second" (README lines 542–545); 4.3 has no alternative but a hypothesis, "Assume `min_i N_i ≥ C M₀^E` when `ℓ ≥ 2`", and says "GT's printed Theorem 10.2 has no such hypothesis … For `ℓ = 1` none is needed" (README lines 630, 648–650). The sources agree with the README: Green–Tao's one-parameter theorem and their printed Theorems 8.6 and 10.2 carry no such condition (GT lines 2283–2289, 2465–2477), and the erratum adds it for several parameters only (GT-E lines 71–73, 77–80).

Text that would be right: "The multiparameter forms of 3.2, 4.2 and 4.3 exclude small sides (an alternative `min_i N_i ≤ (M/δ)^{C d^E}` in 3.2, a lower bound on the `N_i` in 4.2 and 4.3 when `ℓ ≥ 2`), following the erratum arXiv:1311.6170; Green–Tao's printed Theorems 8.6 and 10.2 have neither, and for one parameter none is needed."

## N01 — The description's line for Layer 0 omits 0.5

The list for Layer 0 names the targets of 0.1–0.4 but not the counting form of van der Corput on boxes (0.5), which the README's scope section lists as owned here; adding "the counting form of van der Corput" would complete it.

## Previous findings

The previous report had no finding; its small correction and format note concerned the description.

- C01 — repaired: the description now reads "Green–Tao Lemma 4.5, Leng A.11 and Leng Lemma 4.2 appear to need a lower bound on the `N_i`, which the README adds, each with a counterexample", as README 0.2 has it (lines 170–188).
- N01 — repaired: the generated dependency block now lists five suppliers, including AlmostPeriodicityAndBohrSets, matching the prose line above it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.2 recurrence lemma (cited by the description's first point) | `ℓ = 1`, `N = 1`, `ε = 0`, `p(n) = α₁ n`, `α₁` irrational, box `{0}` | hypothesis: `‖p(0)‖ = 0 ≤ ε` at `1 ≥ δ·1` points; conclusion needs `‖qα₁‖ = 0`; irrational, so no `q` | counterexample true; excluded by `N ≥ Cδ^{−E}` (also in the Lean statement, line 203) | none |
| 0.2 many shifts (cited by the same point) | `N⃗ = (1, N)`, `Q = √2 n₁n₂`, `P = σ = 0` | `h₁ = 0`; norm `‖√2 h₂‖ ≤ 1/2 ≤ ρ^{−1}`; `‖q√2‖ ≥ 1/(3q)` against `Cρ^{−E}/N` | counterexample true, as the description says | none |
| 3.2 smallness alternative (C01) | `ℓ = 1`, `N ≤ B = (M/δ)^{C d^E}`; `ℓ ≥ 2` against GT and GT-E | `ℓ = 1`: character of size `1`, norm `≤ N^s/2 ≤ B^s/2`, absorbed with `C ↦ sC`; printed 8.6: none; erratum: `N_i ≪ δ^{−O(1)}` added | README consistent with sources; description sentence reversed | description only (C01) |
| 4.3 side-length hypothesis (C01) | `ℓ = 1` and `ℓ ≥ 2` against GT 10.2 and GT-E | printed 10.2: `N_i ≥ 1` only; erratum: `N_i ≥ Cδ^{−C}`, `C` depending on `A, m, d`; README: `min_i N_i ≥ C M₀^E` for `ℓ ≥ 2` | README consistent; a hypothesis, not an alternative | description only (C01) |

The rows for the untouched statements stand as in the previous review, of `157ad9b`.

- Source locators checked against the text: 5 (GT lines 2283–2289, 2465–2477, 477–485; GT-E lines 10–27, 70–80), for the description's points for review.
- Library declarations: none new; the pins named in the description (Mathlib `1b1ccf4b`, Tau Ceti `2fd255d`) are the pins of the manifest at this head.
- Cross-roadmap citations of the description resolved: the open pull requests it names carry the roadmaps it names (AlmostPeriodicityAndBohrSets 3.1 Ruzsa covering for measures; ProbabilisticAndMetricNumberTheory §2.5a at its open revision; PolynomialOrbitsAndCubeGroups 5.1, 5.2; NilmanifoldsAndNilsequences; NilpotentLieHeightsAndFiltrations; GowersInverseTheorem); SuccessiveMinima is on main with the lower half of Minkowski's second theorem.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: 10 warnings, all `declaration uses sorry`, all on theorems; no file changed, so no signature was compared again.
- No change in the folder and none outside it; no layer added, removed or reordered. Title and layer list of the description match the README's headings (41 added, the roadmap is new, as the description says).
- Overlap check: read NilmanifoldsAndNilsequences, PolynomialOrbitsAndCubeGroups, GowersInverseTheorem, NilpotentLieHeightsAndFiltrations, GowersUniformityNorms, AlmostPeriodicityAndBohrSets and SuccessiveMinima as in the previous review; nothing shared. The one id only an open revision defines (ProbabilisticAndMetricNumberTheory §2.5a) is named with its pull request in the description.

Source independence: changed passages only; the folder did not change, so no passage was compared anew (the description's three points for review were compared with 2 sources, GT and GT-E, none shared); largest share Leng, about 30 of 77 locators, as in the previous review; no layer was added, removed or reordered, so the contents were not compared again (previous result: independent).

Research link: Layers 3–4 state Leng's efficient equidistribution theorem (2023), the Green–Tao quantitative Leibman and factorisation theorems (2012, erratum 2013) and the Leng–Sah–Sawhney central-frequency factorisation (2024), the equidistribution input to their quasipolynomial inverse theorem for the Gowers norms; rests on the README summary and the sources read.

## Not verifiable

- Tao–Vu, *Additive combinatorics* (Lemmas 3.14 and 3.33 as cited by Leng): no legal open copy; not touched by this round.
- The repository named under Provenance (openai/math at `adc7f124`): not opened.
- Green–Tao's companion paper, cited by LSS for the rational-conjugates lemma in Step 5 of the proof of Theorem 5.4: not read.

Automatic checks set aside as false positives: four names reported as declared nowhere (the fundamental-domain theorem, the two metric comparison theorems and the coordinate criterion for polynomial maps) are names of NilmanifoldsAndNilsequences' `Suggested.lean`, listed as such in the supplier contracts, and exist at that roadmap's head.

## Source issues

- **Error** in Leng at Lemma 4.2, printed page 23: the source says the conclusions hold for all side lengths; it should assume `min_i N_i ≥ ρ^{−O(1)}` (with sides `(1, N)` and `Q = √2 n₁n₂` the hypothesis is trivial and the conclusion fails); affects a stated result.
- **Misprint** in Leng at Lemma 4.2, printed page 23: the source says `q` multiplies only the term `σ(h) · n` in the first conclusion; it should multiply the whole phase, as in the proof on page 24; affects a stated result.
- **Error** in GT at Theorems 8.6 and 10.2, pages 47 and 50 of the arXiv version: the source states both multiparameter theorems for all side lengths; they should exclude small `N_i` (an alternative `N_i ≪ δ^{−O(1)}`, a lower bound in 10.2); affects a stated result; corrected in print at GT-E, §1.

## For the human reviewers

- Licence: the README's Provenance section says the roadmap was extracted from a Lean development partly derived from openai/math (Apache-2.0, commit `adc7f124`); that repository was not opened, so whether any declaration of `TauCetiRoadmap/NilsequenceEquidistribution/Suggested.lean` is adapted from it was not checked.
- Supply: ProbabilisticAndMetricNumberTheory §2.5a, cited at README lines 195, 232, 245 and 741, exists only in the open revision #3267 of a roadmap on main; the description names that pull request as a dependency.
