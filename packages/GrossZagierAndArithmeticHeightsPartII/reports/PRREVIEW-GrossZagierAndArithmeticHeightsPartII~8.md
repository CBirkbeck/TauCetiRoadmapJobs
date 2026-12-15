# Review of GrossZagierAndArithmeticHeightsPartII (pull request #6292 at c7f9a4f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 125 changed lines since `c50442c`. I checked every passage the change adds or alters against BHKRY, ZZ, Liu11a and Bor98 and against the supplier sections it cites; the previous review's blocking finding is repaired (the compactification is now PELModuliPartII §§10.1–10.2), and the new §§12.14 and 12.15, the divisor computation in the route of §12.5(b) and the new supplier contracts are correct. One finding blocks: the route of §12.5(b) takes the leading Fourier–Jacobi coefficient of ψ(f) from the product expansion of the Borcherds product near a boundary component, which no roadmap states. One small correction (the eight supplier gaps inherited from `main`, in untouched text) and one format note do not block; nothing is left for a human to decide.

## R01 (P2) — The route of §12.5(b) reads the leading Fourier–Jacobi coefficient of ψ(f) off a product expansion of the Borcherds product that no section states

Everything the route of §12.5(b) does above the primes dividing D starts from one sentence (line 1512): the Fourier–Jacobi coefficients of ψ(f) are "its analytic ones, computed from Borcherds' product expansion", and the leading one along the stratum of Φ "is the product P^η ⊗ P^hor ⊗ P^vert". The three divisors, the multiplicities of the fibres and the normalization of ψ(f) are all derived from that factorization. An implementer has sections for every other step (§§12.14, 12.15, PELModuliPartII §10.2(h)–(i), ModularCurvesPartII §§18.1–18.3, LatticePackingsAndPerfectForms §5.10), but none for this one.

The only Borcherds-product section in the *Needs:* line is GrossZagierAndArithmeticHeights §6.20a(e). It states the homogeneity, the automorphy with a character of finite order and the orders along the divisors λ^⊥, citing Bor98 Theorem 13.3(1)–(2); it does not state the product expansion near a cusp, which is item 5 of that theorem (Bor98 pp. 48–49), nor the expansion near a one-dimensional boundary component that BHKRY actually use (Proposition 6.3.1, p. 86, from Kudla's product formula; Corollary 6.3.2, p. 87, for the leading analytic coefficient; Proposition 6.4.1(3), p. 89, for the factorization up to a constant κ_Φ of absolute value 1). No other roadmap, on `main` or in an open pull request, states either expansion: a search of all READMEs for a product expansion of a Borcherds product finds only this sentence.

The smallest repair is to state the expansion and cite it. Its natural home is GrossZagierAndArithmeticHeights, which owns the Borcherds products and which this pull request already extends (§§6.19a–6.19b): a new section at the end of its Layer 6, for the Ψ_j(f) of §6.20a(e) and vector-valued f, giving the product expansion in a neighbourhood of a rational boundary component with its constant of absolute value 1 and its Weyl-vector exponent (Bor98 Theorem 13.3(5), which the README here already cites as Theorem 13.3, p. 48), with *Needs:* §§6.19b and 6.20a. Then, either in the route of §12.5(b) or as a short section of Layer 12 beside §§12.14–12.15, state what is deduced for the unitary pullback: the analytic expansion along Φ begins at ℓ = mult_Φ(f) and its leading coefficient is κ_Φ·P^η ⊗ P^hor ⊗ P^vert with |κ_Φ| = 1 (BHKRY Corollary 6.3.2 and Proposition 6.4.1), and add the new section to the *Needs:* line of §12.5, the Layer 12 Dependencies and the GrossZagierAndArithmeticHeights contract.

## C01 — Untouched text: eight supplier gaps inherited from main remain in the Exact supplier contracts

These tokens stand in text the change does not touch, in the contracts (lines 2010–2094) and the *Needs:* lines that cite them: `gap:ramified-hermitian-densities`, `gap:nonaffine-formal-filtration-product`, `gap:arithmetic-chow-star-products`, `gap:jr-zhang-formulation-fl`, `gap:jr-smooth-transfer-existence`, `gap:jr-transfer-weil-compatibility`, `gap:relative-fundamental-lemma`, `gap:relative-finite-transfer`.

The repair, for a separate pull request, is the one this pull request applied to the compactification: state each as a new section at the end of the supplier layer its contract names (GeometryOfNumbersAndQuadraticArithmetic §3.2's layer; SchemeKTheoryOperationsPartII §2.4's; ArakelovGeometryAndAbelianHeights §§1.8–1.10's; EndoscopicTransferAndUnitaryTraceComparison Layers 2 and 4), or state it here, and cite it.

## N01 — The new sections are numbered 12.14 and 12.15 after 12.11

No §12.12 or §12.13 exists and the README does not say the numbers are unused, so a reader will look for two missing sections. Numbering the new sections 12.12 and 12.13 before the merge, or one sentence saying the two numbers are not used, would settle it.

## Verified sound

Earlier findings at this head. R01 of the previous review (the gap for the ramified toroidal compactification): repaired; the token and its "must provide" paragraph are gone, §12.5 now reads "PELModuliPartII §§10.1 and 10.2", and those sections exist and state what is used. C01 (three locators): repaired; §4.1 cites "ZZ Definition 5.4 and Proposition 5.7(1), p. 33", §12.1 "BHKRY §2.4 and Proposition 2.4.2, p. 23", §12.1a "Liu11a §3A, p. 872". C02 (inherited gaps): untouched text, carried as C01 above. N01 ("Chern-completed"): repaired; the heading is "Special cycle classes in every codimension" and the word no longer occurs.

| statement | instances tried | values computed (README side / source or computation) | result | change |
|---|---|---|---|---|
| §12.14(a) Z_Φ(x) = pullback of zero section along e⊗y ↦ h(y,x)e (seeded) | F = ℚ(√−3), n = 3, x = ζ unit; x = 0 excluded; n = 2 | h(y,ζ) = yζ̄, automorphism, Z_Φ(ζ) = zero section, Z_Φ(1) = 6·e; BHKRY Prop 3.6.2 (line 2403): pullback along j_x, flat over A_Φ | holds | none |
| §12.14 Check: linearity in first variable | e⊗(ay) vs (ae)⊗y | h(ay,x)e = a·h(y,x)e both ways; with h(x,y): ā vs a, differ for a ∉ ℤ | holds | none |
| §12.14 Check: no vector of norm 2 | a² + ab + b² mod 3 | ≡ (a−b)² ∈ {0,1}; never 2 | holds | none |
| §12.14(b),(c) | n = 2; n ≥ 3 | n = 2: L_0 = 0, Z_Φ(m) = 0; BHKRY Thm 3.7.1(8) (line 2493) and Cor 3.7.3 (line 2516, n > 2) state the same; local equation π^a·g gives torsion, contradiction with flat completion | holds | none |
| §12.15 isomorphism L_Φ^(2μ) ≅ ⊗ x̂^*𝒥_(0,1)^(a(x)) | rank one, F = ℚ(√−3); n = 2; a on six units = 24 | deg x̂^*𝒥 = 2·xx̄, right side 2μ; deg L_Φ = 1 (Q² = P_E(s,s)); μ = 24·6 = 144; n = 2: both sides trivial | holds | none |
| §12.15 existence step | bilinearity | P_E(h(y_i,x)t_i, h(y_j,x)t_j) = P_E(h(y_i,x)h(x,y_j)t_i, t_j); sum gives μ·h(y_i,y_j); equals (Q²)^μ since γ + γ̄ = 1 | holds | none |
| §12.5 mult_Φ(f) and Borcherds' identity | trace over orthonormal basis of [·,·], rank 2n−4 | Σ_x c·[x,x] = Σ c_m·2m·# = mult·(2n−4) ⇒ mult = Σ m·c_m·#/(n−2); BHKRY (5.2.4) identical | holds | none |
| §12.5 hermitian form of the identity | u ↦ iu | [u,x]² = 4Re²h, [iu,x]² = 4Im²h; sum: 4Σc·\|h(u,x)\|² = 4·mult·h(u,u) | holds | none |
| §12.5 mult_Φ(f)/2 ∈ ℤ | c_m even, L_0 self-dual | (mult/2)h(u,v) = Σ(c/2)h(u,x)h(x,v) ∈ O_F ⇒ (mult/2)L_0 ⊂ L_0 ⇒ integer | holds | none |
| §12.5 theta series with P_u | A = trace form on L_0 | rank 2n−4, det D^(n−2), level D, χ_A = ((−D)^(n−2)/·) = χ_F^n; Δ[u,x]² = 2[u,u], Δ[x,x] = 2(2n−4), so ΔP_u = 0; weight (n−2)+2 = n | holds | none |
| §12.5 div P^η | ω_Φ ≅ 𝔡·(Lie 𝐄)^∨ | nowhere-vanishing section of 𝔡^(−k)ω_Φ^k read in ω_Φ^k: −k·div δ; BHKRY Prop 5.4.1 same | holds | none |
| §12.5 div P^hor | Θ^(c_m) in 𝒥_(0,1)^(c_m/2) | Σ_x (c_m/24)·24·j_x^*(e) = Σ c_m Z_Φ(m); bundle L_Φ^mult via §12.15 with a = c/2, μ = mult/2 | holds | none |
| §12.5 div P^vert | r squarefree; point above 𝔭 | div F_r = 24Σ_(p∣r) e^*(C_p^×); [δ](Z)/Z at Z = 0 is δ, a uniformizer: multiplicity one; Σ_(p∣r∣D) e_r = c(0)(μ_p) (BHKRY Prop 6.1.2) | holds | none |
| §12.5 total vertical part | sum of three divisors | −k·div δ + Σ_p c(0)(μ_p)·fibre = Σ_p (c(0)(μ_p) − k)·M_𝔭, as in the displayed divisor | matches | none |
| §12.5 leading coefficient = P^η ⊗ P^hor ⊗ P^vert | provider of the product expansion | GrossZagierAndArithmeticHeights §6.20a(e) states Bor98 13.3(1)–(2) only; BHKRY Prop 6.3.1, Cor 6.3.2, Prop 6.4.1 need the expansion | unowned input | R01 |
| §4.1 Y^∨(x) locator (seeded) | ZZ text | Proposition 5.7(1) on p. 33 (ZZ line 1474) gives the inclusions | holds | none |
| §12.1a locator | Liu11a | §3A begins on file page 23, special cycles on 24 = printed p. 872 | holds | none |
| §12.7 (seeded; cites §12.5) | what it uses of §12.5 | (c) and the relation over O_E[1/d]; neither altered since the previous head | unaffected | none |
| Headlines (§§3.5, 4.5, 6.8, 8.7, 12.6b–12.7, 13.8, 13.10, 14.5) | dependence on changed text | none cites §§12.14–12.15 or the route of §12.5(b); `Suggested.lean` unchanged | unaffected | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §12.5 | §§12.14, 12.15 | yes | yes | flat boundary divisors; the bundle isomorphism |
| §12.5 | GrossZagierAndArithmeticHeights §6.20a(e) | yes | partly | divisor and automorphy, not the product expansion (R01) |
| §12.5 | PELModuliPartII §§6.6, 7.1, 7.4, 7.6, 7.8, 7.10 | yes | yes | unchanged uses |
| §12.5 | PELModuliPartII §7.11 | yes | yes | Sing of dimension zero above D; Exc a disjoint union of Cartier divisors |
| §12.5 | PELModuliPartII §10.1 | yes | yes | L_0(Φ), A_Φ ≅ M₀ finite étale, B_Φ, L_Φ ≅ Q, ω_Φ ≅ 𝔡(Lie E)^∨ in (d) |
| §12.5 | PELModuliPartII §10.2 | yes | yes | (b), (c) geometrically normal fibres and boundary meets every component; (g), (h), (i) |
| §12.5 | ShimuraCompactifications §§7.3, 7.5, 7.15 | yes | yes | good primes only, as before |
| §12.5 | ArakelovGeometryAndAbelianHeights §§1.8–1.9 | yes | yes | unchanged use |
| §12.5 | QSeriesPartitionsAndMockModularForms §8.6; PELModuli §M3.4 | yes (main) | yes | unchanged uses |
| §12.5 | ModularCurves §9.4 | yes (main) | yes | moduli of cyclic subgroups of order N, regular, finite flat |
| §12.5 | ModularCurves §9.3 | yes (main) | yes | generators = primitive part Σ_(a prime to p)[aP], so C_p = [0] + C_p^× |
| §12.5 | ModularCurvesPartII §§18.1–18.3 | yes | yes | 𝒥_(k,m), Θ^24 with divisor 24·e, Δ_𝒴, F_r with div F_r for squarefree r |
| §12.5 | LatticePackingsAndPerfectForms §5.10 | yes | yes | cusp form of weight k + ν on Γ₀(N) with χ_A for ν ≥ 1 |
| §12.14 | §10.1 | yes | yes | moduli cycle Z((m)) on M |
| §12.14 | ShimuraCompactifications §6.8 | yes | yes | Hom extends over a normal base; M_Kra* regular |
| §12.14 | PELModuliPartII §§7.4, 7.10, 7.11 | yes | yes | Krämer model, Exc |
| §12.14 | PELModuliPartII §§10.1, 10.2 | yes | yes | (d) of each; §10.2(c), (e), (f) |
| §12.15 | PELModuliPartII §10.1 | yes | yes | P_E, λ_(E⊗L), Q_(E⊗L), Δ_Φ preserves L_Φ; second and third Checks |
| §12.15 | ModularCurvesPartII §18.1 | yes | yes | 𝒥_(0,1) = diagonal restriction through the principal polarization, degree 2 |
| §12.15 | AbelianSchemesAndArithmeticModuli §§A1.3, A2.2, A2.3 | yes (main) | yes | O_S ≅ π_*O_A; Poincaré bundle; biextension identities |
| §0.2 | PELModuliPartII §§1.1–1.5 | yes | yes | N_n, representability, ℰ̄, δ (§1.4), V_n and h (§1.5) |
| §0.2 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | Dieudonné crystal and Grothendieck–Messing: lifting locus closed |
| §0.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.20 | yes | yes | covariant M of rank the height, over §R07.2.10's classification: Hom over k̄ lies in a finite free W-module, so bounded |
| §4.1 | PELModuliPartII §§2.1–2.4 | yes | yes | ker λ ⊂ Y[ϖ] of order q² (§2.1); W_n split (§2.3); Z(x₀) and π₂ (§2.4) |
| §4.1 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | lifting criterion for x and for λ_X ∘ x into X^∨ |
| §5.1 | §0.2 | yes | yes | subset argument |
| §5.1 | PELModuliPartII §§3.3–3.7 | yes | yes | N^exo (§3.3), smooth of dim n−1 (§3.4), h with u⁻² (§3.6), components (§3.7) |
| §5.1 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | lifting criterion on N^exo |
| §7.1 | §0.2 | yes | yes | subset argument |
| §7.1 | PELModuliPartII §§5.1–5.3, 5.5, 5.7, 5.8 | yes | yes | Krämer filtration and space, parity classes, regularity, special Hom space |
| §7.1 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | lifting criterion on the Krämer space |
| §7.1 | GeometryOfNumbersAndQuadraticArithmetic 2.7.1 | yes (main) | yes | hermitian integral lattices; citation unchanged by the diff |
| §10.1 | PELModuli §§M1.3, M3.8 | yes (main) | yes | unitary O_F-abelian schemes; hermitian Hom space from a CM object |
| §10.1 | PELModuliPartII §6.6 | yes | yes | M₀^a, principal for a = O, nonempty when ramified |
| §10.1 | PELModuliPartII §§6.7, 7.2, 7.10 | yes | yes | §7.10: localization at ν prime to a is §7.2 |
| §10.1 | PELModuliPartII §§6.1, 7.1, 7.6 | yes | yes | PEL datum, canonical model, Kottwitz condition |
| §10.1 | PELModuliPartII §§7.4, 7.8 | yes | yes | Krämer filtration; isolated singularities, blow-up for n ≥ 3 |
| §10.1 | AbelianSchemesAndArithmeticModuli §A1.8 | yes | yes | Hom extends over Dedekind base |
| §10.1 | AbelianSchemesAndArithmeticModuli §A4.7 | yes | yes | Grothendieck–Messing for abelian schemes: lifting locus closed |
| §10.1 | AbelianSchemesAndArithmeticModuli §A6.14 | yes | yes | Rosati positivity |
| §10.1 | AbelianSchemesAndArithmeticModuli §A6.43 | yes (this pull request) | yes | ⟨x,y⟩ = x^†∘y |
| §12.1 | PELModuli §§M1.3, M3.4 | yes (main) | yes | unitary O_F-abelian schemes; complex uniformization for the fibre z |
| §12.1 | PELModuliPartII §§6.1, 6.6, 7.1, 7.4, 7.6, 7.10 | yes | yes | E ⊃ φ₀(F); Kottwitz; P filtration |
| §12.1 | MetaplecticAutomorphicForms §4.5 | yes (main) | yes | adelic Weil representation for the series |
| §12.1 | SchemeAndStackFoundations §5.3 | yes (main) | yes | c₁ of the line bundle ω |
| §12.1a | PELModuli §§M3.4, M3.8 | yes (main) | yes | complex points; hermitian Hom space |
| §12.1a | SchemeAndStackFoundations §§5.1–5.3 | yes (main) | yes | Chow, proper pushforward, c₁ |
| §12.4 | GrossZagierAndArithmeticHeights §6.19a | yes (this pull request) | yes | admits a₀ = c·v + b, b = O(v^(1−ε)) |
| §12.4 | GrossZagierAndArithmeticHeights §6.19b | yes (this pull request) | yes | signature (p,2), type ρ_(L⁻), p = 2n − 2 |
| §12.4 | QSeriesPartitionsAndMockModularForms §§8.3, 8.5, 8.6 | yes (main) | yes | H_k(Γ,ρ), Fourier parts and ξ_k, surjectivity of ξ_k |
| §12.4 | MetaplecticAutomorphicForms §4.5 | yes (main) | yes | adelic Weil representation |
| §12.4 | PELModuli §§M3.4, M6.1 | yes (main) | yes | complex points; level maps finite étale |

- Source locators checked against the text: 21 (BHKRY 18, ZZ 1, Liu11a 1, Bor98 1).
- Library declarations opened: none needed (no Lean change; `Suggested.lean` states no declaration).
- Cross-roadmap citations resolved: 12 sections read for content this round (PELModuliPartII §§7.11, 10.1, 10.2; ModularCurves §§9.3, 9.4; ModularCurvesPartII §§18.1–18.3; LatticePackingsAndPerfectForms §5.10; ShimuraCompactifications §6.8; AbelianSchemesAndArithmeticModuli §A1.3; GrossZagierAndArithmeticHeights §6.20a(e)), 47 further ids confirmed present.
- Dependency check: `depcheck: 29 roadmaps, 141 edges, 0 problem(s)` (no UPWARD or CYCLE line); every new supplier is on `main`.
- Automatic checks: all passed; elaboration of `Suggested.lean` exit 0, no warning.
- Comparison with the README at the merge base: no heading removed or retitled; six added (§§12.1a, 12.14, 12.15 and three contract subsections). Files changed outside the pull request's own folders: none.
- Pull request text: the table row and the bullets for this folder agree with the head (three new sections; §12.5's new needs; ModularCurves, ModularCurvesPartII and LatticePackingsAndPerfectForms named).
- Overlap check: read PELModuliPartII, GrossZagierAndArithmeticHeights, ComplexMultiplicationAndExplicitReciprocityPartII; nothing shared. PELModuliPartII owns the models, boundary data and compactifications (§§7.11, 10.1, 10.2) and this roadmap cites them; the special divisors on the boundary charts and the Jacobi-bundle comparison (§§12.14–12.15) are stated nowhere else.

Source independence: 6 changed passages compared with 2 sources (changed passages only; §12.14 statement and route, §12.15 statement and route, two passages of the §12.5 route, against BHKRY §§3.6–3.7 and 5.2–5.4 and ZZ §5), none shared beyond formulas; largest share LZ, 68 of about 266 locators; contents not compared (the change adds, removes or reorders no layer).

Research link: §12.5(b) is the integral divisor theorem of Bruinier–Howard–Kudla–Rapoport–Yang (2020) behind unitary Kudla modularity; §§12.14–12.15 are its boundary inputs (special divisors and Jacobi bundles on Howard's compactification); §10.1 and §4.1 follow Li–Zhang (2019) and Z. Zhang (2021); §12.1a gives Liu's (2011) cycle classes. Rests on the README's sources and the texts read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
