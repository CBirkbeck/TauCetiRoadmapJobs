# Review of GaussianMarkovRandomFieldsAndTheSPDELink (pull request #3387 at 5e3d52f)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 21 lines changed since d86e19a, all in the route of 4.2 and in the supplier contract for GraphSpectra: the one small correction of the previous review is repaired, the rewritten route was recomputed and holds, and the pull request's description agrees with this head. There are no small corrections and no format notes. Left for a human, as before: none of the cited sources could be read legally, so no source locator, wording or arrangement was checked against a text.

## Previous findings

- none: the previous report (of d86e19a) had no finding.
- C01 (small correction) — repaired: the route of 4.2 now reads "The path theorem of GraphSpectra 2.2 gives its eigenvalues with multiplicity … The eigenvector identity is proved here directly (the vectors are those of the proof sketch of that section)". The repair introduces no new problem (first two rows of the table).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.2 route, as rewritten: GraphSpectra 2.2 gives the eigenvalues with multiplicity, hence the rank and the generalized determinant of `κ DᵀD` | `n = 0, …, 7` (`m = n + 1`); `κ = 2`, `n = 4` | `DᵀD − L(P_m) = 0` entrywise, all eight; zeros among `2 − 2cos(πk/m)`: exactly 1 (`k = 0`), so rank `n`; `∏_{k=1}^{n}(2 − 2cos(πk/m)) = 1, 2, …, 8`; `(∏ 2 sin(πk/(2m)))² = 1, 2, …, 8`; `κ = 2`: `2⁴ · 5 = 80` | true | none |
| 4.2 eigenvector identity, now attributed to the direct computation | `n = 0, …, 7`, every `k = 0, …, n` | residual of `Q v_k = λ_k v_k` at most `2.3 · 10⁻¹⁵`; cosine vectors pairwise orthogonal to `1.9 · 10⁻¹⁵`, so the listed eigenvalues carry full multiplicity | true | none |
| Supplier contract for GraphSpectra 2.2 ("as a multiset") | statement on main against the contract's wording | main: `(pathGraph n).lapSpectrum = (Multiset.range n).map (2 − 2cos(πj/n))`, a multiset of reals, on Mathlib's `pathGraph`; vectors only under "Suggested proof": as the contract says | agrees | none |
| Degenerate case of the route | `n = 0` | `m = 1`: spectrum `{0}`, rank `0`, empty product `1 = κ⁰ · 1`, agreeing with the Check `pseudoDet 0 = 1` of 4.1 | true | none |

The rows for the untouched statements stand as in the previous review, of `d86e19a`.

- Source locators checked against the text: 0 (no cited source readable; the changed passages add no source locator).
- Library declarations opened at the pin: 2 (`SimpleGraph.lapMatrix`, Mathlib `Combinatorics/SimpleGraph/LapMatrix.lean` line 80; `SimpleGraph.pathGraph`, `Combinatorics/SimpleGraph/Hasse.lean` line 137, on `Fin n`).
- Cross-roadmap citations resolved: 1 section, GraphSpectra 2.2, on main (`lapSpectrum_pathGraph`, with `lapSpectrum` the multiset of the eigenvalues of the Hermitian `lapMatrix ℝ`); the five mentions of it in this README (the guide to the build, the route of 4.2, the `*Needs:*` line of Layer 4, Scope and ownership twice, the supplier contract) agree with one another.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, `sorry` the only warning (35). The change touches no Lean statement, so the one-tactic probe had nothing new to try; `rw1Precision_spectrum` is unchanged and its conjuncts (positive semidefinite, constants in the kernel, rank `n`, the eigenvector identity, the generalized determinant) are those the route now accounts for one by one.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the folder is changed.
- Pull request text: the title and description agree with this head; the GraphSpectra entry already says "as a multiset … the eigenvector identity there is proved directly"; 35 `sorry`; pins Mathlib 1b1ccf4 and Tau Ceti 2fd255d.
- Seeded sample within the changed passages: 4.2 only (route recomputed; its source locator is unchanged and not readable).

Overlap check: read MarkovRandomFieldsAndAutoModels (main), SecondOrderRandomFields (main) and SpatialLinearPredictionAndLikelihood (open) as in the previous reviews, and GraphSpectra (main) for the changed passage; the path spectrum is owned by GraphSpectra 2.2 and cited here, the eigenvector identity and the generalized determinant of the first-order random walk are owned here alone; nothing has two owners.

Source independence: changed passages only; 0 passages compared with 0 sources, because no cited text could be read legally and the change adds no sourced statement; largest share RH (Rue–Held 2005), about 20 of 63 locators; contents not compared with RH (table of contents not read); the change adds, removes or reorders no layer.

Research link: Layers 6–7 state the spectral and finite-element results of Lindgren, Rue and Lindström (2011), the SPDE approach to Matérn fields; Layers 1–4 the Gaussian Markov random field theory of Rue and Held (2005). Rests on the README's Summary and References; no source text was read.

## Not verifiable

- RH (Rue–Held 2005), HB (Rue–Held, Handbook chapter 12), LRL (Lindgren–Rue–Lindström 2011), GG (Gaetan–Guyon 2010), Cressie (1993), Chilès–Delfiner (2012), Spodarev (LNM 2068): no open copy, as in the previous reviews; none was looked for again, since the changed passages add no locator.
- RH, p. 96 and (3.23): the locator beside the changed route of 4.2, not readable; the route was checked by computation instead.

## Source issues

- none

## For the human reviewers

- **Not tested.** RH (Rue–Held 2005) has the largest share of locators (about 20 of 63); neither its text nor its table of contents could be read, and no other cited source could either. No locator, wording or arrangement was checked against a source.
- **Licence.** `README.md`, section "Prior formalization", says several statements are proved in the author's own repository lean-MSSS (Apache-2.0, commit 6826ba2, `MSSS/Lattice/GaussianMarkov.lean`, `MSSS/Lattice/SPDE.lean`), with the same declaration names; the repository was not opened.
- **Source errata claimed by the roadmap.** The README (5.2) says Gaetan–Guyon, Example 1.9(2), p. 33, and Cressie, p. 409, print wrong coefficients; someone holding the books could confirm before these enter the errata register.
