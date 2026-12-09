# Review of JackIntegralTransforms (pull request #4816 at 06261e7)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The 17 added lines are one paragraph of context on Rösler's 2002 survey and its reference entry; every claim they make about the survey was read against arXiv:math/0210366v1 and is supported, and no statement, layer, supplier or Lean declaration changes. There are no findings, one small correction (the paragraph speaks of a "requested" and "remembered" article that the README never introduces) and one format note; three facts are left for the human reviewers.

## C01 — The new paragraph refers to a request and a recollection that the README does not state

A reader of the roadmap cannot tell who requested a survey, what "the remembered article" is, or what Rösler's survey is a "candidate" for: "For the requested circa-2000 open survey, Rösler's *Dunkl operators: theory and applications* … is a verified candidate, not a confirmed identification of the remembered article" (Scope, references and credits, lines 304–306) describes the history of the text, not the mathematics. The last sentence has the same difficulty: "the normalization adapter" (line 315) is defined nowhere, and the survey's silence on Jack's integral (5) only matters to someone who knows of the request.

The facts the paragraph records are all correct (see the table below) and can stand without the narrative. It would be enough to open with, for example, "Rösler's survey *Dunkl operators: theory and applications* (2002) gives further context:" and to end with "The survey does not discuss Jack's original integral (5) or its normalization."

## N01 — Missing spaces and a slightly wide page range in the added lines

"arXivmath/0210366v1", "Example3.5(3)", "Theorem2.41", "integral(5)", "§§2.3,2.6", "pp.7–9,15–16,20–22" lack their spaces (lines 305–314, 344–347); the source heads the item "Examples 3.5", and item (3) ends on printed p. 21, so "20–21" is the range. In the reference entry, "not a proof source for Theorem 2.41" would read more clearly as "its Theorem 2.41 is stated there without proof".

## Previous findings

The previous report had no findings (no R-numbered point); its two earlier points, C01 and N01, were recorded there as repaired, and the passages they concern are unchanged at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| "§2.6 defines the Fourier-type Dunkl transform on all real coordinates … distinct from the positive-orthant Dunkl–Laplace transform in §2.2" | `N = 1`, `k = 0`, `f = e^(−x²/2)`, at `ξ = z = 0` | survey Def. 2.38: `c₀ = √(2π)`, `f̂(0) = (2π)^(−1/2)∫_ℝ f = 1`; README 1.2a: `L f(0) = ∫₀^∞ f = √(π/2) ≈ 1.2533`; kernels `e^(−iξx)` on ℝ against `e^(−zx)` on `(0,∞)` | supported; the two differ |
| 2.2, which the new paragraph cites | `n = 1`, `P_λ = x^λ`, `μ₀ = 0`, `d₁ = 1` | left `∫₀^∞ x^(λ+μ−1)e^(−zx)dx = Γ(λ+μ)z^(−λ−μ)`; right `Γ₁(k;λ+μ)(1/z)^λ z^(−μ)`, equal | sound, unchanged |
| "§2.3 discusses the Fischer/Dunkl pairing and Gaussian integral context" | survey §2.3, printed pp. 7–9; `N = 1`, `k = 0`, `p = q = x²` | `[p,q]₀ = (∂²x²)(0) = 2`; `e^(−Δ/2)x² = x² − 1`, `(2π)^(−1/2)∫(x²−1)²e^(−x²/2)dx = 3 − 2 + 1 = 2`; Def. 2.16 and (2.5) give the `k`-analogue | supported |
| "Example 3.5(3) connects nonsymmetric Jack polynomials to generalized Hermite systems" | survey Examples 3.5(3), printed pp. 20–21 | type `A_(N−1)`, `k > 0`: the `E_ν` are orthogonal for `[·,·]_k` and serve as the system `{φ_ν}` of Def. 3.4 (Roesler2002 lines 906–931) | supported |
| "The survey explicitly omits proofs of Theorem 2.41 (inversion/Plancherel) and refers to primary sources" | survey p. 16 | proofs omitted, reader sent to two primary papers (Roesler2002 lines 669–676); parts: period-4 homeomorphism of the Schwartz space, Plancherel, `L¹`-inversion | supported |
| "The survey does not identify Jack's original integral (5)" | full-text search of the survey for "Jack", "surface integral", "zonal", "Laplace transform" | "Jack" occurs only in Examples 3.5(3) and three bibliography titles; no Jack 1970/1972 entry; no Laplace transform | supported |

The rows for the statements the change does not touch stand as in the previous review, of `8e434d9`.

- Source locators checked against the text: 4 (survey §2.3, §2.6, Examples 3.5(3), Theorem 2.41, with the printed pages read from the running heads); the survey was read at arXiv:math/0210366v1, the version the README cites.
- Seeded sample: none of its eight targets is in a changed passage; they stand as checked before.
- Library: `Suggested.lean` is unchanged; elaboration at this head gives three `sorry` warnings and nothing else.
- Cross-roadmap citations in the changed passages: none; no open pull request drops an id cited here and none changes this roadmap.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`, not a remark); no file outside the folder is changed.
- Pull request text: read against the head; it adds a new roadmap (three files), names this head, says the revision changes the README only and describes the added survey paragraph (candidate, Fourier-type against orthant Laplace, Theorem 2.41 proofs omitted); nothing contradicted.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, DAHAQuantumInvariants, SpecialFunctionsGamma; nothing shared (the change adds no target and touches no ownership sentence; the comparison stands as in the previous review).

Source independence: changed passages only; 4 passages compared with 1 source (Roesler2002), none shared (longest common run three words); the change adds, removes or reorders no layer, so the arrangement stands as compared before (largest share BrenneckenRoesler2022; independent).

Research link: 2.2 is Macdonald's Conjecture (C) (manuscript of 1987–88), proved by Brennecken–Rösler (2022, Theorem 3.5) on the Dunkl–Laplace transform of Rösler (2020) and used there for Jack-hypergeometric series; 2.1 is Kadell's integral (1997) as in Forrester–Warnaar (2008, (2.46)). Rests on the README's sources, which I read.

## Not verifiable

- Jack 1970 and Jack 1972, full texts (equation (5), §5, the surface integral): paywalled at the publisher; only the abstracts were read, and the README cites them for the abstracts only.
- Macdonald, *Symmetric Functions and Hall Polynomials*, VI.10 equation numbers: paywalled book; the formulas were recomputed, the numbers not checked.
- Stanley 1989, Theorems 5.4, 5.6, 5.8, 6.1: paywalled; statements recomputed, theorem numbers not checked.
- Kadell's original proof: not read; 2.1 follows Warnaar's proof.
- The Jack limit of Okounkov's Theorem I: the source asserts it without proof; the README makes the Jack statement its own target.

## Source issues

- **Misprint** in BrenneckenRoesler2022 at the proof of Theorem 3.3, Case 2, printed pages 11–12 of arXiv v2: the source says the last eigenvalue of the reflected index is `p + η₁ − k(n−j)`, gives the `x_nT_n` eigenvalue once with `n − 1`, and cites "Proposition 3.1"; it should be `p − η₁ − k(n−j)`, `k(n−1)`, and Lemma 3.1; affects nothing.

## For the human reviewers

- Scope: one reference (Macdonald, *Hypergeometric functions I*) is an unpublished 1987–88 manuscript on arXiv, used for the name "Conjecture (C)" only; the proof sources are refereed or arXiv papers of 1989–2022.
- Licence: Rösler 2020 is cited through a PDF on the author's university page ("revised January 3, 2020"); the text read is arXiv:1905.09493v2, where Lemmas 3.1, 3.3, 5.1 and Theorem 5.2 carry the same numbers.
- Licence: the historical paragraph rests on the publisher abstracts of Jack 1970 and 1972 (full papers paywalled, not read) and on Koornwinder's review preprint on his own university page; no target depends on them.
