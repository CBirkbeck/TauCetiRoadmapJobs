# Review of GenusOneCurvesAndJacobians (pull request #7157 at ef6514f)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 443 changed lines since `84200f8`. I checked the new §§1.7, 3.6 and 4.5, the rewritten parts of §§1.1, 1.3, 1.6, 3.4, 3.5, 4.3–4.4 and 7.3, their supplier citations, and the two declarations removed from `Suggested.lean`. Every polynomial identity and numerical Check I recomputed holds. Two findings block. First, for n = 5 the determinant-one stabilizer of §3.6 is not the theta group of the hyperplane bundle: it maps onto that group with kernel μ₂, and its commutator pairing is the square of the Weil pairing. Second, §3.6 credits EllipticCurves Layer 2 with the group scheme `E[n]`, which that roadmap excludes. There are four small corrections and three format notes, none blocking. Nothing is left for a human to decide.

## R01 (P2) — For n = 5, `S_Φ` is not the theta group `G(L)` that §3.6 and the summary identify it with

ArithmeticStatisticsPartII §1.14 takes this identification as stated. Anyone who treats `S_Φ` as `G(L)` in degree 5, as a central extension of `E[5]` by `G_m`, gets the wrong extension and the wrong commutator pairing. The sentence is in §3.6, line 982 ("Over `K̄`, after choosing ψ as in §3.1, `S_Φ` is the theta group `G(L)` of `L = ψ_*O_C(H)`"), and the summary repeats it at line 56 ("its determinant-one part is the theta group").

Here is why it fails for n = 5. By §1.1, `Z_5 = {[tI₅, t⁻²I₅]}`. At t = −1 this contains `[−I₅, I₅]`, which has determinant 1 and lies in `S_Φ`, yet acts as the identity on the coordinates. So the map from `S_Φ` to `G(L)` through the action on `H⁰(C, H)` has kernel `{[±I₅, I₅]} ≅ μ₂`. Now take lifts of S, T ∈ E[5]. Their commutator is `[tI₅, t⁻²I₅]` with `t⁻² = e₅(S, T)^{±1}` and t ∈ μ₅, so t = `e₅(S, T)^{∓3}`. In the coordinate t of `Z_5 ≅ G_m`, the pairing of `S_Φ` is therefore `e₅^{±2}`. The pairing of `G(L)` is `e₅^{±1}` (AbelianSchemesAndArithmeticModuli §A3.6 (2)). Since `e^2 ≠ e^{±1}` on `μ₅`, no isomorphism of central extensions of `E[5]` exists. Fisher's Hesse models show this explicitly: in [Fi5I], (6), p. 7, the commutator of σ and τ acts as `ζ²` on the matrix side and as `ζ` on the coordinates. In [Fi5I], Lemma 5.3 and the paragraph after it (pp. 12–13), the matrix-side factor is determined by the coordinate factor only up to sign, and the Heisenberg group on the matrix side has as pairing a power of the Weil pairing other than the first. For n = 2, 3, 4 the scalar map `t ↦ tI` on `Z_n` is injective and the identification holds.

The smallest repair is to restrict the sentence at line 982 to n = 2, 3, 4 and add for n = 5: "the action on `H⁰(C, H)` maps `S_Φ` onto `G(L)` with kernel `{[±I₅, I₅]}`, and `Z_5/μ₂ ≅ G_m` by `t ↦ t⁻²`". It should cite [Fi5I], Lemma 5.3, pp. 12–13. Line 56 would then say "for n ≤ 4 the theta group, and for n = 5 a double cover of it".

## R02 (P2) — §3.6 cites EllipticCurves Layer 2 for the group scheme `E[n]`, which that roadmap excludes

§3.6 states that `S_Φ/Z_n ≅ E[n]` "as K-group schemes" and that `Stab_Φ` is smooth. Its *Needs:* line (line 1005) and the new contract line (line 1636, "Layer 2 (the group scheme `E[n]`)") name EllipticCurves for this. On main, EllipticCurves Layer 2 defines `E[N]` as `Submodule.torsionBy ℤ E.Point N`, a group of points. Its scope section lists "group schemes" as out of scope, and its Layer 1 says "group schemes are not this roadmap's language". The statement is therefore cited to a supplier that does not make it.

AbelianSchemesAndArithmeticModuli §A3.2 on main gives `A[n] = ker [n]`: finite locally free, étale where n is invertible, and stable under base change. It applies to `E_Φ ≅ jacobian C_Φ`, an abelian variety by SchemeAndStackFoundations §3.6. The repair is to cite §A3.2 for `E[n]` in §3.6 and under "From AbelianSchemesAndArithmeticModuli", and to make the EllipticCurves line read "Layer 2 (`E[N]` as a group of points)". §3.6 also uses "the K-form of `Aut(E, O)`" as a group scheme, while EllipticCurves Layer 5 gives `Aut(E, O)` as a finite group with Galois action. One clause would settle that: in characteristic not 2 or 3 it is the finite étale group scheme of the `Γ_K`-group `Aut(E_{K^s}, O)`.

## C01 — `[BH]`, the only source of §3.6, has no entry in the References

All locators of §3.6 (lines 1009–1011) point to `[BH]`, but no reference entry defines that key, so a reader cannot identify the text. The locators match Bhargava–Ho, *Coregular spaces and genus one curves*, arXiv:1306.4424v1, in its pagination: Theorem 4.1 and Remarks 4.2–4.3 on p. 26, Theorem 4.5 on p. 27, Theorem 4.11 and Remark 4.13 on p. 30, Theorem 4.14 and Remark 4.15 on p. 31, and §4 on p. 24. The paper was published in Cambridge Journal of Mathematics 4 (2016), DOI 10.4310/CJM.2016.v4.n1.a1. An entry with "Locators use the arXiv v1 pagination" would fix this.

## C02 — §3.5 sends the reader to convention 9 for `β₂`, which convention 6 defines

Line 959 has "the group isomorphism `β₂` of convention 9". Convention 9 defines the covering map `π_g`; `β_u` is defined in convention 6. It should read "of convention 6".

## C03 — The scope section's list of what ArithmeticStatisticsPartII consumes is incomplete

Line 1554 lists "§§1.3, 1.6, 1.7, 3.4–3.6, 4.3, 4.5 and 7.1–7.3". At this head, ArithmeticStatisticsPartII also cites §§1.1, 1.4, 2.6 and 3.1: in its §1.14, its ternary cubic unit of §1.7, its §1.17 and its supporting descent unit. Its Dependencies line gives the full list: "§§1.1, 1.3–1.4, 1.6–1.7, 2.6, 3.1, 3.4–3.6, 4.3, 4.5 and 7.1–7.3".

## C04 — The description does not mention the new supplier or the statements added to §§1.1, 1.3 and 1.6

The description names §§1.7, 3.6 and 4.5 and the removal of ArithmeticStatisticsPartII, but leaves out four changes a reader needs to know. A sentence would cover them: "This roadmap now cites AbelianSchemesAndArithmeticModuli §A3.6 (theta groups) and EllipticCurves Layer 2. §1.1 gains the central torus `Z_n` with the kernel of the action and proper equivalence modulo `Z_n`. §1.3 constructs the ternary cubic invariants over ℤ with their transformation law. §1.6 gains the projection quartic `F_U` with `I(F_U) = c₄(U)`, `J(F_U) = 2c₆(U)` and transitivity with a prescribed column. §3.5 is retitled, and `irrationalCovariant` leaves `Suggested.lean` with `covering_image_eq_μ_fibre`."

## N01 — Two locators are missing or off by a page

Line 541 gives no source for `Res(g, g₆) = Δ(g)³`. [CF], proof of Lemma 3, p. 3, gives `Δ_CF³/3⁹` with `Δ_CF = 4I³ − J² = 27Δ(g)`. Separately, [CFONSS1] Lemma 1.8, cited at line 1010 as p. 8, is stated on p. 7, with its proof on p. 8.

## N02 — Line 925, "(two send r to `(1 : 0)`, …", should read "(to send r to `(1 : 0)`, …"

## N03 — Untouched text: README.md, Convention 8 (line 149), still says "For non-singular Φ"

§1.5 takes models whose curve is smooth of genus one. The two agree by §1.3, but "for Φ whose curve is smooth of genus one" would let §1.5 rest on its own *Needs:* line.

## Verified sound

Previous review (of an earlier pull request's head): its only remark was format note N01 on Convention 8. It is not repaired (line 149) and lies in untouched text, so it appears again as N03.

| Statement | Instances | README side | Computed | Result |
|---|---|---|---|---|
| §1.1 `Z_n` acts trivially, det 1 | n = 2, 3, 4, 5 with the actions of convention 2 | trivial, det 1 | n=2: `P' = t⁻²·t²P`, `Q' = t⁻⁴t⁴Q`, det `t⁻²t² = 1`; n=5: `t²·t⁻²Φ`, det `t¹⁰t⁻¹⁰` | agrees |
| §1.1 kernel over a field is `Z_n` | n = 2, any characteristic; `[−1, 0, I₂]` | kernel `Z_2`; `[−1,0,I₂] ∉ Z_2` | r = 0 forced by Q = 0, P = 0; M scalar s, `μs² = 1`; `[−1,0,I₂]` sends P to −P | agrees |
| §1.1 det-one part modulo `Z_n` | `M ↦ [(det M)⁻¹, 0, M]`, `[(det M)⁻¹, M]` | `PGL₂`, `PGL₃` | `Z_2`, `Z_3` are the images of `tI` | agrees |
| §1.3 ternary `c₄`, `c₆` with Fisher's normalization | generic cubic, symbolic | 25 and 103 terms; `−216abcm`, `144abc₁c₂`, `m⁴`, `5832a²b²c²`, `−3888a²bb₃cc₂`, `−m⁶` | 25 and 103 terms, same six coefficients; Hessian identity holds at a random cubic | agrees ([Fi] §7.2, p. 27) |
| §1.3 Checks | `y²z−x³−5xz²−7z³`; `y²z−x³+xz²`; Fermat; `xyz`; three random integer M | `−48A`, `−864B`; 48; (0, 5832); (1, −1), Δ = 0; `det⁴`, `det⁶` | (−240, −6048); 48; (0, 5832); (1, −1), 0; ratios hold for det −7, −3, −4 | agrees |
| §1.6 projection quartic | generic U with b = 0 | `U = f₁y² − f₂y − f₃`, `I(F_U) = c₄`, `J(F_U) = 2c₆` | all three identities hold symbolically | agrees |
| §1.6 Checks | A = −7, B = 10; `2(3, 5)` on `y² = x³ − 2` | `I = 336`, `J = −17280`; v = (1290, −383, 1000) primitive | `−48A = 336`, `−1728B = −17280`; `2(3,5) = (129/100, −383/1000)`, gcd 1 | agrees |
| §1.7 covariance, Hessian relation, syzygy | symbolic in a..e, x, y, γ | `det⁻²`, `det⁻³` for ⋆; `3g₄ = −H`; syzygy | `g₄(γ·g) = det²g₄∘γ`, `g₆(γ·g) = det³g₆∘γ`, so `det⁻⁴·det²` and `det⁻⁶·det³`; both identities exact | agrees ([CF] §1, p. 2; Lemma 5, p. 5) |
| §1.7 `Res(g, g₆) = Δ³` | 25 random integer quartics; `x³y − xy³` | `Δ³`; g₆ values 1, 1, −8, −8 | Sylvester determinant equals `Δ³` at all 25; product 64 = 4³ | agrees |
| §3.4 Check, quartic of P | `a = 1`, `c = −ξ/6`, `d = −η/27` | `g₄(1,0) = 4ξ/3`, `g₆(1,0) = −8η/27` | `−8ac = 4ξ/3`, `8a²d = −8η/27`; `I(g) = I`, `J(g) = J` given `η² = ξ³ − 27Iξ − 27J` | agrees |
| §3.5 statement and Check | `y² = x³ − 43x + 42`, P = (−3, 12) | `(I, J) = (43/27, −42/27)`, `P ∉ 2E(ℚ)` | 144 = 12²; roots 1, 6, −7; `x(P) − 1 = −4` not a square | agrees |
| §3.6 order and commutator Checks | j ≠ 0, 1728; Fermat cubic over ℚ(ζ₃) | `2n²`; `[1, ζ₃I₃] ∈ Z_3` | `|E[n] ⋊ {±1}| = 8, 18, 32, 50`; `MDM⁻¹D⁻¹ = ζ^{±1}I`, `t = ζ`, `t⁻³ = 1` | agrees |
| §3.6 theta group, n = 5 | `[−I₅, I₅]`; commutator of lifts | `S_Φ = G(L)` | kernel μ₂ on `H⁰(C,H)`; pairing `e^{±2}` in t versus `e^{±1}` | R01 |
| §3.6 locators | [BH] §4, v1 | pp. 24, 26, 27, 30, 31; characteristic not 2, 3, 5 | as cited (BH lines 1113, 1203–1227, 1284, 1384–1400, 1433–1443) | agrees (C01) |
| §4.5 soluble and Selmer classes | `ψ = [·−Q]`; Lind's quartic `2x⁴ − 34y⁴` | `ξ_Φ = δ(π_Φ(Q))`; class in Sel₂ outside δ | `π_Φ = τ_P∘[n]∘ψ`; `δ(P) = (E, τ_P∘[n])` ([CFONSS1] Remark 1.15, pp. 8–9); I = −816, J = 0 | agrees |
| §4.5 real Check | n odd, K = ℝ | `E(ℝ)/nE(ℝ) = 0` | `E(ℝ) ≅ S¹` or `S¹ × ℤ/2`, n-divisible | agrees |
| §7.3 Check, level at 2 | E minimal with `c₄ = 16I`, `c₆ = 32J` | level 1 | `c₄(0,g) = 2⁸I = 2⁴c₄(E)`, `c₆ = 2¹¹J = 2⁶c₆(E)`, so u = 2 | agrees |
| §1.1 sample: [CFS] Defs 2.1–2.4 | — | proper equivalence, groups | unchanged locators; new statements verified above | agrees |
| Headline `covering_image_eq_coset` | signature | unchanged | elaborates; the diff touches only docstrings and two removed declarations | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | ArithmeticStatisticsPartI §0.3 (twisted action) | yes, main, `BinaryQuartic.twistedSMul` | yes: ⋆, `twistedSMul_scalar`, `mul_smul` | |
| §1.3 | ArithmeticStatisticsPartI §0.3 (binary quartic invariants) | yes, main | yes | |
| §1.6 | ArithmeticStatisticsPartI §0.3 (binary quartic invariants) | yes, main | yes | |
| §1.7 | ArithmeticStatisticsPartI §0.3 (form, invariants, twisted action) | yes, main | yes | |
| §3.6 | EllipticCurves Layer 2 (`E[n]`) | yes, main | no: points only; group schemes out of scope | R02 |
| §3.6 | EllipticCurves Layer 5 (`Aut(E, O)`) | yes, main | as a Galois group, used as a group scheme | R02 |
| §3.6 | AbelianSchemesAndArithmeticModuli §A3.6 (theta groups) | yes, main | yes: `G(L)`, central extension, base change (4), rank of `K(L)` | |
| §3.6 | SchemeAndStackFoundations §3.6 (Picard torsors) | yes, main | yes | |
| §4.4 | HeightsRationalPointsAndObstructions §3.17 (marked genus-one torsors) | yes, main | yes: marked torsors ↔ `H¹(k, E)`, class 0 iff `C(k) ≠ ∅`, over any field k | Needs line unchanged; prose changed |
| §4.4 | SchemeAndStackFoundations §3.6 (period and index) | yes, main | yes: `Pic^d` a `Pic⁰`-torsor, order of `Pic^1` is the period, dividing the index; Brauer obstruction to rational divisors | X smooth projective geometrically connected, covers `C_Φ` |
| §4.5 | EllipticCurves Layer 7 (`Sel_n`, Kummer) | yes, main, §7.1 | yes: Selmer structures on `E[m]` | |
| §4.5 | SchemeAndStackFoundations §3.6 | yes, main | yes | |
| §5.1 | ArithmeticStatisticsPartI §0.3 | yes, main | yes | unchanged |
| §7.3 | EllipticCurves Layer 4.5b (global minimal models) | yes, main | yes: class number one gives a globally minimal integral Weierstrass equation over a number field (AEC VIII.8.3) | changed in its Check only |

- Downstream use: ArithmeticStatisticsPartII §1.14 (genus-one stabilizers), 4 clauses: `Stab_Φ/Z_d ≅ Aut(C, H)` → §3.6 item 1; `S_Φ/Z_d ≅ E[d]` on K-points → §3.6 item 3; `S_Φ` is the theta group → §3.6 item 2, false for d = 5 (R01); the degree-2 involution → §3.6 item 4.
- Record: 8 layers at the merge base and the head; no layer or section id removed or given another subject. §3.5 keeps its id and subject. Its cubic-invariant statement, that statement's Check and `irrationalCovariant` / `covering_image_eq_μ_fibre` moved, as stated, to ArithmeticStatisticsPartII §1.17 and that roadmap's `Suggested.lean`, which cites the cubic invariant this roadmap may no longer use. Tau Ceti proves none of them, so no completed item left the record.
- Source locators checked against the text: 19, namely [Fi] §7.2, p. 27; [CF] §1, p. 2, Lemma 5, p. 5, Lemma 3, p. 3; [CFS] Lemma 3.11, pp. 13–14; [BH] §4, p. 24, and the eight units of §3.6; [CFONSS1] Lemma 1.8, Remarks 1.10 and 1.15; [Fi5I] (6), p. 7, Lemma 5.3, pp. 12–13.
- Library declarations opened at the pin: `Matrix.ProjGenLinGroup` (Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Projective.lean) and `Module.free_of_finite_type_torsion_free'` (Mathlib/LinearAlgebra/FreeModule/PID.lean); Tau Ceti has no declaration of the moved μ-fibre statement.
- Cross-roadmap citations resolved: 14, on main (table above); ArithmeticStatisticsPartII at this head for its citations of this roadmap.
- Dependency check: `depcheck: 41 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line. No supplier citation of ArithmeticStatisticsPartII remains.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 14 `sorry` warnings and nothing else. No declaration was added or restated, so the earlier binder comparison stands. No change outside the two folders of the pull request.

Overlap check: I read ArithmeticStatisticsPartII (main and this head), ArithmeticStatisticsPartI (main) and EllipticSurfacesAndUniruledness (main, #7139). The owners are as follows. This roadmap owns stabilizers, covariants `g₄`, `g₆`, ternary cubic invariants, the projection quartic and soluble/Selmer classes in all degrees; ArithmeticStatisticsPartII cites them. ArithmeticStatisticsPartII owns the cubic invariant and the μ-fibre. AbelianSchemesAndArithmeticModuli owns theta groups. One statement appears in two places in different forms: the degree-2 bijection with `E(K)/2E(K)` is here in §4.5 (perfect K, via δ) and in ArithmeticStatisticsPartII §1.6 (explicit, via `q(P)` and z, any K of characteristic not 2 or 3). This roadmap cannot cite that consumer, so the citation, if one is wanted, belongs to that roadmap's review. The other open pull request on this folder, #5417, merges cleanly with this head.

Source independence: changed passages only; 13 passages compared with 6 sources ([Fi], [CF], [CFS], [BH], [CFONSS1], [Fi5I]), none shared beyond forced formulas; largest share [Fi], 24 of 108 bracketed citations; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 1–4 are the invariant theory and descent dictionary of Fisher (2008), Cremona–Fisher–Stoll (2010) and Cremona–Fisher–O'Neil–Simon–Stoll (2008). The new §3.6 is the stabilizer theorem of Bhargava–Ho (2016, §4), which their Remarks 4.3, 4.9, 4.13 and 4.15 say Bhargava–Shankar use for average Selmer sizes. This rests on the README and the texts read.

Scope: mainstream mathematics — added targets from Cremona–Fisher, J. Symbolic Comput. 44 (2009) (§1.7), Bhargava–Ho, Cambridge J. Math. 4 (2016) (§3.6; DOI resolves at International Press) and CFONSS, J. reine angew. Math. 615 (2008) (§4.5; arXiv journal reference); refereed sources, none by the pull request's author.

## Not verifiable

- 571a1 in the §7.3 Check (order 4 of `Sel_2`, `E(ℚ) = 0`): no curve database available here.
- [CFONSS2] §2 (§4.4): not in the cache, and the changed sentence of §4.4 does not rest on it.

## Source issues

- **Gap** in BH at Theorem 4.14, p. 31: the source says the stabilizer is an extension of `Aut(Jac(C))` by the degree-5 Heisenberg group `Θ_{Jac(C),5}`; it should be an extension by a central extension of `Jac(C)[5]` by `G_m` whose pairing is the squared Weil pairing, mapping onto Θ with kernel μ₂; affects a stated result.

## For the human reviewers

- none
