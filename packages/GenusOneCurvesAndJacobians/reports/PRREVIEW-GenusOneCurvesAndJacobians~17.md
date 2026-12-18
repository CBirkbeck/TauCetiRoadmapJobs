# Review of GenusOneCurvesAndJacobians (pull request #7157 at 685010f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 483 changed lines since `84200f8`. I checked that this head repairs both findings of the previous review (the n = 5 stabilizer is now a double cover of the theta group, and the group scheme `E[n]` is cited to suppliers that state it), and reread the new §§1.7, 3.6 and 4.5, the rewritten parts of §§1.1, 1.3, 1.6, 3.4, 3.5, 4.3–4.4 and 7.3, their supplier citations and the two declarations removed from `Suggested.lean`. Every polynomial identity and numerical Check I recomputed holds, and no finding remains: accepted, with one format note on untouched text, not blocking. Nothing is left for a human to decide.

## N01 — Untouched text: README.md, Convention 8 (line 150), still says "For non-singular Φ"

§1.5 takes models whose curve is smooth of genus one. The two agree by §1.3, but "for Φ whose curve is smooth of genus one" would let §1.5 rest on its own *Needs:* line. This is for a separate pull request.

## Verified sound

Previous review (at `ef6514f`), finding by finding:

- R01 (for n = 5, `S_Φ` is not the theta group): repaired. §3.6 now reads "For n = 5, `Z_5` acts by `t ↦ t⁻²I₅`, so the kernel is `{[±I₅, I₅]} ≅ μ₂` … `S_Φ` is a double cover of `G(L)` and not isomorphic to it as a central extension", the summary says "the theta group of the hyperplane class for n ≤ 4 and a double cover of it for n = 5", a Check pins `[−I₅, I₅]`, and [Fi5I], (6) and Lemma 5.3, is cited.
- R02 (`E[n]` as a group scheme cited to EllipticCurves Layer 2): repaired. The *Needs:* line of §3.6 cites Tau Ceti `TauCeti.AlgebraicGeometry.EllipticCurveGeom.torsion` and AbelianSchemesAndArithmeticModuli §§A0.1, A3.2; EllipticCurves Layer 2 is cited as "`E[N]` as a group of points"; `Aut(E, O)` is defined as the finite étale group scheme `μ₂`, `μ₄` or `μ₆` of the `β_u`.
- C01 ([BH] entry): repaired, entry added with arXiv v1 pagination and the journal reference. C02 (`β₂` of convention 6): repaired. C03 (list of sections ArithmeticStatisticsPartII consumes): repaired; it equals that roadmap's Dependencies line at this head. C04 (description): repaired; the description names the new suppliers and the statements added to §§1.1, 1.3, 1.6.
- N01 (two locators): repaired ("[CF], proof of Lemma 3, p. 3"; "Lemma 1.8 and its proof, pp. 7–8"). N02 ("two send" → "to send"): repaired. N03 (Convention 8): not repaired, untouched text; N01 above.

| Statement | Instances | README side | Computed | Result |
|---|---|---|---|---|
| §1.1 `Z_n` acts trivially, det 1 | n = 2, 3, 4, 5 | trivial, det 1 | n=5: `(t⁵)²·t⁻¹⁰ = 1`; n=4: `t⁻⁴t⁴ = 1`; n=3: `t⁻³t³`; n=2: `t⁻²t²` | agrees |
| §1.1 kernel over a field is `Z_n` | n = 3 over 𝔽₂ and 𝔽₄; `[−1, 0, I₂]` | kernel `Z_n` | 𝔽₂: M = I; 𝔽₄: `diag(ω_i)` with `ω_i²ω_j = 1` forces scalar ω, μ = ω⁻³ = 1; `[−1,0,I₂]` moves P | agrees |
| §1.1 Check, twisted transform | `diag(2,1) ⋆ (x⁴ − y⁴)` | `4x⁴ − y⁴/4` | `4x⁴ − y⁴/4` | agrees |
| §1.3 ternary `c₄`, `c₆` | generic cubic, symbolic; one random integer cubic at four `(λ, μ)` | 25, 103 terms; coefficients −216, 144, 1; 5832, −3888, −1 | 25 and 103 integral terms, same six coefficients; pencil identity holds with `(c₄, c₆) = (27193, −2175533)` | agrees |
| §1.3 weights for every 3 × 3 matrix | random integer M with det 0, 1, 2 | `det⁴`, `det⁶` | both hold at det 0, 1 and 2 | agrees |
| §1.3 Checks | `y²z−x³−5xz²−7z³`; `y²z−x³+xz²`; Fermat; `xyz` | `−48A`, `−864B`; 48; (0, 5832), Δ = −19683; (1, −1) | (−240, −6048); (48, 0); (0, 5832), −19683; (1, −1) | agrees |
| §1.6 projection quartic | generic U with b = 0 | `U = f₁y² − f₂y − f₃`, `I(F_U) = c₄`, `J(F_U) = 2c₆` | all three hold as polynomial identities | agrees |
| §1.6 Checks | A = −7, B = 10; `2(3, 5)` on `y² = x³ − 2` | 336, −17280; v primitive | 336, −17280; `x(2P) = 129/100`, `y = −383/1000` on the curve, gcd 1 | agrees |
| §1.7 covariance, Hessian, syzygy | symbolic in a..e, x, y, γ | `det⁻²`, `det⁻³` for ⋆ | `g₄(γ·g) = det²·g₄∘γ`, `g₆(γ·g) = det³·g₆∘γ`; Hessian relation and syzygy exact | agrees |
| §1.7 `Res(g, g₆) = Δ³` | 25 random integer quartics | `Δ³` | Sylvester determinant equals `((4I³ − J²)/27)³` at all 25 | agrees; CF line 109 gives `Δ_CF³/3⁹` |
| §1.7 Checks | `x³y`; `x⁴ − y⁴`; `x³y − xy³` | `3x⁴`, `x⁶`; `48x²y²`; values 1, 1, −8, −8, Δ = 4 | `3x⁴`, `x⁶`; `48x²y²`, I = −12, J = 0; 1, 1, −8, −8, Δ = 4 | agrees |
| §3.4 Check, quartic of P | `a = 1, c = −ξ/6, d = −η/27, e = (36I − ξ²)/432` | `g₄(1,0) = 4ξ/3`, `g₆(1,0) = −8η/27` | `4ξ/3`, `−8η/27`; `I(g) = I`; `J(g) = (ξ³ − 27Iξ − η²)/27 = J` | agrees |
| §3.5 Check | `y² = x³ − 43x + 42`, P = (−3, 12) | `(I, J) = (43/27, −42/27)`, `P ∉ 2E(ℚ)` | 144 = 144; roots −7, 1, 6; `x(P) − 1 = −4` | agrees |
| §3.6 theta group, n ≤ 4 and n = 5 | scalar action of `Z_n` on `H⁰(C, H)`; commutator of lifts for n = 5 | iso for n ≤ 4; kernel μ₂, squared pairing for n = 5 | `t ↦ t` injective for n ≤ 4; n = 5: `t⁻² = e`, `t ∈ μ₅`, so `t = e²`; `e² ≠ e^{±1}` on μ₅ | agrees ([Fi5I] lines 288, 506–520) |
| §3.6 `Aut(E, O)` as `μ₂`, `μ₄`, `μ₆` | `c₄c₆ ≠ 0`; `c₆ = 0`; `c₄ = 0`; char not 2, 3 | μ₂, μ₄, μ₆, étale | `u⁴ = u⁶ = 1` gives `u² = 1`; `u⁴ = 1`; `u⁶ = 1`; orders prime to the characteristic | agrees |
| §3.6 Checks | j ≠ 0, 1728; Fermat cubic; `[−I₅, I₅]` | `2n²`; `[1, ζ₃I₃] ∈ Z_3`; det 1 | 8, 18, 32, 50; commutator `ζ₃^{±1}I`, `t⁻³ = 1`; `((−1)⁵)²·1 = 1` | agrees |
| §4.5 soluble and Selmer classes | Lind's quartic; n odd over ℝ; char 5 with n ≤ 4 | I = −816, J = 0; `E(ℝ)/nE(ℝ) = 0`; last item needs char ≠ 5 | (−816, 0); `E(ℝ) ≅ S¹` or `S¹ × ℤ/2`, n-divisible; `char ∤ 6n` allows 5 for n ≤ 4, so the extra hypothesis is needed | agrees |
| §7.3 Check, level at 2 | `c₄(0, g) = 2⁴I(g)`, `I(g) = 2⁴I` | level 1 | `c₄ = 2⁸I = 2⁴·c₄(E)`, `c₆ = 2¹¹J = 2⁶·c₆(E)`, u = 2 | agrees |
| Headline `covering_image_eq_coset` | signature | unchanged | elaborates; the diff removes two declarations and edits docstrings only | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | ArithmeticStatisticsPartI §0.3 (twisted action) | yes, main, `BinaryQuartic.twistedSMul` | yes | |
| §1.3 | ArithmeticStatisticsPartI §0.3 (binary quartic invariants) | yes, main | yes | |
| §1.6 | ArithmeticStatisticsPartI §0.3 (binary quartic invariants) | yes, main | yes | |
| §1.7 | ArithmeticStatisticsPartI §0.3 (form, invariants, twisted action) | yes, main | yes | |
| §3.6 | AbelianSchemesAndArithmeticModuli §A0.1 (field adapter) | yes, main | yes: an `AbelianVariety K` as an abelian scheme over `Spec K` | |
| §3.6 | AbelianSchemesAndArithmeticModuli §A3.2 (`A[n]` finite étale) | yes, main | yes: finite locally free of rank `n^{2g}`, étale where n is invertible, base change | |
| §3.6 | AbelianSchemesAndArithmeticModuli §A3.6 (theta groups) | yes, main | yes | |
| §3.6 | EllipticCurves Layer 2 (`E[N]` as a group of points) | yes, main | yes: `Submodule.torsionBy ℤ E.Point N` | |
| §3.6 | EllipticCurves Layer 5 (`Aut(E_{K^s}, O)` with Galois action) | yes, main | yes: "the geometric automorphism group with its continuous Galois action" | |
| §3.6 | SchemeAndStackFoundations §3.6 (Picard torsors) | yes, main | yes | |
| §4.4 | HeightsRationalPointsAndObstructions §3.17 | yes, main | yes | Needs line unchanged |
| §4.4 | SchemeAndStackFoundations §3.6 (period and index) | yes, main | yes | |
| §4.5 | EllipticCurves Layer 7 (`Sel_n`, Kummer) | yes, main | yes | |
| §4.5 | SchemeAndStackFoundations §3.6 | yes, main | yes | |
| §5.1 | ArithmeticStatisticsPartI §0.3 | yes, main | yes | |
| §7.3 | EllipticCurves Layer 4.5b (global minimal models) | yes, main | yes: over the ring of integers of a number field, a global minimal Weierstrass equation exists when the Weierstrass class is trivial, hence in class number one | Needs line unchanged |

- Downstream use: ArithmeticStatisticsPartII §1.14 (genus-one stabilizers), 4 clauses: `Stab_Φ/Z_d ≅ Aut(C, H)` → §3.6 item 1; `S_Φ/Z_d ≅ E[d]` on K-points → §3.6 items 2 and 4; the theta group → §3.6 item 3 (n ≤ 4; for d = 5 that roadmap's proof paragraph still says "`S_Φ`, the determinant-one part, is the theta group", which §3.6 no longer supplies: a point for that folder's own review); the degree-2 involution → §3.6 item 5.
- Record: 8 layers at the merge base and at the head; no layer or section id removed or given another subject. §3.5 keeps its id and subject; its cubic-invariant statement and `irrationalCovariant` / `covering_image_eq_μ_fibre` stand in ArithmeticStatisticsPartII §1.17 ("Covering image and the cubic invariant") at this head, as the description says. Tau Ceti proves none of them.
- Source locators checked against the text this round: 8 ([Fi5I] (6), p. 7, and Lemma 5.3, pp. 12–13; [CFONSS1] Lemma 1.8, p. 7, Remarks 1.10 and 1.15, p. 8; [CF] proof of Lemma 3, p. 3, and Lemma 5, p. 5; [CFS] Lemma 3.13; [BH] Theorem 4.14). The remaining [BH] and [Fi] locators of the changed passages are unchanged since the previous review read them.
- Library declarations opened at the pin: `TauCeti.AlgebraicGeometry.EllipticCurveGeom.torsion` (TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/Torsion.lean, with `isPullback_torsionMap` and `torsionPointsEquiv`), `TauCeti.GroupScheme.torsion` (TauCeti/AlgebraicGeometry/GroupScheme/Torsion/Basic.lean), `WeierstrassCurve.selmerGroup` (TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/Basic.lean), `WeierstrassCurve.toAbelianVariety` (TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/AbelianVariety.lean), `WeierstrassCurve.toEllipticCurveGeom` (TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/OfWeierstrass.lean).
- Cross-roadmap citations resolved: 16, on main (table above); ArithmeticStatisticsPartII at this head for its citations of this roadmap.
- Dependency check: `depcheck: 45 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 14 `sorry` warnings and nothing else. No declaration was added or restated, so no one-tactic probe and no new binder comparison were needed. No change outside the two folders of the pull request.
- Description against the head: every sentence holds (new §§1.7, 3.6, 4.5; additions to §§1.1, 1.3, 1.6; §3.5 retitled; the two declarations removed; the four new suppliers, all on main or at the pin).

Overlap check: read ArithmeticStatisticsPartII (main and this head), ArithmeticStatisticsPartI (main) and EllipticSurfacesAndUniruledness (main). This roadmap owns the covariants `g₄`, `g₆`, ternary cubic invariants, the projection quartic, stabilizers and soluble/Selmer classes in all degrees, and ArithmeticStatisticsPartII cites them; ArithmeticStatisticsPartII owns the cubic invariant and the μ-fibre; AbelianSchemesAndArithmeticModuli owns theta groups and `A[n]`; Tau Ceti has the group scheme `E[n]`. The other open pull request on this folder, #5417, merges cleanly with this head.

Source independence: changed passages only; 6 passages compared with 5 sources ([Fi5I], [CF], [CFONSS1], [CFS], [BH]), none shared beyond forced formulas and one statement of a dozen words (transitivity of `SL_n`); largest share [Fi], 25 bracketed citations, the most of any source; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 1–4 are the invariant theory and descent dictionary of Fisher (2008), Cremona–Fisher–Stoll (2010) and Cremona–Fisher–O'Neil–Simon–Stoll (2008). The new §3.6 is the stabilizer theorem of Bhargava–Ho (2016, §4), which their Remarks 4.3, 4.13 and 4.15 relate to Selmer-group averages. This rests on the README and the texts read.

Scope: mainstream mathematics — added targets from Cremona–Fisher, J. Symbolic Comput. 44 (2009) (§1.7), Bhargava–Ho, Cambridge J. Math. 4 (2016) (§3.6; DOI resolves at International Press) and CFONSS, J. reine angew. Math. 615 (2008) (§4.5; arXiv journal reference); refereed sources, none by the pull request's author.

## Not verifiable

- 571a1 in the §7.3 Check (order 4 of `Sel_2`, `E(ℚ) = 0`): no curve database available here.
- [CFONSS2] §2 (§4.4): not in the cache, and the changed sentence of §4.4 does not rest on it.

## Source issues

- **Gap** in BH at Theorem 4.14, p. 31: the source says the stabilizer is an extension of `Aut(Jac(C))` by the degree-5 Heisenberg group `Θ_{Jac(C),5}`; it should be an extension by a central extension of `Jac(C)[5]` by `G_m` whose pairing is the squared Weil pairing, mapping onto Θ with kernel μ₂; affects a stated result.

## For the human reviewers

- none
