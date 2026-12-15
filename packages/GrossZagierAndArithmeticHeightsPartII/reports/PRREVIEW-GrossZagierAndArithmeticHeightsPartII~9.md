# Review of GrossZagierAndArithmeticHeightsPartII (pull request #6292 at de41e7e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `c7f9a4f`. The previous blocking finding is repaired: the route of §12.5(b) now takes the leading Fourier–Jacobi coefficient of ψ(f) from the product expansion of the new GrossZagierAndArithmeticHeights §6.79, and I checked that section against Kud16 Corollary 2.3 and the new passage against BHKRY §§6.2–6.5, including the metric normalization and the identity 2I = mult_Φ(f). No finding remains; one small correction (the eight supplier gaps inherited from `main`, in untouched text) and no format note; nothing is left for a human to decide.

## C01 — Untouched text: eight supplier gaps inherited from main remain in the Exact supplier contracts

These tokens stand in text the change does not touch, in the contracts and the *Needs:* lines that cite them: `gap:ramified-hermitian-densities`, `gap:nonaffine-formal-filtration-product`, `gap:arithmetic-chow-star-products`, `gap:jr-zhang-formulation-fl`, `gap:jr-smooth-transfer-existence`, `gap:jr-transfer-weil-compatibility`, `gap:relative-fundamental-lemma`, `gap:relative-finite-transfer`.

The repair, for a separate pull request, is the one this pull request applied to the compactification and to the product expansion: state each as a new section at the end of the supplier layer its contract names (GeometryOfNumbersAndQuadraticArithmetic §3.2's layer; SchemeKTheoryOperationsPartII §2.4's; ArakelovGeometryAndAbelianHeights §§1.8–1.10's; EndoscopicTransferAndUnitaryTraceComparison Layers 2 and 4), or state it here, and cite it.

## Previous findings

- R01 — repaired: "the route computes these from the product expansion of GrossZagierAndArithmeticHeights §6.79, as described below"; §6.79 exists at the end of that roadmap's Layer 6, states the expansion, and is in the *Needs:* line, the Layer 12 Dependencies and the contract.
- C01 — not repaired (untouched text, inherited from `main`; not blocking): carried as C01 above.
- N01 — repaired: "The section numbers 12.12 and 12.13 are not used: §§12.14 and 12.15 follow §12.11 directly."

## Verified sound

| statement | instances tried | values computed (README side / source or computation) | result | change |
|---|---|---|---|---|
| §12.5 route: −log‖(2πi)^k·Ψ(f̃)²‖² = −2·log\|Ψ(f̃)\|² − k·(log(−[w,w̄]/2) + log 2π − γ) | ‖w‖² = −[w,w̄]/(4πe^γ), weight k | −log((2π)^(2k)\|Ψ\|⁴(−[w,w̄]/(4πe^γ))^k): constant 2log2π − log4π = log π; log(−[w,w̄]) + log π = log(−[w,w̄]/2) + log 2π | holds | none |
| same, against §6.79's normalization | c(0,0) = k for f̃; Ψ(2f̃) = Ψ(f̃)² | Bor98 13.3 for f̃: Φ = −4log\|Ψ\| − 2k(log\|Y\| − γ/2 + ½log2π), \|Y\|² = −[w,w̄]/2; equal to the README side, so Θ^reg(f) = Φ(f̃) once, not twice | holds | none |
| §12.5 route: expansion begins in degree 2I | square of e(I·τ′); BHKRY Prop 6.3.1 exponent | §6.79 I for f̃, m = 0: Σ c(0,x)/24; doubled 1/12·Σ c̃(0,·); m > 0: −2ΣΣ c(−m)σ₁(m − Q(x)); BHKRY (line 3917) identical | holds | none |
| §12.5 route: 2I = mult_Φ(f) | Niemeier example of §6.79, hermitian rank 12 | I = N₂/24, 2I = N₂/12; mult = 1·1·N₂/(n − 2) with n − 2 = 12: N₂/12; BHKRY Prop 6.3.3 (p. 88) states I = mult_Φ(f) | holds | none |
| §12.5 route: leading coefficient κ²·(2πi)^k·η^(2k)·(b)²·(c)² | exponents after squaring | η^(c(0,0)) squared = η^(2k); (b)² over half the vectors = product over all x ∈ L₀ up to sign (ϑ₁ odd) = P₁; (c)² exponent c(0,x) = P₀; BHKRY (6.3.1) and proof of Prop 6.4.1: (2πiη²)^k = P^η, P₀ = P^vert, P₁ = P^hor | holds | none |
| §12.5 route: κ_Φ normalized to 1 | order of the steps | rescale per component, defined over the reflex field (Prop 6.4.4, p. 91); κ_Φ of finite order (Prop 6.5.2, p. 93); integer multiple of f (proof of Thm 5.3.1, p. 94) | holds | none |
| GrossZagierAndArithmeticHeights §6.79 (a)–(d) | Kud16 Cor 2.3 (lines 654–694), Thm 2.1 region (line 502), (2.5) | index sets, phases e([x,e′₁]([x,w] − ½[x_J,w])) and e(½[x,e′₁][x,w]), exponents c/2 in (c), I, σ₁(0) = −1/24 all agree; region agrees with BHKRY Prop 6.3.1 | holds | none |
| §6.79 hypotheses cover the use | signature (2n − 2, 2), n ≥ 3; weight | p = 2n − 2 ≥ 4 ≥ 3; weight 2 − n = 1 − p/2; type ρ_(Λ⁻) = ω_L (the supplier's own added sentence) | holds | none |
| §12.7 (seeded; cites §12.5) | what it uses of §12.5 | (c) and the relation over O_E[1/d]; neither altered | unaffected | none |

The rows of the previous review, of `c7f9a4f`, stand for every untouched statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §12.5 | GrossZagierAndArithmeticHeights §6.79 | yes (this pull request) | yes | four-factor expansion near the boundary component of an isotropic plane, κ of absolute value 1, exponent I |
| §12.5 | GrossZagierAndArithmeticHeights §6.20a(e) | yes | yes | the Borcherds product Ψ_j(f) for an even lattice of signature (p, 2), p ≥ 3, vector-valued f of weight 1 − p/2 |
| §12.5 | §12.4 | yes | yes | Θ^reg(f) as the lift of GrossZagierAndArithmeticHeights §6.19b for the lattice |
| §12.5 | PELModuliPartII §10.1(d), §10.2(i) | yes | yes | ω_Φ and L_Φ identifications; complex boundary charts (as in the previous review) |
| §12.5 | ArakelovGeometryAndAbelianHeights §§1.8–1.9 | yes (this pull request's folder) | yes | arithmetic divisors with Green functions, `ĈH¹`, and `ĉ₁` of a metrized line bundle on a regular flat model, not necessarily proper; citation unchanged since `c7f9a4f` |
| §12.5 | LatticePackingsAndPerfectForms §5.10 | yes (this pull request's folder) | yes | theta series with harmonic homogeneous coefficients of an even form of level N: weight k + ν on Γ₀(N) with the character of the form; used with rank 2n − 4, ν = 2, level D |
| §12.5 | ModularCurves §§9.3, 9.4 | yes (main) | yes | §9.3: generator scheme `Gˣ = Σ_{(a,N)=1}[aP]`, giving C_p = [0] + C_p^×; §9.4: the cyclicity locus and `[Γ₀(N)]`, used as 𝒴₀(D) |
| §12.5 | ModularCurvesPartII §§18.1–18.3 | yes (this pull request's folder) | yes | Jacobi line bundles 𝒥_(k,m); Θ^24 with divisor 24·e and the section (2πi·η²)^12; the function F_r on 𝒴₀(N) for r dividing N; used with N = D |
| §12.5 | PELModuli §M3.4 | yes (main) | yes | complex points of PEL moduli as the disjoint union of double quotients G^(i)(ℚ)∖(X × G(𝔸_f)/K), Cases A and C; citation unchanged since `c7f9a4f` |
| §12.5 | QSeriesPartitionsAndMockModularForms §8.6 | yes (main) | yes | surjectivity of ξ_k and the two exact sequences for Weil-representation forms, every finite-index Γ, k ≠ 1; used at weight 2 − n ≤ −1 |
| §12.5 | ShimuraCompactifications §§7.3, 7.5, 7.15 | yes (this pull request's folder) | yes | integral toroidal model for smooth compatible Σ; properness for complete Σ; Fourier–Jacobi expansions of Hodge-line sections; §12.5 names a complete smooth Σ |

- Source locators checked against the text: 12 (BHKRY Remark 2.1.2 p. 15; (6.2.2), (6.2.3) p. 84; Prop 6.3.1 p. 86; Cor 6.3.2 p. 87; Prop 6.3.3 p. 88; Prop 6.4.1 pp. 88–89; Prop 6.4.4 p. 91; Prop 6.5.2 p. 93; proof of Thm 5.3.1 p. 94; Kud16 Cor 2.3 p. 13, Thm 2.1 and (2.5) p. 10). The seeded sample has no target in the changed passages other than §12.7's citation of §12.5.
- Library declarations opened: none needed (no Lean change; `Suggested.lean` states no declaration).
- Cross-roadmap citations resolved: 2 sections read for content (GrossZagierAndArithmeticHeights §§6.79, 6.20a(e)); the changed Dependencies and contract lines name §6.79 consistently.
- Dependency check: `depcheck: 29 roadmaps, 141 edges, 0 problem(s)` (no UPWARD or CYCLE line).
- Automatic checks: all passed; elaboration of `Suggested.lean` exit 0, no warning.
- Layers: none added, removed or reordered since `c7f9a4f`; nothing changed outside the pull request's own roadmap folders.
- Pull request text: the bullets for §12.5 and for GrossZagierAndArithmeticHeights name §6.79, Kud16 and the new need; they agree with the head.
- Overlap check: read PELModuliPartII, GrossZagierAndArithmeticHeights, ComplexMultiplicationAndExplicitReciprocityPartII; nothing shared. The product expansion is owned by GrossZagierAndArithmeticHeights §6.79 and cited here; a search of all READMEs finds no other statement of it.

Source independence: 2 changed passages compared with 2 sources (changed passages only; the new paragraph of the §12.5 route against BHKRY §§6.2–6.5, and GrossZagierAndArithmeticHeights §6.79 against Kud16 §2), none shared beyond formulas; largest share LZ, 68 of about 266 locators; contents not compared (the change adds, removes or reorders no layer).

Research link: §12.5(b) is the integral divisor theorem of Bruinier–Howard–Kudla–Rapoport–Yang (2020) behind unitary Kudla modularity; §§12.14–12.15 are its boundary inputs (special divisors and Jacobi bundles on Howard's compactification); §10.1 and §4.1 follow Li–Zhang (2019) and Z. Zhang (2021); §12.1a gives Liu's (2011) cycle classes. Rests on the README's sources and the texts read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
