# Review of JackIntegralTransforms (pull request #4816 at c4f2019)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The 19 changed lines rewrite the paragraph on Rösler's 2002 survey and its reference entry as the previous review suggested; each sentence was read again against arXiv:math/0210366v1 and is supported, and no statement, layer, supplier or Lean declaration changes. There are no findings, one small correction (two sentences of the pull request's description still describe the wording the README no longer has) and no format note; three facts are left for the human reviewers.

## C01 — The description still says the survey is cited "as a candidate for the requested circa-2000 article"

A reader of the description expects a README that hedges about an unidentified article, and the head has no such sentence: the third paragraph says "cite the verified 2002 Rösler open survey as a candidate for the requested circa-2000 article" and "The remembered article is not uniquely identified", and the fifth ends "This does not assert identification of the remembered circa2000 survey". At this head the paragraph of "Scope, references and credits" (lines 304–314) opens "Rösler's survey … gives further context" and nowhere mentions a request, a candidate or a remembered article, as the description's own first paragraph says.

It would be enough to replace the first of these sentences by "cite Rösler's 2002 survey as further context" and to drop the other two.

## Previous findings

The previous report had no findings (no R-numbered point). Its two other points:

- C01 (request and recollection narrative) — repaired: "Rösler's survey *Dunkl operators: theory and applications*, arXiv:math/0210366v1 (2002), gives further context. … The survey does not discuss Jack's original integral (5) or its normalization."
- N01 (spacing, page range) — repaired: "§§2.3, 2.6 and Examples 3.5(3), pp. 7–9, 15–16, 20–21; supplementary survey context only; its Theorem 2.41 is stated there without proof."

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| "§2.6 defines the Fourier-type Dunkl transform on all real coordinates … distinct from the positive-orthant Dunkl–Laplace transform in §2.2 here" | `N = 1`, `k = 0`, `f = e^(−x²/2)`, at `ξ = z = 1` | survey Def. 2.38: `f̂(1) = e^(−1/2) ≈ 0.6065`; README 1.2a: `∫₀^∞ e^(−x²/2−x)dx = e^(1/2)√(2π)(1−Φ(1)) ≈ 0.6557` | supported; the two differ |
| 2.2, which the changed paragraph cites | `n = 1`, `λ = 1`, `μ = 1`, `z = 2` | left `∫₀^∞ x e^(−2x)dx = 1/4`; right `Γ(2)·(1/2)¹·2^(−1) = 1/4` | sound, unchanged |
| "Its Theorem 2.41 (inversion/Plancherel) is stated without proof and refers to primary sources" | survey, printed p. 16 | the sentence before the theorem omits the proofs and names two primary papers (Roesler2002 lines 669–676); parts: period-4 homeomorphism, Plancherel, `L¹`-inversion | supported |
| "Examples 3.5(3) connects nonsymmetric Jack polynomials to generalized Hermite systems", pp. 20–21 | survey running heads | "Examples 3.5" opens on printed p. 20 (line 884); item (3) lies wholly on p. 21 (lines 906–931), ending before Corollary 3.6 | supported; the range is right |
| "The survey does not discuss Jack's original integral (5) or its normalization" | search of the survey text for "Jack" | occurrences: Examples 3.5(3) (lines 907–928) and bibliography titles (lines 1624, 1648, 1740) only; no 1970/1972 entry | supported |

The rows for the statements the change does not touch stand as in the previous review, of `06261e7`.

- Source locators checked against the text: 4 (survey §2.3 on printed pp. 7–9, §2.6 on pp. 15–16, Examples 3.5(3) on pp. 20–21, Theorem 2.41 on p. 16), pages read from the running heads.
- Seeded sample: none of its eight targets is in a changed passage; they stand as checked before.
- Library: `Suggested.lean` is unchanged; elaboration at this head gives three `sorry` warnings and nothing else.
- Cross-roadmap citations in the changed passages: none; no open pull request drops an id cited here and none changes this roadmap.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`, not a remark); no file outside the folder is changed.
- Pull request text: read against the head; new roadmap of three files, head and pins (Tau Ceti `2fd255d`, Mathlib `1b1ccf4`) as stated, README-only revision as stated; the stale sentences are C01.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, DAHAQuantumInvariants, SpecialFunctionsGamma; nothing shared (the change adds no target and touches no ownership sentence; the comparison stands as in the previous review).

Source independence: changed passages only; 4 passages compared with 1 source (Roesler2002), none shared (longest common run three words); the change adds, removes or reorders no layer, so the arrangement stands as compared before (largest share BrenneckenRoesler2022; independent).

Research link: 2.2 is Macdonald's Conjecture (C) (manuscript of 1987–88), proved by Brennecken–Rösler (2022, Theorem 3.5) on the Dunkl–Laplace transform of Rösler (2020) and used there for Jack-hypergeometric series; 2.1 is Kadell's integral (1997) as in Forrester–Warnaar (2008, (2.46)). Rests on the README's sources, which I read.

## Not verifiable

- Jack 1970 and Jack 1972, full texts (equation (5), §5, the surface integral): paywalled at the publisher; the README cites them for the abstracts only.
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
