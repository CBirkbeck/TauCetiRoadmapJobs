# Review of ToricLogarithmicAndTropicalGeometryDictionary (pull request #9040 at d2650db)
**Verdict:** accepted

**Summary.** Accepted: no findings. The two headline facts stated in `Suggested.lean` (the fan ring of a finite family of cones meeting in faces embeds into the monoid algebras of its maximal cones; the local model's algebra modulo `q` is the fan ring) are true as written, every sampled locator holds at the theorem, page and hypotheses cited, and the supplier addition ConeComplexesAndSubdivisions §2.5 (stacky fans) is sound. There are two small corrections: 4.1 attributes its quotient formula for `D(μ, ρ, v)` to two sources that print a product, and the description calls the four groups independent. There are also two format notes. None of them blocks, and nothing is left for a human to decide.

## C01 — 4.1 cites Gross–Siebert and Chan–Leung–Ma for the quotient `D(μ, ρ, v) = μ_σ(m)/μ_σ′(m′)`, but both print a product

A reader who opens the locator finds a formula different from the README's and may take the README to be wrong. Gross–Siebert, *From real affine geometry to complex geometry*, Definition 1.20, equation (1.5) (printed p. 23), and Chan–Leung–Ma, Definition 2.15 (printed p. 15), both write `D(μ, ρ, v) := μ_σ(m)μ_σ′(m′)`. The README's quotient is the right reading. Replacing m by `m + a` with `a ∈ Λ_ρ` multiplies the product by `μ(a)²`, and twisting μ by a homomorphism `χ : Λ_v → k^×` multiplies it by `χ(m)²`. That contradicts both sources' own claims of independence, and the README's second Check of 4.1 (line 827, with values 1 and 4) shows it. The smallest repair is a clause after the locator in 4.1 (line 806), for instance: "(both sources print the product `μ_σ(m)μ_σ′(m′)`; only the quotient is independent of m, as the second Check shows)".

## C02 — The description says the four groups are independent, but 5.2 needs 1.1

The description says "The roadmap has four independent groups." The README's Summary (lines 45–46) says the groups are independent "except that 5.2 identifies Artin cones with toric stacks of 1.1", and 5.2's *Needs* line lists 1.1. A correct wording would be: "The roadmap has four groups, independent except that the Artin cones of 5.2 are toric stacks of 1.1."

## N01 — The ConeComplexesAndSubdivisions addition (§2.5) adds no References entry for Geraschenko–Satriano and no Downstream-consumers entry for this roadmap

Both lists exist in that README (`## Downstream consumers`, line 1539; `## References`, line 1722). The unit cites the paper in full inline, so nothing is lost but the bookkeeping. One line in each list would complete it.

## N02 — Layer 8's Dependencies paragraph ends with a negation

The paragraph ends "8.3–8.4 use nothing from 7.1–8.2" (line 1878). Tools read Dependencies paragraphs for section ids, and a negation there reads as a list of ids. It would be better as a sentence after the paragraph, or dropped.

## Verified sound

| statement | instances tried | values computed (README / check) | result |
|---|---|---|---|
| 1.1 non-strict toric stack | Σ the ray, `β : ℤ → ℤ ⊕ ℤ/2`, `1 ↦ (1,1)` | dual `(x,y) ↦ (x+y, 2y)`: `H⁰ = 0`, `H¹ = ℤ/2`, `L^*` maps to 0 / GS Def 2.14 same | `𝔸¹ × Bμ₂` holds |
| 1.1 dense torus | empty fan; zero cone; any ring R | `X(∅) = ∅` vs `T_N ≠ ∅`; `χ^m` a nonzerodivisor, so lies in no minimal prime | holds for Σ nonempty |
| 1.1 G_β, GS Defs 2.4/2.5/2.16, Rem 1.2/2.3, Ex 2.6/2.12 | non-separated line `β(a,b) = a+b` | `G_β = {(t,t⁻¹)}`, free / GS Ex 2.12 same | holds |
| 1.2 toric Frobenius (HHL §5 opening) | `𝔾_m`, `ℙⁿ`, `[𝔸¹/μ_m]`, `𝔽₄`, `a² = a+1` | degree ℓ, `ℓⁿ`; `ζ^m = 1`; `F₂(a) = a` vs absolute `a+1` | holds |
| 1.3 weights | `ℙ(1,2)`; `ℤ⊕ℤ/2`, `b = (2,1),(−3,0)`; `ℤ⊕ℤ/3` | `a+2b` ⇒ (1,2); minors gcd(3,4,6)=1, cross product (−6,−4,3) ⇒ (6,4); `[1 1;0 0]` | holds, BCS Ex 3.5–3.6 agree |
| 1.3 coarse route | `ℙ(1,2)` zero cone, `J = {2}` vs `{1}` | `K₀` trivial, `R[x₂^{±1}]` / `K₀ = μ₂`, `R[x₁^{±2}]`; both `𝔾_m` | holds |
| 2.1 B-torsion | `𝔾_m` (`B = S`); `ℙ¹×ℙ¹`, `S/(x₀,x₁)` | only 0 torsion; B kills it, `y₀` injective | holds |
| 3.1 `exists_fanRing_projections` | `ℙ²` fan; empty C; `i = 0`; quadrants | `xyw = 0`; zero ring; `R[N]`; π respects relations via `IsFaceOf` with `a = 1` | true |
| 3.3 κ (GS-F (1.1), (1.2)) | focus-focus, ScatteringDiagrams §6.3 facet maps, clockwise loop | `T(u,v) = (u, v−u) = m + ⟨m,du⟩(0,−1)` | κ = 1 holds |
| 3.4 `IsStrictlyConvexOnFan` | `ℙ¹` fan, `max(0,x)`, `min(0,x)`; maximal cone with lattice point 0 only | strict; `min(0,x) < x`; hypothesis unsatisfiable, as README Check says | holds |
| 3.6 hexagon Check | `a_i` differences vs edges; `−a_i` in corner cones | κ = ±(1,−1,1,1,−1,1); diamond; ray (1,1) interior to cone((1,0),(0,1)) | holds; GS I Def 1.58 needs positivity |
| 4.1 D quotient (C01) | unit squares, `μ = 2^a`, `m = (0,−1),(1,−1)` | quotient 1, 1; product 1, 4; GS-F (1.5) and CLM 2.15 print a product | README right |
| 4.4 `exists_localModel_centralFibre` | `max(0,m)`; `N = ℤ/2`, `i = 0`; `i(a,b) = a` on `ℙ¹` fan | `k[x,y,q]/(xy−q)`; `k[ℤ/2]`; `k[x,y,w^{±1}]/(xy)` | true; additive form derived from definition |
| 5.2 Artin fans (AW Def 2.3.2) | `Spec ℂ` over ℝ; `V(x²+1)`; node over log point | not an Artin fan over ℝ; two closed points; `[V(xy)/𝔾_m]`, weights (1,−1) | holds |
| 5.3 log curves (GS13 Def 1.3, Thm 1.1) | `ℙ¹_ℂ` over ℝ; `ℙ¹` marked at 0; node, trivial base | two geometric lines; no global simple-zero function; `ρ_q ≠ 0` fails | holds |
| 5.4 tropicalization (ACGS App. C) | split vs non-split nodal cubic | trivial vs swap monodromy; cone over circle vs segment | holds |
| 5.5 types (ACGS Def 2.61) | split cubic framed types; non-split, `u = (1,1)` | two types vs one, s fixes (1,1) | holds |
| 6.1–6.2 punctures (ACGS Defs 2.1, 2.14–2.15, Ex 2.19) | trivial log point; generator (1,−1); (−1)-curve | unit m ⇒ trivial; `n = 0 ⇒ m ≥ 0`; contact order −1 | holds |
| 6.4 basic monoid | ACGS (2.16) vs filed "puncture conditions" | only `V_η`, `ℓ_q`; ACGS says no role for punctures | README right (corrected F08) |
| 6.5 log stable maps (GS13 Def 1.6, 1.20, Prop 1.24) | `z^d` on `ℙ¹`; GS13 Conventions | contact d; char 0, Zariski, quasi-projective carried | holds |
| 7.2 weights (Mihatsch Defs 2.7–2.13, 2.30) | `f(x) = 2x` | `f(µ) = 2µ`; `∫ f^*η = 4∫φ(2x) = 2∫φ` | holds |
| 7.3 sign (Mihatsch (2.29)) | `[α]` with Stokes; half-line | `d′[α] = [d′α]`; `d′[ℝ≥0](g d″x) = g(0)` | holds |
| 8.2 integral (Mihatsch Def 4.10) | vertex current, `H + v`, c > 0 and c < 0 | one point of weight 1 each side; ray `−e₁ ⊂ H` dropped generically | holds |
| 8.3 weights (MN (4.2.3), 4.4.5) | reduced fibre, generator; `t^aω`, `ω^{⊗r}` | 0 vs m; shift +a, scale r in both normalisations | holds |
| Conventions, superform integral | r = 2 reordering | `(−1)^{r(r−1)/2} = −1`; Gubler 2.4 same | holds |
| Headlines not statable (docstring) | pins: stacks, coarse spaces, analytification | no algebraic/DM stacks or coarse spaces at pins; only prelog structures on rings | docstring right |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ConeComplexesAndSubdivisions §2.5 | yes (added here) | yes | stacky fans, strictness, morphisms |
| 1.1 | WeilConjectures §6.2 | yes | yes | any ring, base change, empty fan, functoriality |
| 1.1 | GroupSchemesOverABase §1.1 | yes | yes | `D_S(M)` |
| 1.1 | GroupSchemesOverABase §1.4 | yes | yes | kernel `D(M/φ.range)`, faithfully flat |
| 1.1 | SchemeAndStackFoundations §1.21 | yes | yes | `[X/G]` as torsors |
| 1.2 | AnalyticToricGeometryPartII §1.3 | yes | yes | toric power morphisms |
| 1.2 | ConeComplexesAndSubdivisions §2.5 | yes | yes | multiplication by ℓ |
| 1.3 | ConeComplexesAndSubdivisions §2.4 | yes | yes | lattice alterations |
| 1.3 | ConeComplexesAndSubdivisions §2.5 | yes | yes | non-strict stacky fans |
| 1.3 | SchemeAndStackFoundations §1.21 | yes | yes | DM via unramified stabilizers; root stacks |
| 1.3 | SchemeAndStackFoundations §1.23 | yes | yes | coarse moduli spaces |
| 1.3 | WeightedBlowUps §0.3 | yes | yes | finite M: coarse space, base change |
| 1.3 | WeightedBlowUps §7.1 | yes | yes | β surjective, kernel `ℤ^{E(𝔞)}` |
| 1.3 | GroupSchemesOverABase §1.4 | yes | yes | |
| 1.3 | WeilConjectures §6.2 | yes | yes | |
| 2.1 | WeightedBlowUps §0.2 | yes | yes | gradings and actions |
| 2.1 | WeightedBlowUps §0.3 | yes | yes | QCoh ≅ graded modules |
| 2.1 | WeightedBlowUps §7.1 | yes | yes | `J_Σ` (comparison) |
| 2.1 | SchemeAndStackFoundations §1.22 | yes | yes | QCoh on stacks |
| 2.1 | GroebnerGeometry §4.10 | yes | yes | graded sheafification on `ℙⁿ` |
| 2.1 | MinimalModelProgramDictionary §5.1 | yes (open head) | yes | Cox rings (comparison) |
| 3.1 | ScatteringDiagrams §1.1 | yes | yes | lineality, IsConical |
| 3.1 | ToroidalEmbeddings §1.1 | yes | yes | `R[P]` |
| 3.2 | ScatteringDiagrams §1.1 | yes | yes | |
| 3.2 | ScatteringDiagrams §1.5 | yes | yes | PolyhedralGluing, holonomy |
| 3.2 | ScatteringDiagrams §1.6 | yes | yes | facet maps |
| 3.2 | ConeComplexesAndSubdivisions §7.1 | yes | yes | normal-fan convention |
| 3.2 | ConeComplexesAndSubdivisions §9.1 | yes | yes | two-segment circle example |
| 3.3 | ScatteringDiagrams §1.5 | yes | yes | |
| 3.3 | ScatteringDiagrams §6.3 | yes | yes | identity below, T above |
| 3.4 | ConeComplexesAndSubdivisions §4.1 | yes | yes | additive form, absolute convexity |
| 3.4 | ConeComplexesAndSubdivisions §7.3 | yes | yes | `P_ψ` with normal fan Σ |
| 3.4 | ScatteringDiagrams §1.5 | yes | yes | |
| 3.7 | ScatteringDiagrams §1.5 | yes | yes | |
| 4.3 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 4.3 | ScatteringDiagrams §4.4 | yes | yes | SlabAlgebra `XY − q`, `q_b = z^{κ_b} f_b` |
| 4.3 | ScatteringDiagrams §6.3 | yes | yes | Check |
| 4.4 | ToroidalEmbeddings §1.1 | yes | yes | toric log structure |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | inverse image log structures |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.3 | yes | yes | log smoothness |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.4 | yes | yes | divisorial log structures |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.2 | yes | yes | strict morphisms, fs fibre products |
| 5.1 | SchemeAndStackFoundations §1.18 | yes | yes | stacks in groupoids |
| 5.1 | SchemeAndStackFoundations §1.19 | yes | yes | algebraic, DM stacks |
| 5.2 | ToroidalEmbeddings §1.1 | yes | yes | |
| 5.2 | ToroidalEmbeddings §3.4 | yes | yes | `Σ_X` |
| 5.2 | CrystallineCohomology §CR.5:log-algebra.3 | yes | yes | |
| 5.3 | CrystallineCohomology §§CR.5:log-algebra.1–CR.5:log-algebra.3 | yes | yes | |
| 5.4 | ConeComplexesAndSubdivisions §6.1 | yes | yes | finite case; 5.4 states infinite diagrams |
| 5.4 | ToroidalEmbeddings §3.4 | yes | yes | |
| 5.4 | ToroidalEmbeddings §8.1 | yes | yes | log regular pairs |
| 5.5 | ConeComplexesAndSubdivisions §1.1 | yes | yes | |
| 5.5 | ConeComplexesAndSubdivisions §6.1 | yes | yes | |
| 5.5 | TropicalAndBerkovichArithmetic §3.1 | yes | yes | metric graphs with genus |
| 6.1 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 6.3 | ToroidalEmbeddings §3.2 | yes | yes | Kato fans, characteristic monoids |
| 6.6 | SchemeAndStackFoundations §1.18 | yes | yes | fibred categories |
| 7.2 | TropicalAndBerkovichArithmetic §4.4 | yes | yes | balancing; non-primitive Check exists |
| 7.2 | ScatteringDiagrams §1.1 | yes | yes | |
| 7.4 | TropicalAndBerkovichArithmetic §4.4 | yes | yes | |
| 8.1 | TropicalAndBerkovichArithmetic §0.22 | yes | yes | |
| 8.1 | TropicalAndBerkovichArithmetic §4.1 | yes | yes | `⟨trop x, u⟩ = −log|χ^u(x)|` |
| 8.1 | TropicalAndBerkovichArithmetic §4.4 | yes | yes | |
| 8.2 | TropicalAndBerkovichArithmetic §4.1 | yes | yes | |
| 8.3 | NormalizedLinksAndModelFunctions §2.4 | yes (open head) | yes | models, generic fibres |
| 8.3 | NormalizedLinksAndModelFunctions §3.1 | yes | yes | divisorial points of models |
| 8.3 | NormalizedLinksAndModelFunctions §5.1 | yes | yes | dual complexes |
| 8.3 | NormalizedLinksAndModelFunctions §5.4 | yes | yes | sncd-models, `Sk(𝒳)`, `ρ_𝒳` |
| 8.3 | TropicalAndBerkovichArithmetic §0.22 | yes | yes | |
| 8.4 | MinimalModelProgramDictionary §0.4 | yes (open head) | yes | dlt pairs |
| 8.4 | MinimalModelProgramDictionary §3.2 | yes | yes | dlt modifications |
| 8.4 | NormalizedLinksAndModelFunctions §5.1 | yes | yes | |
| 8.4 | NormalizedLinksAndModelFunctions §5.4 | yes | yes | |

- Source locators checked against the text: about 125, in 18 sources (GS toric stacks, HHL, BCS, GS-F, GS I, CLM, GS13, AW, ACGS, AC, Kim, GS intrinsic, Mihatsch, GK, Gubler, Lagerberg, MN, NX). All hold; the GS-F/CLM product and the GS I face claim are under Source issues. Examples: geraschenko-satriano-toric-stacks-i lines 201–354, acgs-punctured-log-maps lines 408–2270 and 5443–5681, mihatsch-delta-forms-lubin-tate lines 676–1563 and 3087–3116, mustata-nicaise-weight-functions lines 147–1321.
- Library declarations opened at the pins: Mathlib `PointedCone.IsFaceOf` (Mathlib/Geometry/Convex/Cone/Face/Basic.lean), `TestFunction`, `Distribution`, `integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`, `AlgebraicGeometry.Scheme.GlueData`. Tau Ceti: `TauCeti.Toric.Fan`, `FanHom`, `Fan.nsmulHom` (`_one`, `_mul`), `Fan.bot_mem`, `Fan.isOpenImmersion_denseTorusι`, `integralAffineGroupoid`, `tangentLatticeChange`, `IsNonface`, `stanleyReisnerIdeal`, `IsIntegralLattice.extend`, `AlgebraicGeometry.PointedPrestableFamily`, `PrestableMap`, `PrestableMap.IsStableMap`, `PrestableMap.pullbackFunctor`. All exist.
- Automatic checks: dependency check `depcheck: 137 roadmaps, 677 edges, 0 problem(s)`. Section check: 0 findings (MinimalModelProgramDictionary read at the head of its open pull request at 392e33b, NormalizedLinksAndModelFunctions at 2a6a106). Elaboration with `lake env lean`: only the two `sorry` warnings. A `#check @name` file for all five declarations was re-run; every binder the README statements need is present.
- Downstream use: `exists_localModel_centralFibre`, 8 clauses: field k → Mathlib; lattice map `i : N →+ V` → Mathlib; finite cones meeting in faces → `PointedCone`, `IsFaceOf`; convex support → `Convex`; strictly convex integral φ → `IsStrictlyConvexOnFan` (3.4); `k[P_φ]` → `localModelAlgebra` (4.4); q → `AddMonoidAlgebra.single`; surjection onto `fanRing` (3.1) with kernel (q) → `RingHom.ker`, `Ideal.span`.
- Downstream use: `exists_fanRing_projections`, 5 clauses: ring R → Mathlib; family C → `PointedCone`; fan ring → `fanRing` (3.1); projections into `R[N]` → `AddMonoidAlgebra`; maximal cones → `Maximal`. Downstream use: Hanlon–Hicks–Lazarev virtual resolutions, 6 clauses: smooth projective toric X → WeilConjectures §6.2 and 1.1; Cox presentation → 2.1; graded module → 2.1; sheafification → 2.1 via WeightedBlowUps §0.3 and SchemeAndStackFoundations §1.22; virtual resolution and its length → 2.2; dim X → WeilConjectures §6.2. Not statable at the pins, and the docstring names Layer 2.
- Filed text: 27 sections compared; departures: none. The seven rows recorded as `corrected:` were checked against the README and the sources: F01 (1.1, empty fan), F01 (3.2, vertex required), F02 (4.2), RT F01 (4.4), F08 (6.4, ACGS remark after Def 2.33), C01 (5.5, ACGS (2.15) and Prop 2.57) and F06 (8.4, Nicaise–Xu Thm 3.3.3).
- Overlap check: read ToroidalEmbeddings, ConeComplexesAndSubdivisions, ToroidalSemistableReduction, NormalizedLinksAndModelFunctions and ToricWeakFactorization. Shared objects and their owners: stacky fans (ConeComplexesAndSubdivisions §2.5, added here); generalized cone complexes (ConeComplexesAndSubdivisions §6.1, which 5.4–5.5 extend to infinite diagrams); toric log schemes and `Σ_X` (ToroidalEmbeddings §§1.1, 3.4, 8.1); models and sncd skeleta (NormalizedLinksAndModelFunctions, which leaves weight functions to others). All are cited. Ownership against open pull requests was checked: a search of main and the 511 open heads finds no other owner of toric stacks, Artin fans, punctured maps, fan rings, superforms, δ-forms or weight functions.

Source independence: 14 passages compared with 9 sources (GS toric stacks, GS-F, GS13, ACGS, Mihatsch, MN, Gubler, Lagerberg, CLM); nothing is shared beyond forced formulas and hypothesis lists. The largest shares are Mihatsch and ACGS, about 40 of 287 source mentions each. Contents compared with both: independent, since the order of Layers 5–8 is forced by the Needs chains and each layer mixes several sources.

Research link: Layers 3–4 are the Gross–Siebert degeneration data (Gross–Siebert 2011) with which Chan–Leung–Ma (2025) smooth maximally degenerate Calabi–Yau spaces; Layers 5–6 are the punctured-map language of Abramovich–Chen–Gross–Siebert (2020) behind intrinsic mirror symmetry (Gross–Siebert 2026); Layers 7–8 are Mihatsch's δ-forms (2024) and Mustaţă–Nicaise weights (2015). Rests on the README's Downstream consumers and the sources read.

Scope: mainstream mathematics — headline facts in Gross–Siebert, Ann. of Math. 174 (2011), and Chan–Leung–Ma, Forum Math. Pi 13 (2025); notions from Trans. AMS 367 (2015), JAMS 18 (2005), Duke 173 (2024), Algebra Number Theory 11 (2017), Mem. EMS (2024); venues from DOIs and manifest records, publisher pages not opened.

## Not verifiable

- Olsson, *Logarithmic geometry and algebraic stacks* (Definition 5.1, Corollary 5.8, Proposition 5.17, §5): the manifest records it as uncertified (paywalled). I checked only that GS13 §1.1 and Abramovich–Wise §§1.5, 2.2 recall these statements.
- The printed form of GS-F (1.5) and CLM Definition 2.15: no PDF renderer works here. Two text extractions (layout and raw) both show a product, and C01 rests on the invariance argument.
- Locators outside the sample were not opened: Yang Li §2.3, Chambert-Loir–Ducros, Kim §5.2, Cox Theorem 2.1, Berkesch–Erman–Smith Definition 1.1, Alexeev–Arguz–Bousseau and Iribar López.

## Source issues

- **Misprint** in gross-siebert-real-affine-complex at Definition 1.20, equation (1.5), printed p. 23: the source says `D(μ,ρ,v)` is the product `μ_σ(m)μ_σ′(m′)`; it should be the quotient `μ_σ(m)/μ_σ′(m′)`, the only form independent of m and of twisting μ, as the definition claims; affects nothing.
- **Misprint** in chan-leung-ma-fukaya-conjecture at Definition 2.15, printed p. 15: the source says `D(μ, ρ, v)` is the product `μ_σ(m)μ_σ′(m′)`; it should be the quotient `μ_σ(m)/μ_σ′(m′)`; affects nothing.
- **Misprint** in chan-leung-ma-fukaya-conjecture at (2.5) and the definition of `Ď_ω(τ)`, printed pp. 11–12: the source says σ ranges over `P^[n−1]`; it should be the maximal cells `P^[n]`, between which `n^{σ₀σ}_ω` is defined; affects nothing.
- **Gap** in gross-siebert-log-degeneration-data-i at Definition 1.58, printed p. 44: the source says `Ď_e(τ)` and `Δ_e(τ)` are faces of `Ď(ω)` and `Δ(ρ)` with no hypothesis; it should assume positivity (Remark 1.59 (1)), since the README's non-positive hexagon (with boundary) violates it; affects nothing.

## For the human reviewers

- none
