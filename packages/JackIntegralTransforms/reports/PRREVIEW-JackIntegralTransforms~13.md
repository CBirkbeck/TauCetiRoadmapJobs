# Review of JackIntegralTransforms (pull request #4816 at c4f2019)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The folder is unchanged since the previous review of this head; this round read the pull request's title and description, as they now stand, against the head, and the one small correction of the previous review is repaired (the sentence on what changes now begins "The last revision changes no statement, layer, dependency or native target"). There are no findings, no small corrections and no format notes; three facts are left for the human reviewers.

## Previous findings

The previous report had no findings (no R-numbered point). Its one small correction:

- C01 ("No statement, layer, dependency or native target changes" read as a claim about the whole pull request) — repaired: the description now reads "The last revision changes no statement, layer, dependency or native target", which is true of the last commit (19 lines of the README, all in the paragraph and reference entry on Rösler's 2002 survey).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.1, the description's "complex-domain Jack-Selberg integral" | `n = 1`, `λ = (1)` | left `∫₀¹ x·x^(a−1)(1−x)^(b−1)dx = B(a+1,b)`; right `B(a,b)·1·a/(a+b) = B(a+1,b)` | equal; sound, unchanged |
| 2.1a, "inserted Laguerre" in the description's proof order | `n = 1`, `λ = (1)` | left `∫₀^∞ x·e^(−x)x^(μ−1)dx = Γ(μ+1)`; right `d₁Γ(μ)·μ·1`, `d₁ = 1` | equal; sound, unchanged |
| 1.2a at `z = 1` against SpecialFunctionsGamma §10.3 (description: "§10.2–10.3 supplies … Laguerre") | `n = 2`, `λ = 0`, `a = μ−k`, `c = k` | here `d₂Γ(μ)Γ(μ−k)`, `d₂ = Γ(1+2k)/Γ(1+k)`; supplier `Γ(μ)Γ(μ−k)Γ(1+k)Γ(1+2k)/Γ(1+k)²` | equal; the `d_n` factor matches the supplier |
| `exists_unique_dunkl`, `dunkl_commute`, `dunkl_equivariant` (description: "three theorem targets") | `f = X₁`, `i = 1`; `f = X₂` | `D₁X₁ = 1 + k(n−1)` (each of the `n−1` quotients is 1); `D₁X₂ = k·(x₂−x₁)/(x₁−x₂) = −k` | agrees with the README's Checks; unchanged |
| Description: counts, pins, head, supplier, last revision | the Lean file, the lake manifest, the toolchain, the history | 2 `abbrev` + 3 `def`, 3 theorems; Tau Ceti `2fd255d`, Mathlib `1b1ccf4`, Lean `v4.36.0-rc2`; `0898baf` an ancestor of `c4f2019`; last commit 9 insertions, 10 deletions, README only | as stated |

The rows for the statements the change does not touch stand as in the previous review, of `c4f2019`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1a, 1.2 | MacdonaldPolynomials §3 | yes, §3.1 at its open head | yes | monic triangular basis, no poles for real `α > 0`, positive definite α-Hall form; it leaves principal evaluation and hook norms downstream |
| 2.1 | SpecialFunctionsGamma §10.2 | yes, on main | yes | Selberg and Aomoto for `Re a, Re b > 0`, `c = k > 0` |
| 2.2, Checks | SpecialFunctionsGamma §10.3 | yes, on main | yes | Laguerre limit; value recomputed in the table above |
| 1.1 | AffineHeckePolynomialRepresentations §1.3 | yes (resolved by the citation search) | not a supplier | a comparison only, as the README says |

(No section changed this round; the table records the citations the description names, resolved again.)

- The folder: 0 changed lines since the previous review; the pull request changes nothing outside the folder.
- Seeded sample: none of its eight targets is in a changed passage (there is none); they stand as checked before. Source locators checked this round: 0.
- Library: `Suggested.lean` is unchanged; elaboration at this head gives three `sorry` warnings (lines 36, 41, 47) and nothing else; no `set_option`, no sorry'd data.
- Cross-roadmap citations resolved again: 4 (table above).
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`, not a remark).
- Pull request text: the title equals the README's title; the description says the pull request adds a roadmap and names its three files, the Lean counts, the two suppliers with their sections and what each supplies, the proof order (as in 1.2a), the head, the one open supplier (MacdonaldPolynomials, the only supplier not on main) and the scope of the last revision; its account of the survey paragraph and of the historical paragraph agrees with the README; the authorship line agrees with the README's. No sentence is contradicted by the head and no change a reader must know of is left unstated.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, DAHAQuantumInvariants, SpecialFunctionsGamma; nothing shared (MacdonaldPolynomials' ownership paragraph leaves the closed principal evaluation and hook norm products downstream, where 1.1a here owns them; no open pull request changes this roadmap or drops an id it cites).

Source independence: changed passages only; there are none, so 0 passages compared with 0 sources this round; no layer is added, removed or reordered, so the arrangement stands as compared before (largest share BrenneckenRoesler2022; independent).

Research link: 2.2 is Macdonald's Conjecture (C) (manuscript of 1987–88), proved by Brennecken–Rösler (2022, Theorem 3.5) on the Dunkl–Laplace transform of Rösler (2020) and used there for Jack-hypergeometric series; 2.1 is Kadell's integral (1997) as in Forrester–Warnaar (2008, (2.46)). Rests on the README's sources, which I read.

## Not verifiable

- Jack 1970 and Jack 1972, full texts (equation (5), §5, the surface integral): paywalled at the publisher; the README cites them for the abstracts only.
- Macdonald, *Symmetric Functions and Hall Polynomials*, VI.10 equation numbers: paywalled book; the formulas were recomputed, the numbers not checked.
- Stanley 1989, Theorems 5.4, 5.6, 5.8, 6.1: paywalled; statements recomputed, theorem numbers not checked.
- Kadell's original proof: not read; 2.1 follows Warnaar's proof.
- The Jack limit of Okounkov's Theorem I: the source asserts it without proof; the README makes the Jack statement its own target.
- The description's account of an external elaboration run and its checksums, of the hosted build, and of which pages of the sources were read: nothing in the repository records them; the elaboration was repeated here instead.

## Source issues

- none

## For the human reviewers

- Scope: one reference (Macdonald, *Hypergeometric functions I*) is an unpublished 1987–88 manuscript on arXiv, used for the name "Conjecture (C)" only; the proof sources are refereed or arXiv papers of 1989–2022.
- Licence: Rösler 2020 is cited through a PDF on the author's university page ("revised January 3, 2020"); the text read is arXiv:1905.09493v2, where Lemmas 3.1, 3.3, 5.1 and Theorem 5.2 carry the same numbers.
- Licence: the historical paragraph rests on the publisher abstracts of Jack 1970 and 1972 (full papers paywalled, not read) and on Koornwinder's review preprint on his own university page; no target depends on them.
