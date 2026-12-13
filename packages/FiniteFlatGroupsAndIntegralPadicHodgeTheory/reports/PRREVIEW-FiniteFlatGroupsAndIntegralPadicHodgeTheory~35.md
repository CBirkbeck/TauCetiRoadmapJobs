# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #5289 at 4afc439)

**Verdict:** accepted

**Summary.** An incremental re-review of the 50 lines changed since `aa3a6a0`: accepted, with no finding. The change is the merge of `main`, which rewrites 25 citations of ModularCurves in `*Needs:*` lines from the former lettered labels to the ids its headings now carry (0B → 0.2, 0C → 0.3, 0D → 0.4, 0E → 0.5, 2B → 2.2, 7E → 7.1); each new id exists in ModularCurves at this head and states what the citing section uses, and no statement changes. No small correction; three format notes (two carried, one new), none blocking; nothing is left for a human to decide.

## N01 — Several Checks of the new units cite sections their `*Needs:*` lines do not list

Untouched since the previous review. In §R07.4.42, §R07.1.26 and ProfiniteCohomology Layer 9; in §R07.6.12, §§R07.1.34 and R07.6.1; in §R07.3.22, §§R07.5.6, R07.3.18 and R07.3.20; in §R07.3.20, §§R07.3.9 and R07.1.26; in §R07.5.17, PadicLocalLanglandsForGL2Qp §§2.6–2.7. Add them, or mark them as used by the Checks only.

## N02 — Untouched text: the library-contract headings name older pins

`### From Mathlib (pinned at 1b1ccf4)` and `### From Tau Ceti (pinned at 2fd255d)` (lines 9308, 9333) name older revisions than the repository's pins (`9a422c5`, `f98bd9c`), while the entry this pull request adds under the second states `f98bd9c` (line 9375). Update the headings or drop the pins from them. The description says that this is so.

## N03 — ModularCurves is now cited by two numberings, sometimes in one line

The merge rewrote 25 `*Needs:*` lines to the new ids but left the former labels beside them and in the prose: "Layers 0.4 … and `0E`" (§R07.1.2, line 302), "Layers 0.2 and `0E`" (§R07.1.6, line 518), "Layers 0.2 and `0D`" (§R07.1.23, line 1512), "Layers 0.3, 0.10 and `7E`" (§R07.1.9, line 650), and some forty further lines that mention Layers 0B–0E, 2A, 2B and 7E in proof sketches, the scope section and the supplier contracts (for example lines 2320, 2666, 8987, 9173, 9392). Every one still resolves through the table "Labels used by other roadmaps" of ModularCurves, and `main` has the same mixture, so nothing is broken; a later pass could write 0.5, 0.4 and 7.1 or 7.3 throughout.

## Previous findings

The previous review, of `aa3a6a0`, raised no finding (no R-numbered point) and no small correction. Its format notes at this head:

- N01 — not repaired: the `*Needs:*` lines of the new units are unchanged; carried as N01.
- N02 — not repaired: both headings unchanged; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.1.23, simple finite flat groups over a Dedekind base (its `*Needs:*` now cites ModularCurves Layer 0.2 for order-annihilation) | constant `ℤ/p²`; `μ_p` over `ℤ_p`; `ℤ/2 × ℤ/3` over `ℤ[1/6]` | `ℤ/p²`: rank `p²`, `p·G ≅ ℤ/p` stable, proper, nonzero: not simple. `μ_p`: `G(K̄)` of order `p`, an `𝔽_p`-line, killed by `p`. `ℤ/6`: `2·G = ℤ/3 ≠ 0`: not simple | holds; Layer 0.2 states "rank `N` is killed by `N`" (its last paragraph) | none |

The rows for the untouched statements stand as in the previous review, of `aa3a6a0`.

Supplier citations of the changed sections (each of the 25 changed lines is a `*Needs:*` line; one row for every roadmap each of those lines cites, the unchanged citations included; the seven suppliers read at this head, where each README is `main`'s):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §R07.1.2 | EtaleCohomologyFoundations §F.0.2 | yes, "F.0.2 Finite étale Galois categories and the étale fundamental groupoid" | yes: `FiniteEtaleScheme X` as a Galois category for connected `X`, with geometric fibre functors | unchanged by the diff |
| §R07.1.2 | ModularCurves Layers 0.4 and `0E` | yes, "0.4 Finite étale schemes and Galois actions"; "0.5 Effective descent and spreading out" | yes: the finite étale / Galois-set dictionary; effective faithfully flat descent with cocycle and uniqueness | was 0D; `0E` kept (= 0.5) |
| §R07.1.4 | ModularCurves Layer 0.2 | yes, "0.2 Finite locally free group schemes and Cartier duality" | yes: the carrier, kernels, Cartier duality with base change, rank `N` killed by `N` | was 0B |
| §R07.1.4 | SchemeAndStackFoundations §4.1 | yes, "4.1 Thickenings, formally smooth and étale morphisms, the lifting criterion, torsors of lifts" | yes: thickenings and the infinitesimal lifting criterion for formally smooth and étale morphisms | unchanged by the diff |
| §R07.1.5 | AbelianSchemesAndArithmeticModuli §A4.5 | yes, "A4.5 Barsotti–Tate groups" | yes: the carrier `BarsottiTate S p h` with truncation, dual and base change | unchanged by the diff |
| §R07.1.5 | ModularCurves Layers 0.3 and 0.10 | yes, "0.3 Finite quotients and torsors", "0.10 Quotients by finite locally free subgroups" | yes: quotient by a closed finite locally free subgroup, fppf exactness, representability | 0.3 was 0C |
| §R07.1.6 | AbelianSchemesAndArithmeticModuli §A4.5 | yes, "A4.5 Barsotti–Tate groups" | yes: the carrier `BarsottiTate S p h` with truncation, dual and base change | unchanged by the diff |
| §R07.1.6 | ModularCurves Layers 0.2 and `0E` | yes, "0.2 Finite locally free group schemes and Cartier duality"; "0.5 Effective descent and spreading out" | yes: the carrier, kernels, Cartier duality with base change, rank `N` killed by `N`; effective faithfully flat descent with cocycle and uniqueness | was 0B; `0E` kept (= 0.5) |
| §R07.1.7 | ModularCurves Layer 0.2 | yes, "0.2 Finite locally free group schemes and Cartier duality" | yes: the carrier, kernels, Cartier duality with base change, rank `N` killed by `N` | was 0B |
| §R07.1.9 | AbelianSchemesAndArithmeticModuli §A4.5 | yes, "A4.5 Barsotti–Tate groups" | yes: `BarsottiTate.connectedEtale` over a perfect field or a complete henselian local base, levelwise | unchanged by the diff |
| §R07.1.9 | ModularCurves Layers 0.3, 0.10 and `7E` | yes, "0.3 Finite quotients and torsors", "0.10 Quotients by finite locally free subgroups"; "7.1 The `p`-divisible group, the connected–étale sequence, and Frobenius" | yes: quotient by a closed finite locally free subgroup, fppf exactness, representability; the finite-level connected–étale sequence (PD-2) | 0.3 was 0C; `7E` kept (= 7.1 and 7.3) |
| §R07.1.10 | AbelianSchemesAndArithmeticModuli §A4.5a | yes, "A4.5a Truncated Barsotti–Tate groups" | yes: the carrier `TruncatedBT S p n`, height, restriction, Cartier dual, base change | unchanged by the diff |
| §R07.1.10 | ModularCurves Layers 0.2, 0.3 and 0.10 | yes, "0.2 Finite locally free group schemes and Cartier duality"; "0.3 Finite quotients and torsors", "0.10 Quotients by finite locally free subgroups" | yes: the carrier, kernels, Cartier duality with base change, rank `N` killed by `N`; quotient by a closed finite locally free subgroup, fppf exactness, representability | was 0B, 0C |
| §R07.1.11 | AbelianSchemesAndArithmeticModuli §A4.5a | yes, "A4.5a Truncated Barsotti–Tate groups" | yes: the carrier `TruncatedBT S p n`, height, restriction, Cartier dual, base change | unchanged by the diff |
| §R07.1.11 | DerivedModuleAlgebra §0.4 | yes, "0.4 The full cotangent complex" | yes: `L_(B/A)` in `D(B)` with all negative cohomology and base-change maps | unchanged by the diff |
| §R07.1.11 | ModularCurves Layer 0.2 | yes, "0.2 Finite locally free group schemes and Cartier duality" | yes: the carrier, kernels, Cartier duality with base change, rank `N` killed by `N` | was 0B |
| §R07.1.20 | ModularCurves Layers 0.3 and 0.10 | yes, "0.3 Finite quotients and torsors", "0.10 Quotients by finite locally free subgroups" | yes: quotient by a closed finite locally free subgroup, fppf exactness, representability | 0.3 was 0C |
| §R07.1.20a | ModularCurves Layers 0.3 and 0.10 | yes, "0.3 Finite quotients and torsors", "0.10 Quotients by finite locally free subgroups" | yes: quotient by a closed finite locally free subgroup, fppf exactness, representability | 0.3 was 0C |
| §R07.1.21 | ModularCurves Layers 2.2 and `7E` | yes, "2.2 Isogenies and quotients"; "7.1 The `p`-divisible group, the connected–étale sequence, and Frobenius" | yes: the quotient of an elliptic curve by a finite locally free subgroup; the finite-level connected–étale sequence (PD-2) | was 2B; `7E` kept (= 7.1 and 7.3) |
| §R07.1.23 | ModularCurves Layers 0.2 and `0D` | yes, "0.2 Finite locally free group schemes and Cartier duality"; "0.4 Finite étale schemes and Galois actions" | yes: the carrier, kernels, Cartier duality with base change, rank `N` killed by `N`; the finite étale / Galois-set dictionary | was 0B; `0D` kept (= 0.4) |
| §R07.1.27 | ModularCurves Layer 0.2 | yes, "0.2 Finite locally free group schemes and Cartier duality" | yes: the carrier, kernels, Cartier duality with base change, rank `N` killed by `N` | was 0B |
| §R07.1.28 | ModularCurves Layer 0.5 | yes, "0.5 Effective descent and spreading out" | yes: effective faithfully flat descent with cocycle and uniqueness | was 0E |
| §R07.1.35 | ClassFieldTheory Layers 7 and `11` | yes, "Layer 7: the absolute local Artin map, its normalizations, and conductors", "Layer 11: the global class formation and global Artin reciprocity" | yes: the local and global Artin maps | unchanged by the diff |
| §R07.1.35 | ModularCurves Layer 0.5 | yes, "0.5 Effective descent and spreading out" | yes: effective faithfully flat descent with cocycle and uniqueness | was 0E |
| §R07.1.37 | ModularCurves Layer 0.2 | yes, "0.2 Finite locally free group schemes and Cartier duality" | yes: the carrier, kernels, Cartier duality with base change, rank `N` killed by `N` | was 0B |
| §R07.1.41 | ModularCurves Layer 0.5 | yes, "0.5 Effective descent and spreading out" | yes: effective faithfully flat descent with cocycle and uniqueness | was 0E |
| §R07.G1 | ModularCurves Layers 0.3–0.5 and 0.10 | yes, "0.3 Finite quotients and torsors", "0.10 Quotients by finite locally free subgroups"; "0.4 Finite étale schemes and Galois actions"; "0.5 Effective descent and spreading out" | yes: quotient by a closed finite locally free subgroup, fppf exactness, representability; the finite étale / Galois-set dictionary; effective faithfully flat descent with cocycle and uniqueness | was 0C–0E, the same three sections |
| §R07.G1 | SchemeAndStackFoundations §1.2 | yes, "1.2 Fppf descent of quasi-finite morphisms" | yes: `quasiFiniteDescent` for separated locally quasi-finite morphisms along an fppf covering | unchanged by the diff |
| §R07.G2 | ModularCurves Layer 7.1 | yes, "7.1 The `p`-divisible group, the connected–étale sequence, and Frobenius" | yes: the finite-level connected–étale sequence (PD-2) | was 7E, which splits into 7.1 and 7.3; 7.1 is the right half |
| §R07.G8 | ModularCurves Layers 0.2–0.3 and 0.10 | yes, "0.2 Finite locally free group schemes and Cartier duality"; "0.3 Finite quotients and torsors", "0.10 Quotients by finite locally free subgroups" | yes: the carrier, kernels, Cartier duality with base change, rank `N` killed by `N`; quotient by a closed finite locally free subgroup, fppf exactness, representability | was 0B–0C |
| §R07.5.6a | ArithmeticGaloisRepresentations §1.4 | yes, "1.4 Discrete coefficients and finite image" | yes: a continuous representation on a discrete finite module factors through a finite Galois quotient | unchanged by the diff |
| §R07.5.6a | ModularCurves Layer 0.5 | yes, "0.5 Effective descent and spreading out" | yes: effective faithfully flat descent with cocycle and uniqueness | was 0E |
| §R07.5.7 | ModularCurves Layer 0.5 | yes, "0.5 Effective descent and spreading out" | yes: effective faithfully flat descent with cocycle and uniqueness | was 0E |
| §R07.6.6 | DerivedModuleAlgebra §0.4 | yes, "0.4 The full cotangent complex" | yes: `L_(B/A)` in `D(B)` with all negative cohomology and base-change maps | unchanged by the diff |
| §R07.6.6 | DerivedModuleAlgebra §0.8 | yes, "0.8 The cotangent transitivity triangle" | yes: the distinguished triangle of `A → B → C` with its two transitivity maps | unchanged by the diff |
| §R07.6.6 | ModularCurves Layer 0.2 | yes, "0.2 Finite locally free group schemes and Cartier duality" | yes: the carrier, kernels, Cartier duality with base change, rank `N` killed by `N` | was 0B |
| §R07.6.7 | ModularCurves Layers 0.3 and 0.10 | yes, "0.3 Finite quotients and torsors", "0.10 Quotients by finite locally free subgroups" | yes: quotient by a closed finite locally free subgroup, fppf exactness, representability | 0.3 was 0C |
| §R07.6.8 | ModularCurves Layer 0.5 | yes, "0.5 Effective descent and spreading out" | yes: effective faithfully flat descent with cocycle and uniqueness | was 0E |

- Source locators read against the text: none new; the diff changes no statement, proof sketch or locator.
- Library declarations opened: none; pins read from `lake-manifest.json` (Tau Ceti `f98bd9c`, Mathlib `9a422c5`), unchanged since the previous review.
- Cross-roadmap citations resolved: the 25 changed citations above, against the headings of ModularCurves and its table of former labels (0B → 0.2, 0C → 0.3, 0D → 0.4, 0E → 0.5, 2B → 2.2, 7E → 7.1 and 7.3); the six consumers' citations of §§R07.3.20, R07.4.41–R07.4.43, R07.5.16, R07.6.12 still stand at this head.
- Dependency check: `depcheck: 34 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`). Elaboration of `Suggested.lean`, unchanged since `aa3a6a0`: no error, 7 warnings, all `sorry`. No statement touched, so no one-tactic probe.
- Seeded sample: none of the 15 targets' statements lies in a changed passage; in two of them (R07.G1, R07.G2) and in R07.G8 only the `*Needs:*` line changed, checked in the table above. Not re-read against the sources.
- The pull request's text against the head. Against the new merge base `66d1f26`: 29 files (24 READMEs, 5 `Suggested.lean`, the five the description names); nothing changes outside the 24 folders; this folder differs from `main` by 508 insertions and 7 deletions, 11 headings added, none removed, no conflict marker. Gap tokens at the merge base and absent at the head: 54 in 14 consumers (7+1+1+8+6+2+8+4+2+3+3+3+5+1), as the title says; the bullets give 35 + 2 + 4 + 6 + 4 + 1 + 2 = 54; the table of declarations not closed names 17, as its lead sentence says. The description says that the tree-wide rewriting of citations is on `main` and that `main` is merged in, which is this round's whole change to the folder; its row of new units, the two notes on §R07.4.15 and the note on the older pins describe the folder at this head. The pull request's branch has moved past this head since; what it adds there was not read.
- Record: 7 layers at the merge base, none removed or retitled; 0 headings removed, 11 added; no Lean declaration removed or restated.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicDifferentialEquationsAndRigidCohomology; nothing shared beyond what the earlier reviews record (PrismaticCohomologyPartII owns the Breuil–Kisin twist, PadicLocalLanglandsForGL2Qp the `ℚ_p` classification; both cited). No open pull request drops an id this README cites; the one other open pull request that changes this folder merges cleanly with this one. AlgebraicModuliForArithmeticGeometry §7.10.3 is added by three open pull requests (the second to merge renumbers its addition and its citations); the description says so.

Source independence: changed passages only. 25 changed lines compared with 0 sources: each is a list of section ids of another roadmap, with no prose taken from a source; none shared. Largest share and contents not compared again, since no layer is added, removed or reordered.

Research link: the README places the roadmap in finite flat group schemes and integral `p`-adic Hodge theory (Raynaud 1974, Fontaine–Laffaille 1982, Fontaine 1985, Kisin 2006). The new units are inputs used by Newton–Thorne 2021, Le–Le Hung–Levin–Morra 2023, Barthel–Livné 1994 and Schröer 2021. Rests on the README and the texts read.

## Not verifiable

- Barthel–Livné, Duke Math. J. 75 (1994) and J. Number Theory 55 (1995): both paywalled and not read; Proposition 18 is checked only through Paškūnas, Hu, Breuil–Paškūnas and Colmez–Dospinescu–Nizioł (as in the previous reviews).
- LLHLM23 Lemma 7.2.10(1): its proof refers to LLHLM18, Lemma 3.11, not read (as in the previous reviews).
- Kisin 2006: recorded as uncertified.
- The 15 seeded sample targets: statements untouched, not re-read against their sources.
- The description's statements about the mathematics of the other 23 folders: left to the reviews of those folders.

## Source issues

- none

## For the human reviewers

- none
