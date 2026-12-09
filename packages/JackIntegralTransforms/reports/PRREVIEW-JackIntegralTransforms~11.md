# Review of JackIntegralTransforms (pull request #4816 at c4f2019)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The folder is unchanged since the previous review of this head; this round read the pull request's title and description against the head, and the stale sentences about a "candidate" survey that the previous review pointed out are gone. There are no findings, two small corrections to the description (one clause understates what MacdonaldPolynomials §3 supplies; the opening paragraph describes the last push and not the pull request) and no format note; three facts are left for the human reviewers.

## C01 — The description says MacdonaldPolynomials §3 "supplies only the monic Jack basis and regularity", and the README also takes the positive pairing from it

A reader who plans the supplier's merge from the description would not expect the positive-definiteness of the α-pairing to be a consumed result. The *Needs:* line of 1.1a (README line 76) reads "MacdonaldPolynomials §3 for the monic basis, regularity and positive pairing", and 1.2 (line 150) takes "their positive specialization"; MacdonaldPolynomials §3.1 at its open head does state that for real `α>0` the α-Hall form is positive definite, so the README's citation resolves and only the description's "only" is off.

It would be enough to write "MacdonaldPolynomials §3 supplies the monic Jack basis, its regularity and the positive-definite pairing for α>0".

## C02 — The opening paragraph describes the last push, not the pull request

The description opens "This README-only revision addresses review 7562402328 C01/N01 … No target or native declaration changes", and the third and sixth paragraphs repeat "README-only" and "This revision changes README only". Against the base the pull request adds a new roadmap: three files, 422 lines, fourteen headings and eight Lean declarations (three of them `sorry`'d theorems). The third paragraph does say "This PR adds only `TauCetiRoadmap/JackIntegralTransforms/README.md`, `Suggested.lean`, and `metadata.toml`", so nothing is false; a reader who stops at the first paragraph is misled about the size of the change.

The description would read correctly if it opened with what the pull request is ("Adds the new roadmap JackIntegralTransforms: README, `Suggested.lean` with five definitions and three theorems, `metadata.toml`") and gave the note on the last push after it.

## Previous findings

The previous report had no findings (no R-numbered point). Its one other point:

- C01 (description still called the survey "a candidate for the requested circa-2000 article") — repaired: the description now reads "cite Rösler’s 2002 survey as further context" and has no sentence about a remembered or unidentified article.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.1, cited by the description ("complex-domain Jack-Selberg integral") | `n = 1`, `λ = (1)` | left `∫₀¹ x·x^(a−1)(1−x)^(b−1)dx = B(a+1,b)`; right `B(a,b)·a/(a+b) = B(a+1,b)` | sound, unchanged |
| 2.1a, cited by the description ("inserted Laguerre") | `n = 1`, `λ = (1)` | left `∫₀^∞ x^μ e^(−x)dx = Γ(μ+1)`; right `d₁Γ(μ)·μ·1 = Γ(μ+1)`, with `d₁ = 1` | sound, unchanged |
| Checks, first line (1.1, the description's "type-A Dunkl polynomial operators") | `f = x₁`, `f = x₂`, general `n` | `D₁x₁ = 1 + k·Σ_(j≠1) 1 = 1 + k(n−1)`; `D₁x₂ = k·(x₂−x₁)/(x₁−x₂) = −k` | sound, unchanged |
| Description: pins and head | lake manifest, toolchain, history | Tau Ceti `2fd255d`, Mathlib `1b1ccf4`, Lean `v4.36.0-rc2`; `0898baf` is an ancestor of the head with the same two pins; head `c4f2019` | as stated |
| Description: "SpecialFunctionsGamma §10.2–10.3 supplies scalar Selberg, Aomoto and Laguerre integrals" | SpecialFunctionsGamma README on main | §10.2 "Selberg's and Aomoto's integrals", §10.3 "The Laguerre and Hermite limits" | as stated |

The rows for the statements the change does not touch stand as in the previous review, of `c4f2019`.

- The folder: 0 changed lines since the previous review; no file outside the folder is changed (the pull request's diff outside the folder is empty).
- Seeded sample: none of its eight targets is in a changed passage (there is none); they stand as checked before. Source locators checked this round: 0.
- Library: `Suggested.lean` is unchanged; elaboration at this head gives three `sorry` warnings (lines 36, 41, 47) and nothing else. The eight elaborated signatures were compared with 1.1 again: no binder lost.
- Cross-roadmap citations resolved again: 3 (MacdonaldPolynomials §3 at its open head, a new roadmap; SpecialFunctionsGamma §10.2 and §10.3 on main; AffineHeckePolynomialRepresentations §1.3 at its open head, cited as a comparison and not as a supplier).
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`, not a remark).
- Pull request text: title equals the README's title; the last commit changes the README only (19 lines), as stated; three files added, as stated; one open supplier named (MacdonaldPolynomials), which is the only supplier not on main; C01 and C02 are what remains.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, DAHAQuantumInvariants, SpecialFunctionsGamma; nothing shared (MacdonaldPolynomials' ownership paragraph leaves the principal evaluation and hook norm downstream, where 1.1a here owns them; no open pull request changes this roadmap or drops an id it cites).

Source independence: changed passages only; there are none, so 0 passages compared with 0 sources this round; no layer is added, removed or reordered, so the arrangement stands as compared before (largest share BrenneckenRoesler2022; independent).

Research link: 2.2 is Macdonald's Conjecture (C) (manuscript of 1987–88), proved by Brennecken–Rösler (2022, Theorem 3.5) on the Dunkl–Laplace transform of Rösler (2020) and used there for Jack-hypergeometric series; 2.1 is Kadell's integral (1997) as in Forrester–Warnaar (2008, (2.46)). Rests on the README's sources, which I read.

## Not verifiable

- Jack 1970 and Jack 1972, full texts (equation (5), §5, the surface integral): paywalled at the publisher; the README cites them for the abstracts only.
- Macdonald, *Symmetric Functions and Hall Polynomials*, VI.10 equation numbers: paywalled book; the formulas were recomputed, the numbers not checked.
- Stanley 1989, Theorems 5.4, 5.6, 5.8, 6.1: paywalled; statements recomputed, theorem numbers not checked.
- Kadell's original proof: not read; 2.1 follows Warnaar's proof.
- The Jack limit of Okounkov's Theorem I: the source asserts it without proof; the README makes the Jack statement its own target.
- The description's account of an external elaboration run and its checksums, and of which pages of the historical sources were read: nothing in the repository records them; the elaboration was repeated here instead.

## Source issues

- none

## For the human reviewers

- Scope: one reference (Macdonald, *Hypergeometric functions I*) is an unpublished 1987–88 manuscript on arXiv, used for the name "Conjecture (C)" only; the proof sources are refereed or arXiv papers of 1989–2022.
- Licence: Rösler 2020 is cited through a PDF on the author's university page ("revised January 3, 2020"); the text read is arXiv:1905.09493v2, where Lemmas 3.1, 3.3, 5.1 and Theorem 5.2 carry the same numbers.
- Licence: the historical paragraph rests on the publisher abstracts of Jack 1970 and 1972 (full papers paywalled, not read) and on Koornwinder's review preprint on his own university page; no target depends on them.
