# Review of NeronModelsAndSemistableAbelianVarieties (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 10 changed lines since `49e29ba`, all on the *Needs:* lines of 3.6, 4.3, 6.11 and 6.15, which now name AbelianSchemesAndArithmeticModuli in front of the section ids they already cited (four of the five lines are `main`'s wording, the fifth is the *Needs:* line of this pull request's §6.15 in the same form). Every cited section exists and states what is used; no statement, hypothesis or Lean declaration changed. There is no finding, no small correction and no format note, and the small correction of the previous review is repaired. Nothing is left for a human to decide.

## Previous findings

- The previous report (of `49e29ba`) has no finding. Its small correction C01 — repaired: the description now says that #4628 is "on `main`, which is merged into this pull request" and lists #4629 as conflicting in two other READMEs; the head of #4629 (`ceea316`) no longer changes this folder.

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or other text | Result |
|---|---|---|---|---|
| 3.6 `Orthogonality` (its *Needs:* line changed) | split Tate curve, `ℓ ≠ p`, `g = 1` | `T_f = ℤ_ℓ(1)`, `T_t(A^∨) = ℤ_ℓ(1)`; ranks `1 + 1 = 2g`; `T/T_f = ℤ_ℓ` | annihilator of a saturated line under a perfect alternating rank-2 pairing is the line; `Hom(ℤ_ℓ(1), ℤ_ℓ(1)) = ℤ_ℓ` | holds |
| 3.6 `Orthogonality`, general ranks | abelian rank `a`, toric rank `t`; good reduction `t = 0` | `rk T_f = 2a + t`, `rk T_t = t`, sum `2a + 2t = 2g`; `t = 0`: `T_f = T`, annihilates `0` | A4.1 `AbelianTate.dualPairing`: `T_ℓ(A^∨) ≅ Hom(T_ℓ A, ℤ_ℓ(1))`, perfect, rank `2g` | holds; matches the first and fourth Checks |
| 3.6 `FiniteFlatOrthogonality` | split Tate curve in characteristic `p`, `m = p`; `m = 1` | `F_p = μ_p`, quotient `D(μ_p) = ℤ/p`; at `m = 1` all groups trivial | Layer A3 (A3.5): `e_n : A[n] × A^∨[n] → μ_n` perfect on group schemes; `μ_p(K̄)` is one point in characteristic `p` | holds; the point-group variant fails as the Check says |
| 6.11 semistable ordinary | purely toric fibre; good ordinary elliptic curve | `B = 0`, ordinary, zero `p`-divisible group; `E[p^∞]` étale height 1 of height 2 | A4.5 `connectedEtale` over a perfect field; A4.10 requires `A₀` ordinary over perfect `k`, Check "one parameter `q ∈ 1 + m_R`" | hypotheses cover the use |
| 6.15, first item (Weil pairing of `λ`) | `K ⊇ ℚ_p`, `N ≥ 1`, `N` even | `A[N] → X` finite étale since `N` is invertible on `X` | A3.2: `A[n]` finite étale where `n` is invertible; A3.7: `e_{λ,n}(x,y) = e_n(x, λy)`, alternating also for even `n` | covers the use |
| Headline theorems (`Suggested.lean`) | file unchanged since `49e29ba` | elaborates, `sorry` warnings at lines 68, 83, 112, 124 only | no declaration added, removed or restated | unchanged |

The rows of the previous review for untouched statements stand as in that review, of `49e29ba`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.6 | AbelianSchemesAndArithmeticModuli Layer A3 | yes, "Layer A3: Isogenies, finite-flat quotients, torsion and pairings" | yes: finite locally free `A[n]`, Cartier-dual kernels and Weil pairings (A3.2, A3.5) | unchanged words |
| 3.6 | AbelianSchemesAndArithmeticModuli §A4.1 | yes, "A4.1 The integral Tate module" | yes: `AbelianTate.dualPairing` into `ℤ_ℓ(1)`, `ℓ` invertible on the base | roadmap name added |
| 3.6 | ArithmeticGaloisRepresentations §§6.1–6.2 | yes, "6.1 The Tate module", "6.2 Weil pairing and determinant" | yes: the pairings of A3.5, A3.7, A4.1 transported to Galois representations | unchanged words |
| 3.6 | AbelianSchemesAndArithmeticModuli §A4.5 | yes, "A4.5 Barsotti–Tate groups" | yes: the levels `G_r` with exact sequences `0 → G_r → G_{r+s} → G_s → 0` | roadmap name added |
| 3.6 | SchemeAndStackFoundations §1.1 | yes, "1.1 Descent of quasi-coherent modules and of sheaves" | yes: flat descent | unchanged words |
| 4.3 | AbelianSchemesAndArithmeticModuli Layer A2 | yes, "Layer A2: Duality, polarizations and ample classes" | yes: the dual abelian scheme; biextension identities in A2.3 | unchanged words |
| 4.3 | AbelianSchemesAndArithmeticModuli Layer A3 | yes | yes: finite flat torsion and Cartier duality | roadmap name and "Layer" added |
| 4.3 | AbelianSchemesAndArithmeticModuli §A4.5 | yes | yes: `BarsottiTate.ofAbelian`, the tower `A[p^∞]` of height `2g` | roadmap name added |
| 4.3 | EtaleCohomologyFoundations §F.3a | yes, "F.3a Henselian traits, inertia and the tame character" | yes: henselian trait, inertia, tame character | unchanged words |
| 6.11 | AbelianSchemesAndArithmeticModuli §A4.5 | yes | yes: `BarsottiTate.connectedEtale` over a perfect field or complete henselian local base | unchanged words |
| 6.11 | AbelianSchemesAndArithmeticModuli §A4.10 | yes, "A4.10 Ordinary Serre–Tate coordinates" | yes: the ordinary case, extension of the étale by the multiplicative part | roadmap name added |
| 6.15 | AbelianSchemesAndArithmeticModuli §A3.2 | yes, "A3.2 Multiplication maps and prime-to-characteristic torsion density" | yes: `A[n]` finite étale where `n` is invertible | unchanged words |
| 6.15 | AbelianSchemesAndArithmeticModuli §A3.7 | yes, "A3.7 Polarized Weil pairings" | yes: `e_{λ,n}` with base-change compatibility | roadmap name added |
| 6.15 | AbelianSchemesAndArithmeticModuli §§A4.9–A4.10 | yes, "A4.9 The Serre–Tate equivalence with structures", A4.10 | yes: the coordinate `q` classifying `A[p^∞]`, with descent to perfect `k` | roadmap name added |

- Source locators checked against the text: none; the changed passages are four *Needs:* lines, which carry no source locator. The sampled 3.6 falls in them only by its *Needs:* line; its statement was recomputed above.
- Library declarations opened at the pin: none; no changed line names one and no Lean statement is touched.
- Cross-roadmap citations resolved: 14 (the table above), all on `main` (AbelianSchemesAndArithmeticModuli, ArithmeticGaloisRepresentations, SchemeAndStackFoundations and EtaleCohomologyFoundations are not changed by this pull request).
- The folder against `main`: 60 insertions and 2 deletions, README only, as at `49e29ba`; all 6 layers kept, no heading removed, one added (§6.15).
- Automatic checks: all passed; the note on the bare `import Mathlib` is not raised. Elaboration of `Suggested.lean`: `sorry` warnings only (lines 68, 83, 112, 124).
- Dependency check output: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull-request text: the table row "NeronModelsAndSemistableAbelianVarieties | §6.15", the AbelianSurfacesModularity bullet naming §6.15 for `gap:local-neighbourhoods`, and the line "`NeronModelsAndSemistableAbelianVarieties`: this pull request. Also changed by #5417" agree with this head; nothing in the description is contradicted by the change.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, FiniteFlatGroupsAndIntegralPadicHodgeTheory; nothing shared beyond what the earlier reviews record (AbelianSchemesAndArithmeticModuli owns the Weil pairings, Barsotti–Tate towers and Serre–Tate coordinates that the changed lines cite). No open pull request drops an id this README cites; #5417 changes this roadmap and merges cleanly with this head; the three ids listed as added twice to a supplier are in other folders of this pull request, none cited by this README.

Source independence: changed passages only. Four passages (the *Needs:* lines of 3.6, 4.3, 6.11 and 6.15) were compared with one text, the supplier's headings; they are lists of section ids and share nothing else. No layer is added, removed or reordered, so contents were not compared.

Research link: §6.15 supplies the local points at 2 and 3 used for the modularity of abelian surfaces (Boxer–Calegari–Gee–Pilloni 2025, as AbelianSurfacesModularity cites it), resting on Kisin's local constancy (1999, Theorem 5.1) and Serre–Tate coordinates (Katz 1981, Theorem 2.1, through A4.10). The line rests on this README and the consumer's README.

## Not verifiable

- Conrad, Theorem 5.5, pp. 18–20; Faltings–Chai II §2 and III Corollary 7.4; SGA 7 IX (9.6.1)–(9.6.2), cited at the sampled 3.6 in untouched text: not among the texts held for this roadmap (SGA 7 IX is settled as cited by its locator alone); not read in this round. The orthogonality was recomputed directly instead.
- Kisin, *Local constancy in p-adic families of Galois representations*, Math. Z. 230 (1999), Theorem 5.1, at 6.15: paywalled and settled as cited by its locator alone; not read.

## Source issues

- none

## For the human reviewers

- none
