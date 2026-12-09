# Review of JackIntegralTransforms (pull request #4816 at b8f6902)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The six changed lines repair the one small correction of the previous review: the sentence in 1.2a now points to §1.2 for the binomial formula and the domination estimate, and the proof plan of 2.2 now names §1.2a for the general-`z` `λ = 0` transform and §1.2 for the differentiation identity; both pointers were checked against the sections they name and are right. There are no findings, no small corrections and no format notes; two facts are left for the human reviewers.

## Previous findings

- C01 — repaired: 1.2a reads "the binomial formula and domination estimate of §1.2 justify the summation"; 2.2 reads "then §1.2a's general-z λ=0 transform, §1.2's polynomial differentiation identity and symmetrization". Both targets exist where cited.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.2a pointer "of §1.2" | the text of 1.2 | 1.2 ends with the Jack Cauchy identity, the `1F0` identity at `a = km` extended to all `a`, and the majorant `Σ_d (A)_d/d! (Σ|w_i|)^d`, convergent for `Σ|w_i|<1` | pointer right |
| 2.2 proof plan: 1.2a transform, then 1.2's `p(−D)L_k f = L_k(pf)` | `n = 1`, `P_λ = x^λ`, `μ₀ = 0`, `d₁ = 1` | 1.2a: `∫x^(μ−1)e^(−zx)dx = Γ(μ)z^(−μ)`; `(−d/dz)^λ` gives `(μ)_λ Γ(μ) z^(−μ−λ) = Γ(λ+μ)z^(−λ)z^(−μ)`; right side `Γ₁(k;λ+μ)P_λ(1/z)z^(−μ)` equal | sound |
| 2.2 identity `P_λ(D)Δ^(−μ) = (−1)^|λ|[μ]_λ^k P_λ(1/x)Δ^(−μ)` | `n = 1` | `(d/dx)^λ x^(−μ) = (−1)^λ (μ)_λ x^(−μ−λ)`; both sides equal | sound |
| Build order | *Needs:* lines of 1.2, 2.1, 2.1a, 1.2a, 2.2 | 1.2: 1.1, 1.1a–1.1b; 2.1: 1.1a; 2.1a: 2.1; 1.2a: 1.2, 2.1–2.1a; 2.2: Layer 1 with 1.2a, 2.1–2.1a | no cycle; plan of 2.2 now agrees with its *Needs:* line |

The rows for the statements the change does not touch stand as in the previous review, of `21f9340`.

- Source locators checked against the text: 4 (Rösler 2020 Lemma 3.3, Roesler2020 line 419; Lemma 5.1 and Theorem 5.2, Roesler2020 lines 650–678, hypotheses `Re μ>μ₀`, `z ∈ H_n(0)`; Brennecken–Rösler Theorems 3.3 and 3.5 with the remark on Conjecture (C), BrenneckenRoesler2022 lines 492–602).
- Seeded sample: of its eight targets the diff touches 1.2a and 2.2 (one sentence each); both were read against 1.2, their *Needs:* lines and the sources above; the other six are unchanged.
- Library: `Suggested.lean` is unchanged since `21f9340`; elaboration gives three `sorry` warnings and nothing else; the eight signatures stand as compared before.
- Cross-roadmap citations in the changed passages: none; the citations of SpecialFunctionsGamma §10.2–10.3 and MacdonaldPolynomials §3 are untouched, and no open pull request drops an id cited here.
- Dependency check: `depcheck: 37 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; no file outside the folder is changed.
- Pull request text: the title and description read against the head; the last paragraph states this change (both pointers, native file unchanged), the revision named is this head, and the proof order agrees with the README; nothing contradicted.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, DAHAQuantumInvariants, SpecialFunctionsGamma; nothing shared (the change touches no ownership sentence; the comparison stands as in the previous review).

Source independence: changed passages only; 2 passages compared with 2 sources (Rösler 2020, Brennecken–Rösler), none shared; the change adds, removes or reorders no layer, so the arrangement stands as compared before (largest share BrenneckenRoesler2022; independent).

Research link: 2.2 is Macdonald's Conjecture (C) (manuscript of 1987–88), proved by Brennecken–Rösler (2022, Theorem 3.5) on the Dunkl–Laplace transform of Rösler (2020) and used there for Jack-hypergeometric series; 2.1 is Kadell's integral (1997) as in Forrester–Warnaar (2008, (2.46)). Rests on the README's sources, which I read.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, VI.10 equation numbers: paywalled book; the formulas were recomputed, the numbers not checked.
- Stanley 1989, Theorems 5.4, 5.6, 5.8, 6.1: paywalled; statements recomputed, theorem numbers not checked.
- Kadell's original proof: not read; 2.1 follows Warnaar's proof.
- The Jack limit of Okounkov's Theorem I: the source asserts it without proof; the README makes the Jack statement its own target.

## Source issues

- **Misprint** in BrenneckenRoesler2022 at the proof of Theorem 3.3, Case 2, printed pages 11–12 of arXiv v2: the source says the last eigenvalue of the reflected index is `p + η₁ − k(n−j)`, gives the `x_nT_n` eigenvalue once with `n − 1`, and cites "Proposition 3.1"; it should be `p − η₁ − k(n−j)`, `k(n−1)`, and Lemma 3.1; affects nothing.

## For the human reviewers

- Scope: one reference (Macdonald, *Hypergeometric functions I*) is an unpublished 1987–88 manuscript on arXiv, used for the name "Conjecture (C)" only; the proof sources are refereed or arXiv papers of 1989–2022.
- Licence: Rösler 2020 is cited through a PDF on the author's university page ("revised January 3, 2020"); the text read is arXiv:1905.09493v2, where Lemmas 3.1, 3.3, 5.1 and Theorem 5.2 carry the same numbers.
