# Review of JackIntegralTransforms (pull request #4816 at c4f2019)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The folder is unchanged since the previous review of this head; this round read the pull request's title and description, as they now stand, against the head, and both points of the previous review are repaired (the description opens with what the pull request adds, and names the positive-definite pairing among what MacdonaldPolynomials §3 supplies). There are no findings, one small correction to the description and no format note; three facts are left for the human reviewers.

## C01 — "No statement, layer, dependency or native target changes" is true of the last push only, and the description does not say so

The second paragraph of the description ends "Source qualification: cite Rösler’s 2002 survey as further context … No statement, layer, dependency or native target changes." Read against the base, the pull request adds the whole roadmap: fourteen headings, eight Lean declarations (three `sorry`'d theorems) and one open supplier. The description's first sentence says this correctly, so nothing is false once the sentence is read as a note on the last commit (which changes 19 lines of the README, all in the paragraph on Rösler's survey); a reader who meets it without that context is told that a new roadmap changes no statement.

It would be enough to begin the sentence "The last revision changes no statement, layer, dependency or native target".

## Previous findings

The previous report had no findings (no R-numbered point). Its two small corrections:

- C01 (MacdonaldPolynomials §3 "supplies only the monic Jack basis and regularity") — repaired: the description now reads "MacdonaldPolynomials §3 supplies the monic Jack basis, its regularity and the positive-definite pairing for α>0", which is what 1.1a's needs line takes.
- C02 (opening paragraph described the last push) — repaired: the description opens "Adds the roadmap JackIntegralTransforms: README.md, Suggested.lean with five definitions and three theorem targets, and metadata.toml"; one sentence of the kind remains (C01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.2, the description's "general-z Jack-Laplace identity" | `n = 1`, `λ = (1)`, `Re z > 0` | left `∫₀^∞ e^(−zx)·x·x^(μ−1)dx = Γ(μ+1)z^(−μ−1)`; right `d₁Γ(1+μ)·(1/z)·z^(−μ)`, `d₁ = 1` | equal; sound, unchanged |
| 1.2a, the description's "general-z lambda0 transform" | `n = 1` | left `∫₀^∞ e^(−zx)x^(μ−1)dx = Γ(μ)z^(−μ)`; right `Γ₁(k;μ)Δ(z)^(−μ) = Γ(μ)z^(−μ)` | equal; sound, unchanged |
| Proof order 2.1 → 2.1a (description: "Jack-Selberg → inserted Laguerre") | `n = 1`, `λ = (1)`, `x = y/b`, `b → ∞` | 2.1 left `b^(−a−1)∫₀^b y^a(1−y/b)^(b−1)dy → b^(−a−1)Γ(a+1)`; right `B(a+1,b) ∼ Γ(a+1)b^(−a−1)` | limits agree with 2.1a at `μ = a` |
| `dunkl_equivariant` and `exists_unique_dunkl` (description: "three theorem targets") | `σ = (1 2)`, `i = 1`, `f = X₁`; `n = 0` | `D₂X₂ = 1 + k(n−1)` and `σ(D₁X₁) = 1 + k(n−1)`; at `n = 0` the family is the empty function, unique | sound, unchanged |
| Description: counts, pins, head, supplier | the Lean file, the lake manifest, the toolchain, history | 2 `abbrev` + 3 `def` = five definitions, 3 theorems; Tau Ceti `2fd255d`, Mathlib `1b1ccf4`, Lean `v4.36.0-rc2`; `0898baf` an ancestor of head `c4f2019` | as stated |

The rows for the statements the change does not touch stand as in the previous review, of `c4f2019`.

- The folder: 0 changed lines since the previous review; the pull request changes nothing outside the folder.
- Seeded sample: none of its eight targets is in a changed passage (there is none); they stand as checked before. Source locators checked this round: 0.
- Library: `Suggested.lean` is unchanged; elaboration at this head gives three `sorry` warnings (lines 36, 41, 47) and nothing else; no `set_option`, no sorry'd data.
- Cross-roadmap citations resolved again: 4 (MacdonaldPolynomials §3 at its open head, where §3.1 states the monic basis, the absence of poles for real `α>0` and positive definiteness of the α-Hall form; SpecialFunctionsGamma §10.2 and §10.3 on main; AffineHeckePolynomialRepresentations §1.3 at its open head, a comparison and not a supplier).
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`, not a remark).
- Pull request text: the title equals the README's title; the description says the pull request adds a roadmap and names its three files, the Lean counts, the two suppliers and their sections, the proof order (as in 1.2a), the head and the one open supplier (MacdonaldPolynomials, the only supplier not on main); the authorship line agrees with the README's. C01 is what remains.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, DAHAQuantumInvariants, SpecialFunctionsGamma; nothing shared (MacdonaldPolynomials' ownership paragraph leaves the principal evaluation and hook norm products downstream, where 1.1a here owns them; no open pull request changes this roadmap or drops an id it cites).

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
