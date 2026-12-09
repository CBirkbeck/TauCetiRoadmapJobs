# Review of JackIntegralTransforms (pull request #4816 at 1fb9178)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The 25 added lines are a paragraph of historical motivation and three references (Jack 1970, Jack 1972, Koornwinder's 2010 review); each historical claim was read against the two publisher abstracts and the review and is supported, and no statement, layer, supplier or Lean declaration changes. There are no findings, one small correction (a sentence on what the historical accounts identify, which the review's own wording seems to contradict) and one format note; three facts are left for the human reviewers.

## C01 — The sentence "These historical accounts do not identify the original polynomials … with monic P, integral J or C" reads as contradicted by the review it follows

A reader who opens Koornwinder's review at p. 2 finds that it says the class Jack introduced in 1970 is what is now called the Jack polynomials, written there with the symbol `J_λ^(α)` (Koornwinder2010 line 74–75), and that `α = 1` gives Schur functions and `α = 2` the zonal polynomials. So the review does name the family `J`; what neither it nor the two abstracts give is a normalization, or a statement that Jack's original polynomials are the modern ones partition by partition. The caution is right in substance: the 1970 abstract puts the augmented monomial functions at `α = −1`, while the modern integral form `J_(2) = (1+α)m_(2) + 2m_(1,1)` at `α = −1` is `2m_(1,1)`, the augmented monomial of the other partition of 2, so the original family is not the modern `J_λ` under the same index and parameter. In the fourth sentence of the historical paragraph (line 295), the text that would be right: "Koornwinder's review calls the family `J_λ^(α)` but, like the two synopses, gives no normalization; none of these accounts suffices to identify Jack's original polynomials with the monic P, the integral J or C used here."

## N01 — The historical paragraph and the three new reference entries record what was and was not read

"are not verified here", "was not read", "the full original paper was not read", "all four pages read" (lines 297 and 308–316) describe the state of the checking, which a reader a year on cannot use. A timeless form: "cited for its publisher abstract only" on the two Jack entries, "pp. 1–2" on the review, and in the paragraph "The original equation (5), its domain, measure and normalization are not part of this roadmap; an original-Jack integral target would need them."

## Previous findings

- none: the previous report, of `b8f6902`, had no findings, small corrections or format notes; its one earlier correction was already repaired there and the two pointers it concerned (1.2a → §1.2, 2.2 → §1.2a and §1.2) are unchanged at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| "The concrete Dunkl–Laplace targets above retain their stated modern proof sources" (2.2) | `n = 1`, `P_λ = x^λ`, `μ₀ = 0`, `d₁ = Γ(1+k)/Γ(1+k) = 1` | left `∫₀^∞ x^(λ+μ−1)e^(−zx)dx = Γ(λ+μ)z^(−λ−μ)`; right `Γ₁(k;λ+μ)·(1/z)^λ·z^(−μ)`, equal; source Brennecken–Rösler Thm 3.5 unchanged in the list | sound |
| Historical paragraph: 1970 abstract | abstract of DOI 10.1017/S0080454100008517 | attempt to evaluate "the integral (5)" by a decomposition of an orthogonal matrix; polynomials per partition, parameter α; α = 1 Schur, α = 2 zonal (so `k = 1`, `k = 1/2` under `α = 1/k`) | supported |
| Historical paragraph: 1972 abstract | abstract of DOI 10.1017/S0080454100008815 | pre-zonal polynomials "defined by the surface integral" in Jack 1970 §5; vol. 69, pp. 347–364, 1972 | supported |
| "Koornwinder's 2010 review (p. 2) connects this work to multivariate statistics and integrals over matrix spaces" | review, printed p. 2 | inspired by multivariate statistics (James); recurring theme of integrals over matrix spaces (Koornwinder2010 lines 75–77); file has 4 pages, dated March 5, 2010 | supported |
| "do not identify the original polynomials … with monic P, integral J or C" | `n = 2`, degree 2, `α = −1` | abstract: `α = −1` gives augmented monomials; modern `J_(2) = (1+α)m_(2)+2m_(1,1)` → `2m_(1,1)`, `P_(2)` has a pole; review names the family `J_λ^(α)` | caution right; wording C01 |

The rows for the statements the change does not touch stand as in the previous review, of `b8f6902`.

- Source locators checked against the text: 3 (the two Jack abstracts through Crossref; Koornwinder's review pp. 1–2, all four pages read from the author's page).
- Seeded sample: none of its eight targets is in a changed passage; they stand as checked before.
- Library: `Suggested.lean` is unchanged since `21f9340`; elaboration at this head gives three `sorry` warnings and nothing else; the eight signatures stand as compared before.
- Cross-roadmap citations in the changed passages: none; no open pull request drops an id cited here and none changes this roadmap.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; no file outside the folder is changed.
- Pull request text: read against the head; it adds a new roadmap (three files), names this head as the revision, states that this revision changes the README only and describes the historical paragraph and what was read; nothing contradicted.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, DAHAQuantumInvariants, SpecialFunctionsGamma; nothing shared (the change adds no target and touches no ownership sentence; zonal polynomials are mentioned only as history, with no target on them; the comparison stands as in the previous review).

Source independence: changed passages only; 3 passages compared with 3 sources (Jack 1970 abstract, Jack 1972 abstract, Koornwinder 2010), none shared (longest common run four words, "integrals over matrix spaces"); the change adds, removes or reorders no layer, so the arrangement stands as compared before (largest share BrenneckenRoesler2022; independent).

Research link: 2.2 is Macdonald's Conjecture (C) (manuscript of 1987–88), proved by Brennecken–Rösler (2022, Theorem 3.5) on the Dunkl–Laplace transform of Rösler (2020) and used there for Jack-hypergeometric series; 2.1 is Kadell's integral (1997) as in Forrester–Warnaar (2008, (2.46)). Rests on the README's sources, which I read.

## Not verifiable

- Jack 1970 and Jack 1972, full texts (equation (5), §5, the surface integral): paywalled at the publisher; only the abstracts were read, as the README itself says.
- Macdonald, *Symmetric Functions and Hall Polynomials*, VI.10 equation numbers: paywalled book; the formulas were recomputed, the numbers not checked.
- Stanley 1989, Theorems 5.4, 5.6, 5.8, 6.1: paywalled; statements recomputed, theorem numbers not checked.
- Kadell's original proof: not read; 2.1 follows Warnaar's proof.
- The Jack limit of Okounkov's Theorem I: the source asserts it without proof; the README makes the Jack statement its own target.

## Source issues

- **Misprint** in BrenneckenRoesler2022 at the proof of Theorem 3.3, Case 2, printed pages 11–12 of arXiv v2: the source says the last eigenvalue of the reflected index is `p + η₁ − k(n−j)`, gives the `x_nT_n` eigenvalue once with `n − 1`, and cites "Proposition 3.1"; it should be `p − η₁ − k(n−j)`, `k(n−1)`, and Lemma 3.1; affects nothing.

## For the human reviewers

- Scope: one reference (Macdonald, *Hypergeometric functions I*) is an unpublished 1987–88 manuscript on arXiv, used for the name "Conjecture (C)" only; the proof sources are refereed or arXiv papers of 1989–2022.
- Licence: Rösler 2020 is cited through a PDF on the author's university page ("revised January 3, 2020"); the text read is arXiv:1905.09493v2, where Lemmas 3.1, 3.3, 5.1 and Theorem 5.2 carry the same numbers.
- Licence: the new historical paragraph rests on the publisher abstracts of Jack 1970 and 1972 (full papers paywalled, not read) and on Koornwinder's review preprint on his own university page; no target depends on them.
