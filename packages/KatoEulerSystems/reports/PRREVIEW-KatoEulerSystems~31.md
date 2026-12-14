# Review of KatoEulerSystems (pull request #5277 at 5a55bde)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 72 changed lines since `0d4c554`. The change adds §4.10 (the local cohomology of the critical twists `V_λ(f)(r)` at p, Kato Proposition 14.12), cites it from the proof and the *Needs:* line of 7.9, and adds one sentence each to the layer's Dependencies, the downstream consumers, the Scope and the PadicHodgeRegulators contract; the statement, its proof, its four Checks, every supplier citation and the source locator were checked, and the pull request's text was read against this head. There are no findings and no small corrections; one format note, not blocking. Nothing is left for a human to decide.

## N01 — In 4.10 "weights" means Frobenius weights, while the cited PadicHodgeRegulators §0.1 uses "weight" for the Hodge–Tate weight

In the proof of 4.10 (line 1874), "lowers the weights by `2r` … (`PadicHodgeRegulators` §0.1)" would read unambiguously as "lowers the Frobenius weights by `2r`", since §0.1 there says that its filtration definition of weight gives `ℚ_p(1)` weight `+1`. Carried from the earlier reviews; the sentence is unchanged.

## Previous findings

The previous review (of `3d2f4bb`) had no findings and no small corrections, and two format notes.

- N01 (the word "weights" in 4.10) — not repaired: "The twist by r shifts the degrees by `−r` and lowers the weights by `2r`" stands at line 1874; written again above.
- N02 (ModularCurves sections cited under two labels) — repaired: no citation by the former labels 2A, 2E or 5B remains in the README; the text of 4.7 now reads "through the Weil pairing (`ModularCurves` §2.5)".

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 4.10, `H⁰(ℚ_p, V_λ(f)(r)) = 0` for `1 ≤ r ≤ k−1` | Hodge–Tate degrees; `N = 0` and `N ≠ 0` at `r = k−1`; `k = 2` | degrees of `V(r)`: `−r`, `k−1−r`, zero only at `r = k−1`; weights there `(k−1)−2(k−1) = −(k−1)` and `(k−2)−2(k−1) = −k`, neither 0 for `k ≥ 2` | holds; both steps of the proof are needed |
| 4.10, `H² = 0` | dual `Hom_E(V,E)(1)` | `V(f)^*(1−r) = V(f*)(k−1)(1−r) = V(f*)(k−r)`; `1 ≤ k−r ≤ k−1`, so the `H⁰` step applies to `f*` | holds |
| 4.10, `dim_E H¹ = 2`, `dim_E H¹_f = 1` | formulas of PadicHodgeRegulators §1.5 with `K = ℚ_p`, `dim_(ℚ_p) V = 2d`, `d = [E:ℚ_p]` | `dim H¹ = 2d + 0 + 0`; `Fil⁰D_dR(V) = F^rD`, a line for `1 ≤ r ≤ k−1` (3.1), so `dim H¹_f = 2d − d + 0 = d` | 2 and 1 over E, as stated |
| 4.10 against Kato Proposition 14.12 | locator | printed pp. 241–242: `1 ≤ r ≤ k−1`, p under λ, dimensions 2 and 1, `H^q = 0` for `q ≠ 1`; no hypothesis on λ | supports the statement; the README's proof is a different route from Kato's (which passes through 12.5(3)) |
| 4.10 Check 1 (`k = 2`, elliptic curve) | `V_λ(f) = V_pE(−1)` | `V_λ(f)(1) = V_pE`; `E(ℚ_p) ⊗ ℚ_p` of dimension 1; `2 − 1 = 1` | true |
| 4.10 Check 2 (range of r is sharp) | split multiplicative E, `r = 0` and `r = 2` | `0 → ℚ_p → V_pE(−1) → ℚ_p(−1) → 0`, so `H⁰ ≠ 0` at `r = 0`; dual of `V_pE(1)` twisted by 1 is `V_pE(−1)`, so `H² ≠ 0` at `r = 2` | true; negative control |
| 4.10 Check 3 (weights needed at `r = k−1`) | same curve | `V_pE` has degree 0 and trivial quotient; `ker N` on `D_st` is `D(ℚ_p(1))`, `φ = p^(−1)`, weight `−2 = −k` | true; the Hodge–Tate argument alone would not exclude an invariant |
| 4.10 Check 4 (`κ^(−1)` against `κ^(−2)χ`) | χ of finite order | equality forces `κ = χ`; κ has image `ℤ_p^×`, infinite | true; agrees with the sentence of 7.9 on the local term of 7.2 |
| 7.9, proof sentence now citing 4.10 | `r ≤ k/2`, `K = ℚ` | quotient `H¹/H¹_f` of dimension `2 − 1 = 1`; z nonzero there by 5.3; Kato 14.13, pp. 242–243, uses 14.12(1)(2) the same way | consistent with 4.10 |
| 7.9, Kato Theorem 14.2 (seeded sample, affected section) | locator | printed p. 235: K finite abelian; (1) `1 ≤ r ≤ k−1`, `r ≠ k/2`; (2) k even, `L(f,χ,k/2) ≠ 0`, χ-part finite | supports the statement |
| Scope sentence on `A_f(ℚ)` | EllipticCurveModularityPartII §6.0e at this head | "coefficient field `K_f` of arbitrary degree d", "covers CM and non-CM factors" | the added clause is what §6.0e states |
| Consumer sentence on CMRankZeroConverse | its §§1.2, 1.4 on `main` | §1.2 *Needs:* names the central local-dimension statement of this roadmap; §1.4 uses the quotient of dimension `2 − 1 = 1`; central twist `k/2 ∈ [1, k−1]` for even `k ≥ 2` | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.10 | AutomorphicGaloisRepresentations §1.5 | yes | yes: the cohomological rank-two realization with polynomial `X² − a_pX + ψ(p)p^(k−1)` and its dual | "Rank-two newform realisation" |
| 4.10 | AutomorphicGaloisRepresentations §4.5 | yes | yes: for classical `k ≥ 2`, at every `λ ∣ p`, the potentially semistable realization and its full Weil–Deligne parameter | "Geometric coefficient-prime comparison" |
| 4.10 | AutomorphicGaloisRepresentations §7.2 | yes | yes: purity including `D_pst` at the coefficient prime; `N = 0` weight `w+1`, `N ≠ 0` kernel `w` and cokernel `w+2` (`w = k−2`) | "Purity of the entire family" |
| 4.10 | PadicHodgeRegulators §0.1 | yes | yes: the twist by r sends `Fil^j` to `Fil^(j+r)` and φ to `p^(−r)φ` | |
| 4.10 | PadicHodgeRegulators §1.1 | yes | yes: `H¹_e ⊆ H¹_f ⊆ H¹_g` on a general base | |
| 4.10 | PadicHodgeRegulators §1.5 | yes | yes: for `K/ℚ_p` finite and V de Rham, `dim H¹_f = dim D_dR/Fil⁰ + dim H⁰` and the Euler-characteristic formula for `dim H¹` | |
| 4.10 | ArithmeticGaloisDuality §D7.4 | yes | yes: the local invariant map and derived local Tate duality at a nonarchimedean place | "Derived local duality" |
| 7.9 | SelmerIwasawaCohomology §§2.12a, 2.19–2.20, 4.9, 4.26 | yes | yes, as on `main`; headings present at this head, citations unchanged by the diff | the diff adds only `4.10` to this line |
| 7.9 | AutomorphicGaloisRepresentations §6.1 | yes | yes, as on `main` | "Weight-two Tate-module decomposition" |
| 7.9 | ModularCurvesPartII §16.2 | yes | yes, as on `main` | "The modular abelian variety `A_f`" |
| 7.9 | EllipticCurveModularity R29.4–R29.6 | yes | yes, as on `main` | |
| 7.9 | HeightsRationalPointsAndObstructions §1.7 | yes | yes, as on `main` | "Mordell–Weil" |
| 7.9 | ModularForms Layers 7 and 9 | yes | yes, as on `main` | |

- Source locators checked against the text: 5 (Kato2004 Proposition 14.12 at Kato2004 lines 4832–4849, printed pp. 241–242; (14.10.1) and (14.10.5) at lines 4793 and 4810–4813, printed pp. 240–241; 14.13 at lines 4850–4896, pp. 242–243; Theorem 14.2 at lines 4590–4599, p. 235).
- Seeded sample: 7.9 is the one sampled target in an affected passage and was checked; 3.1, which 4.10 cites for the line `S(f) ⊗_F E`, was read and states the three-branch filtration used. The other thirteen targets neither lie in nor cite the changed lines.
- Cross-roadmap citations resolved at this head: 13 rows above, and the two consumer citations (CMRankZeroConverse §§1.2, 1.4; EllipticCurveModularityPartII §6.0e).
- Record: against the merge base no layer or item of this README is removed or retitled; one heading is added (4.10), under an id no heading or citation of the README used (4.8 and 4.9 occur as section numbers of suppliers). `Suggested.lean` is unchanged by the pull request. No file outside the pull request's own folders changes against `main` (24 READMEs and 5 Lean files at this head).
- Title and description against this head: the sentences on this folder (the new §4.10 cited from §7.9, the Scope clause on §6.0e, CMRankZeroConverse keeping its token, the two declarations left on this roadmap) agree with the head. The description counts six changed Lean files and says ArithmeticKTheoryPartII no longer states its CM ideal-product theorem; at the head read here five Lean files change and that file is as on `main`: the description is written for a later head of the pull request than `5a55bde`, and the sentence concerns another folder.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 139 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: only `declaration uses sorry`, at lines 52 and 77; the three elaborated signatures agree with 7.3 and 7.9 as in the earlier reviews.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; nothing shared. The two other open pull requests that change this roadmap merge cleanly with this head.

Source independence: 5 passages compared with 1 source (changed passages only: the statement and the proof of 4.10 and the changed sentence of 7.9 beside Kato2004 Proposition 14.12 and 14.13; the Scope and contract sentences have no counterpart), none shared, and the proof of 4.10 follows a different route from the source's; largest share Kato2004, the large majority of the README's locators. Contents not compared: the diff adds, removes and reorders no layer.

Research link: 4.10 is the local input (Kato 2004, Proposition 14.12) to the finiteness of Bloch–Kato Selmer groups of modular forms over abelian fields in 7.9 (Kato 2004, Theorem 14.2); CMRankZeroConverse uses it toward the rank-zero p-converse of Burungale–Tian (2025), cited in this README. Rests on the README and Kato2004 §14.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
