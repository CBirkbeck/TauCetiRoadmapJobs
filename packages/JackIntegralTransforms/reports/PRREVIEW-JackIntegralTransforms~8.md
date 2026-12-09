# Review of JackIntegralTransforms (pull request #4816 at 8e434d9)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The 18 changed lines reword the historical paragraph and three reference entries; both points of the previous review are repaired, the reworded sentences were read against Koornwinder's review and are supported, and no statement, layer, supplier or Lean declaration changes. There are no findings, no small corrections and no format notes; three facts are left for the human reviewers.

## Previous findings

- C01 — repaired: "…integrals over matrix spaces, calling the family J_λ^(α). Like the two publisher synopses, it specifies no normalization or partitionwise comparison with Jack's original polynomials. These accounts alone do not identify the original polynomials with the monic P, integral J or C used here."
- N01 — repaired: the two Jack entries read "cited for its publisher synopsis only", the review entry "pp. 1–2 for historical context", and the paragraph "The original equation (5), its domain, measure and normalization are outside this roadmap".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| "The concrete Dunkl–Laplace targets above retain their stated modern proof sources" (2.2) | `n = 1`, `P_λ = x^λ`, `μ₀ = 0`, `d₁ = Γ(1+k)/Γ(1+k) = 1`, kernel `e^(−zx)` | left `∫₀^∞ x^(λ+μ−1)e^(−zx)dx = Γ(λ+μ)z^(−λ−μ)`; right `Γ₁(k;λ+μ)·(1/z)^λ·z^(−μ)`, equal; Brennecken–Rösler Thms 3.3, 3.5 still cited | sound |
| "calling the family J_λ^(α)" | review, printed p. 2 | the 1970 class is said to be now called the Jack polynomials, with that symbol, partition λ and parameter α (Koornwinder2010 lines 74–75) | supported |
| "it specifies no normalization or partitionwise comparison with Jack's original polynomials" | review pp. 1–2; `n = 2`, degree 2, `α = −1` | review gives only `α = 1` Schur, `α = 2` zonal (lines 78–80), no leading coefficient; modern `J_(2) = (1+α)m_(2)+2m_(1,1)` → `2m_(1,1)` at `α = −1`, while the 1970 abstract puts augmented monomials there | supported |

The rows for the statements the change does not touch stand as in the previous review, of `1fb9178`.

- Source locators checked against the text: 1 (Koornwinder's review p. 2, for the two reworded sentences); the two Jack abstracts stand as read before, the sentences on them being unchanged.
- Seeded sample: none of its eight targets is in a changed passage; they stand as checked before.
- Library: `Suggested.lean` is unchanged; elaboration at this head gives three `sorry` warnings and nothing else.
- Cross-roadmap citations in the changed passages: none; no open pull request drops an id cited here and none changes this roadmap.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; no file outside the folder is changed.
- Pull request text: read against the head; it adds a new roadmap (three files), names this head as the revision, says the revision changes the README only and describes the rewording of the historical paragraph and reference entries; nothing contradicted.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, DAHAQuantumInvariants, AffineHeckePolynomialRepresentations, SpecialFunctionsGamma; nothing shared (the change adds no target and touches no ownership sentence; the comparison stands as in the previous review).

Source independence: changed passages only; 2 passages compared with 1 source (Koornwinder 2010), none shared (longest common run four words, "integrals over matrix spaces"); the change adds, removes or reorders no layer, so the arrangement stands as compared before (largest share BrenneckenRoesler2022; independent).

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
