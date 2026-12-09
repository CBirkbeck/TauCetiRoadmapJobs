# Review of JackIntegralTransforms (pull request #4816 at 21f9340)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The change since the last review moves the general-`z` scalar transform into its own target 1.2a with its own *Needs:* line, corrects the Opdam page range and rewrites the note on the misprints in Brennecken–Rösler; each was checked against the sources and is right, and the targets stay acyclic (2.1 → 2.1a → 1.2a → 2.2). There is one small correction (two pointers left behind by the move), not blocking; two facts are left for the human reviewers.

## C01 — Two pointers still describe the place the general-`z` transform had before it became 1.2a

In 1.2a (line 183) the sentence "the binomial formula and domination estimate below justify the summation" was moved with its paragraph: the Cauchy identity, the `1F0` formula and the majorant now stand above it, at the end of 1.2, and nothing follows 1.2a in Layer 1. In the proof plan of 2.2 (lines 266–267) "then §1.2's general-z λ=0 transform" names a target that is now 1.2a, while the *Needs:* line of 2.2 and the last sentence of 2.1a already say 1.2a. A reader following either pointer looks in the wrong section. "of §1.2" for "below", and "§1.2a's general-z λ=0 transform, §1.2's polynomial differentiation identity", would be right.

## Previous findings

- C01 — repaired: the Opdam entry now reads "Definition 6.1, Proposition 6.7, pp. 350–352"; the definition is on printed 350, the proposition on 351, its proof ends on 352.
- N01 — repaired: 1.1 opens "Define `Poly`, `PolyFrac`, …"; 1.1b cites "the proof of Theorem 3.3, Case 2"; the spacing slips are gone; the Rösler 2020 entry lists "Lemmas 3.1, 3.3, 5.1 and Theorem 5.2".
- N02 — repaired: "### 1.2a General-z scalar Dunkl–Laplace transform" with "*Needs:* §1.2 kernel bounds, holomorphic continuation and Jack binomial majorant; §2.1–2.1a"; 1.2 no longer needs Layer 2. The move left two pointers behind (C01 here).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.2a general-`z` `λ = 0` transform | `n = 1`; against Rösler 2020 Theorem 5.2 | `μ₀ = 0`, `d₁ = 1`: `∫x^(μ−1)e^(−zx)dx = Γ(μ)z^(−μ)`; source has `d_n(k)Γ_n(μ;k)D(z)^(−μ)`, hypotheses `Re μ>μ₀`, `z ∈ H_n(0)` | sound; README's `Γ_n` contains `d_n` |
| 1.2a proof route | source proof of Theorem 5.2 | shift `J(−x,z+1) = e^(−Σx)J(−x,z)`, Lemma 5.1 termwise, `1F0(μ;−z) = D(1+z)^(−μ)`, continuation in `z`; all four are in 1.2 or 2.1a | sound |
| 1.1b misprint note (Theorem 3.3, Case 2) | `η* = −η^R+p` | `η*_n = p−η₁`; count `#{ℓ>1: η_ℓ ≤ η₁} = n−j`; `−μ−p+(p−η₁−k(n−j))+k(n−1) = −(μ+η₁−k(j−1))`; printed `p+η₁` would give `−(μ−η₁−k(j−1))` | README right, source misprinted |
| 1.1b eigenvalue of `x_nD_n` | `A_n = x_nD_n + k(1−n)` | `x_nD_nE = (η̄_n + k(n−1))E`; source prints `n−1` once, `k(n−1)` in the next line | README right |
| Build order after the move | *Needs:* lines | 1.2: 1.1, 1.1a–1.1b; 2.1: 1.1a; 2.1a: 2.1; 1.2a: 1.2, 2.1–2.1a; 2.2: Layer 1 with 1.2a, 2.1–2.1a | no cycle |
| Opdam locator | printed page numbers | Definition 6.1 on 350; Proposition 6.7 on 351; proof ends on 352 | sound |

The rows for the statements the change does not touch stand as in the previous review, of `ce7bb65`.

- Source locators checked against the text: 5 (Rösler 2020 Lemma 5.1 and Theorem 5.2 with proof, Roesler2020 lines 650–726; Brennecken–Rösler proof of Theorem 3.3, Case 2, BrenneckenRoesler2022 lines 520–583; Opdam Definition 6.1 and Proposition 6.7, Opdam1993 lines 521–575).
- Seeded sample: of its eight targets the diff touches 1.1 (one sentence), 1.1a (spacing), 1.1b, 1.2, 1.2a, 2.1a, 2.2; each changed passage was read against its source or its section; 2.1 is unchanged.
- Library: `Suggested.lean` is unchanged since `ce7bb65`; elaboration gives three `sorry` warnings and nothing else; the eight signatures stand as compared before.
- Cross-roadmap citations resolved: SpecialFunctionsGamma §10.2, §10.3 (main); MacdonaldPolynomials §3 (open head, §3.1–3.2 present).
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; no file outside the folder is changed.
- Pull request text: the title and description read against the head; the closing paragraph states the Opdam correction and the new §1.2a, and the stated proof order agrees with the README; nothing contradicted.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, DAHAQuantumInvariants, SpecialFunctionsGamma; DAHAQuantumInvariants owns integrality of the `q,t` form `J_λ` and says the Jack `c_λP_λ` is a different object; nothing shared.

Source independence: changed passages only; 3 passages compared with 3 sources (Rösler 2020, Brennecken–Rösler, Opdam), none shared beyond formulas; the change adds a section inside Layer 1 and no layer, so the arrangement stands as compared before (largest share BrenneckenRoesler2022; independent).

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
