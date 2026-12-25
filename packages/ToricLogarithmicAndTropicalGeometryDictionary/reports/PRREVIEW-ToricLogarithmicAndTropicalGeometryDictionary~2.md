# Review of ToricLogarithmicAndTropicalGeometryDictionary (pull request #9040 at d2650db)
**Verdict:** accepted

**Summary.** Accepted: no findings. The two statements of `Suggested.lean` are true as written (both proved by hand below), every sampled locator holds, the supplier addition ConeComplexesAndSubdivisions §2.5 is sound, and all 75 supplier citations resolve to sections that state what is used. The head is the one the previous review read, and that review's first small correction is withdrawn: Gross–Siebert (1.5) and Chan–Leung–Ma, Definition 2.15, print `D(μ, ρ, v)` as a stacked fraction, which a text extraction flattens into a product, so 4.1 agrees with both sources and needs no change. There are two small corrections and two format notes, none blocking; one point (two wrong entries in the errata register) is left for a human.

## C01 — The description says the four groups are independent, but 5.2 needs 1.1

The description says "The roadmap has four independent groups." The README's Summary says the groups are independent "except that 5.2 identifies Artin cones with toric stacks of 1.1", and the *Needs* line of 5.2 lists 1.1. A correct sentence would be: "The roadmap has four groups, independent except that the Artin cones of 5.2 are toric stacks of 1.1."

## C02 — The Summary's opening does not name the results the dictionary serves

A reader of the Summary learns that the roadmap is a dictionary for "recent work" but not for which results; these are named only under Downstream consumers, near the end (virtual resolutions of toric subvarieties, KSBA moduli of log Calabi–Yau surfaces, smoothing of maximally degenerate Calabi–Yau spaces, intrinsic mirror symmetry, Noether–Lefschetz cycles, δ-forms on Lubin–Tate spaces, complex structure limits of Calabi–Yau metrics). One clause in the first two sentences naming them, as mathematics and with no roadmap named since none states them, would do; the description's summary block already has that list.

## N01 — The addition ConeComplexesAndSubdivisions §2.5 adds no References entry for Geraschenko–Satriano and no Downstream-consumers entry for this roadmap

That README keeps both lists. The unit cites the paper in full inline, so only the bookkeeping is missing: one line in each list.

## N02 — Layer 8's Dependencies paragraph ends with a negation

"8.3–8.4 use nothing from 7.1–8.2" stands inside the paragraph that is read for section ids. It would be better as a sentence after the paragraph, or dropped.

## Verified sound

| statement | instances tried | values computed (README / check) | result |
|---|---|---|---|
| 3.1 `exists_fanRing_projections` | relations of `fanRing` under `π_σ`; empty C; non-closed cones; `i` not injective | `p+q ∈ σ∩τ` face of τ forces `p, q ∈ σ` (`IsFaceOf`, `a = 1`); empty C gives zero ring; finite C gives maximal cones | true |
| 4.4 `exists_localModel_centralFibre` | `max(0, m)` on the fan of `ℙ¹`; empty C; kernel | subadditivity from `l_σ ≤ φ`; equality iff common cone; `k[x,y,q]/(xy − q)`; empty C makes `hq` unsatisfiable; kernel `q·k[P]` | true |
| 3.4 `IsStrictlyConvexOnFan` | `max(0,x)`, `min(0,x)` on `ℙ¹` fan | `l = id` on `ℝ≥0`, `m < 0 = φ(m)` holds; `min(0,x) = 0 < x` fails | determines the object |
| Docstring: headlines not statable | pins searched for algebraic stacks, log schemes, superforms | no algebraic or Deligne–Mumford stacks, coarse spaces, log structures on schemes, bigraded superforms at the pins | docstring right |
| 1.1 general case | `β : ℤ → ℤ⊕ℤ/2`, `1 ↦ (1,1)`; `ℙⁿ`; empty fan | dual `(x,y) ↦ (x+y, 2y)`, `H⁰ = 0`, `H¹ = ℤ/2`, `L^* ↦ 0`; coker `β^* = ℤ`; `X(∅) = ∅ ≠ T_N` | holds; GS Defs 2.14–2.16 agree |
| 1.3 fantastacks, toric DM stacks (sample) | `ℙ(1,2)`; zero-cone chart with `J = {2}`, `{1}`; `ℤ⊕ℤ/3`; `ℤ⊕ℤ/2` | weights `(1,2)`, stabilizer `μ₂` at `[0:1]`; `K = 1` vs `μ₂`, both give `𝔾_m`; BCS Ex. 3.6 `β₂`; BCS Ex. 3.5 `[6 4]` | holds; GS Def 4.1, Rem 4.2–4.3, 2.17; BCS §3, Lem 3.1, Props 3.2, 3.7, 4.3 |
| 3.2 fan structures (sample) | vertex requirement; Def 1.1 (i)–(iii); Def 1.2 (i)–(ii); Δ for bounded cells | GS-F §1.1 requires a vertex; three conditions and equivalence match; chains `τ₁ ⊊ ⋯ ⊊ τ_(n−1)` match | holds |
| 3.3 κ convention | focus-focus loop `v₊ → {u>0} → v₋ → {u<0} → v₊` | crosses above left to right: transport is `T(u,v) = (u, v−u) = m + ⟨m,du⟩(0,−1)`, so `κ = 1` | holds; ScatteringDiagrams §6.3 agrees |
| 3.6 hexagon Check | differences `a_(i+1) − a_i` against edges; `−a_i` in corner cones; edge `(2,1)–(2,2)` | κ = (1,−1,1,1,−1,1); convex union shown directly; diamond; ray (1,1) interior to cone((1,0),(0,1)); segment `(0,−1)–0` not a face | holds |
| 3.7 simplicity (sample) | CLM Defs 2.9, 2.10; GS I Def 1.60, Rem 1.61 (3); dimension two, κ = 1, 2 | "if and only if", nonempty sets in CLM; implication, `p ≥ 0`, `1 ≤ dim τ ≤ n−1` in GS I; segment of length κ elementary iff κ = 1 | holds |
| 4.1 open gluing data (sample) | positions of the glyphs of GS-F (1.5), printed p. 23, and CLM Def 2.15, printed p. 15; `μ = 2^a`, `m = (0,−1), (1,−1)` | numerator and denominator on separate baselines in both; quotient 1, 1, product 1, 4 | README and both sources agree: quotient |
| 4.2 `X₀` (sample) | standard reflexive simplex; circle of `l = 2` segments | vertex fan of `ℙ^(n−1)`, `k[x₁..x_n]/(x₁⋯x_n)`, `n+1` copies of `ℙ^(n−1)`; two curves meeting in two points | holds; GS-F Constr. 1.17 |
| 5.1 log stacks (sample) | GS13 §1.1 after Def 1.5; AW §1.5, Prop 2.2.1 | Olsson Def 5.1, Cor 5.8 recalled there; `Hom(X, 𝒜_ℕ) = Γ(M̄_X)` | holds (Olsson itself not read) |
| 5.3 log curves (sample) | GS13 Def 1.3, Thm 1.1, Rem 1.2, 1.4, Def 1.5; node over trivial log point | three models and `ρ_q ≠ 0` match; `Q = 0` admits no `ρ_q ≠ 0` | holds |
| 5.4 tropicalization (sample) | ACGS §2.2.1, (2.5); infinite disjoint union of points | strata, cones `σ_Z`, arrows with inverses, finite automorphism groups match; infinite diagram of zero cones | holds |
| 5.5 tropical maps (sample) | ACGS Def 2.22, Lem 2.21, (2.12)–(2.13), Def 2.61; one edge, `ℓ = s`, slope 2 | lengths in `Hom(ω_ℤ, ℕ)∖0`, concave leg lengths, simple Σ, framed types match; `h_s(v₂) = 2s` | holds |
| 6.1 punctured curves (sample) | ACGS Def 2.1, 2.11, Ex 2.12; generator `(1,−1)` over `ℕ` | conditions (1)–(2) match; stalk inside `{(n,m) : m ≥ 0 if n = 0}` | holds |
| 6.4 basic monoid | ACGS (2.16), remark after Def 2.33 | only `V_η`, `ℓ_q` enter; source says punctures play no role | README right |
| 7.2 weights, balancing (sample) | Mihatsch Defs 2.7–2.13, 2.30, 2.34; `f(x) = 2x`; tropical line | `f(μ) = |det f| μ = 2μ`; `(−1,0)+(0,−1)+(1,1) = 0` | holds |
| 7.3 sign of `dT` | `[α]` with Stokes; half-line | `(−1)^(deg α+1)` twice gives `d′[α] = [d′α]`; `d′[ℝ≥0](g d″x) = g(0)` | holds; Mihatsch (2.29) |
| 7.5 wedge product (sample) | lines `(1,0)`, `(1,2)`; `L ∩ (L+v)` | `|det| = 2`; one point with `|det| = 1` | holds; Jensen–Yu Def 2.4, Prop 2.7 |
| 8.1 δ-forms on Berkovich spaces (sample) | Mihatsch Def 3.8, (3.8), Cor 3.11, Def 4.2, Ex 3.10; tripod | `ζ_(0,r)`, `ζ_(1,r)` ↦ `−log r`; `r > 1` ↦ `−2 log r`: two to one over `(0,∞)` | holds |
| 8.2 integral (sample) | Mihatsch Def 2.13 (3), Cor 4.9, Def 4.10; `H + v` against the tropical line, `v = (0, ±ε)` | one point on `e₁+e₂` or `−e₂`, `|det| = 1`; `t ↦ t²` gives `2∫φ` | holds |
| 8.3 normalisation | `D = m(𝒳_red − 𝒳_k)`; `t^a ω` | `μ_E = μ^MN − mN_E`, so `wt = wt^MN − m`; shift `aN_E/N_E = a` | holds |
| 8.4 essential skeleton (sample) | MN Def 4.6.2, Prop 4.6.3, (4.6.4), Ex 4.5.6; NX (2.3.1)–(2.3.4), Thm 3.3.3 | `Sk(X_K) = Sk(𝒳)` for a good minimal dlt-model, `K_X` semi-ample; `I_n`: reduced fibre, weight 0 here, 1 in MN | holds |
| Conventions, superform integral | `r = 2` reordering | `(−1)^(r(r−1)/2) = −1` | holds |
| ConeComplexesAndSubdivisions §2.5 (addition) | `1 ↦ (1,1)` in `ℤ⊕ℤ/2`; multiplication by 0; `β^*` injective iff coker finite | coker `ℤ/2` by `(a,b) ↦ b−a`; coker ℤ; `Hom(coker β, ℤ) = 0` iff finite | holds; locators are the consumer's |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ConeComplexesAndSubdivisions §2.5 | yes (added here) | yes | stacky fans, strictness, morphisms |
| 1.1 | WeilConjectures §6.2 | yes | yes | any ring, empty fan empty, base change, torus grading |
| 1.1 | GroupSchemesOverABase §1.1 | yes | yes | `D_S(M)` |
| 1.1 | GroupSchemesOverABase §1.4 | yes | yes | kernel `D(M/φ.range)`; faithfully flat for injective φ |
| 1.1 | SchemeAndStackFoundations §1.21 | yes | yes | `[X/G]` as torsors with equivariant maps |
| 1.2 | AnalyticToricGeometryPartII §1.3 | yes | yes | `φ_q`, coefficients fixed |
| 1.2 | ConeComplexesAndSubdivisions §2.5 | yes | yes | multiplication by ℓ |
| 1.3 | ConeComplexesAndSubdivisions §2.4 | yes | yes | `φ_ab⁻¹(N′_b) = N′_a` |
| 1.3 | ConeComplexesAndSubdivisions §2.5 | yes | yes | non-strict stacky fans |
| 1.3 | SchemeAndStackFoundations §1.21 | yes | yes | Deligne–Mumford iff unramified stabilizers; root stacks |
| 1.3 | SchemeAndStackFoundations §1.23 | yes | yes | `IsCoarseModuliSpace` |
| 1.3 | WeightedBlowUps §0.3 | yes | yes | finite M: coarse space, every base change |
| 1.3 | WeightedBlowUps §7.1 | yes | yes | β surjective, kernel `ℤ^(E(𝔞))`, `J_Σ` |
| 1.3 | GroupSchemesOverABase §1.4 | yes | yes | |
| 1.3 | WeilConjectures §6.2 | yes | yes | |
| 2.1 | WeightedBlowUps §0.2 | yes | yes | heading and scope read |
| 2.1 | WeightedBlowUps §0.3 | yes | yes | QCoh on `[Spec A/D(M)]` = graded modules |
| 2.1 | WeightedBlowUps §7.1 | yes | yes | `J_Σ` (comparison) |
| 2.1 | SchemeAndStackFoundations §1.22 | yes | yes | quasi-coherent modules on stacks |
| 2.1 | GroebnerGeometry §4.10 | yes | yes | `ℙᴺ_A`, any ring |
| 2.1 | MinimalModelProgramDictionary §5.1 | yes (open head) | yes | Cox rings, finitely generated class group |
| 3.1 | ScatteringDiagrams §1.1 | yes | yes | *IsConical*, common lineality |
| 3.1 | ToroidalEmbeddings §1.1 | yes | yes | `A_(P,R) = Spec R[P]` |
| 3.2 | ScatteringDiagrams §1.1 | yes | yes | |
| 3.2 | ScatteringDiagrams §1.5 | yes | yes | *PolyhedralGluing*: Hausdorff, locally finite, one common face |
| 3.2 | ScatteringDiagrams §1.6 | yes | yes | facet maps |
| 3.2 | ConeComplexesAndSubdivisions §7.1 | yes | yes | convention witness `[0,1]` |
| 3.2 | ConeComplexesAndSubdivisions §9.1 | yes | yes | two segments glued at both ends |
| 3.3 | ScatteringDiagrams §1.5 | yes | yes | holonomy |
| 3.3 | ScatteringDiagrams §6.3 | yes | yes | identity below, `T(u,v) = (u, v−u)` above |
| 3.4 | ConeComplexesAndSubdivisions §4.1 | yes | yes | additive form; absolute convexity Checks |
| 3.4 | ConeComplexesAndSubdivisions §7.3 | yes | yes | `P_ψ`, normal fan Σ |
| 3.4 | ScatteringDiagrams §1.5 | yes | yes | |
| 3.7 | ScatteringDiagrams §1.5 | yes | yes | |
| 4.3 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | étale log structures |
| 4.3 | ScatteringDiagrams §4.4 | yes | yes | *SlabAlgebra* `XY − q`, `q_b = z^(κ_b) f_b` |
| 4.3 | ScatteringDiagrams §6.3 | yes | yes | `q = t(1+w)` (Check) |
| 4.4 | ToroidalEmbeddings §1.1 | yes | yes | toric log structure |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | inverse image log structures |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.3 | yes | yes | log smooth morphisms |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.4 | yes | yes | divisorial log structures (4.4 states its own by a chart) |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | characteristic monoids |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.2 | yes | yes | strict morphisms |
| 5.1 | SchemeAndStackFoundations §1.18 | yes | yes | stacks in groupoids |
| 5.1 | SchemeAndStackFoundations §1.19 | yes | yes | algebraic and Deligne–Mumford stacks |
| 5.2 | ToroidalEmbeddings §1.1 | yes | yes | |
| 5.2 | ToroidalEmbeddings §3.4 | yes | yes | `Σ_X` |
| 5.2 | CrystallineCohomology §CR.5:log-algebra.3 | yes | yes | |
| 5.3 | CrystallineCohomology §§CR.5:log-algebra.1–CR.5:log-algebra.3 | yes | yes | |
| 5.4 | ConeComplexesAndSubdivisions §6.1 | yes | yes | finite diagrams; 5.4 says where it goes beyond |
| 5.4 | ToroidalEmbeddings §3.4 | yes | yes | |
| 5.4 | ToroidalEmbeddings §8.1 | yes | yes | nodal cubic, cone over a circle |
| 5.5 | ConeComplexesAndSubdivisions §1.1 | yes | yes | cone complexes |
| 5.5 | ConeComplexesAndSubdivisions §6.1 | yes | yes | |
| 5.5 | TropicalAndBerkovichArithmetic §3.1 | yes | yes | metric graphs with vertex genus |
| 6.1 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 6.3 | ToroidalEmbeddings §3.2 | yes | yes | Kato fans |
| 6.6 | SchemeAndStackFoundations §1.18 | yes | yes | |
| 7.2 | TropicalAndBerkovichArithmetic §4.4 | yes | yes | balancing; nonprimitive-normal Check |
| 7.2 | ScatteringDiagrams §1.1 | yes | yes | rational polyhedra |
| 7.4 | TropicalAndBerkovichArithmetic §4.4 | yes | yes | |
| 8.1 | TropicalAndBerkovichArithmetic §0.22 | yes | yes | Berkovich analytification |
| 8.1 | TropicalAndBerkovichArithmetic §4.1 | yes | yes | `⟨trop x, u⟩ = −log|χ^u(x)|` |
| 8.1 | TropicalAndBerkovichArithmetic §4.4 | yes | yes | |
| 8.2 | TropicalAndBerkovichArithmetic §4.1 | yes | yes | |
| 8.3 | NormalizedLinksAndModelFunctions §2.4 | yes (open head) | yes | models, generic fibre |
| 8.3 | NormalizedLinksAndModelFunctions §3.1 | yes (open head) | yes | divisorial points |
| 8.3 | NormalizedLinksAndModelFunctions §5.1 | yes (open head) | yes | dual complexes |
| 8.3 | NormalizedLinksAndModelFunctions §5.4 | yes (open head) | yes | sncd-models, `Sk(𝒳)`, `ρ_𝒳` |
| 8.3 | TropicalAndBerkovichArithmetic §0.22 | yes | yes | |
| 8.4 | MinimalModelProgramDictionary §0.4 | yes (open head) | yes | dlt pairs |
| 8.4 | MinimalModelProgramDictionary §3.2 | yes (open head) | yes | dlt modifications |
| 8.4 | NormalizedLinksAndModelFunctions §5.1 | yes (open head) | yes | |
| 8.4 | NormalizedLinksAndModelFunctions §5.4 | yes (open head) | yes | |

- Earlier review (same head): it raised no finding. Its C01 is withdrawn: in gross-siebert-real-affine-complex (line 832) and chan-leung-ma-fukaya-conjecture (line 723) the text extraction shows `μσ(m)μσ′(m′)`, but in both PDFs the glyphs of `μ_σ(m)` sit about 7 points above the baseline of `D` and those of `μ_σ′(m′)` about 7 below: a fraction. Its C02, N01 and N02 are unrepaired and are C01, N01 and N02 above.
- Source locators checked against the text: about 90, in 13 sources (geraschenko-satriano-toric-stacks-i lines 283–520 and 672–690; borisov-chen-smith-toric-dm 229–356 and 461–470; gross-siebert-real-affine-complex 286–480 and 728–837; gross-siebert-log-degeneration-data-i 1595–1680, 4055–4075, 4693–4735; chan-leung-ma-fukaya-conjecture 330–341, 457–545, 627–636, 716–735; gross-siebert-log-gw 134–300; abramovich-wise-birational-invariance 155–165 and 276–385; acgs-punctured-log-maps 383–440, 576–625, 778–975, 1204–1263, 2118–2138; mihatsch-delta-forms-lubin-tate 252–285, 676–830, 1341–1380, 1563–1567, 2096–2140, 2784–2800, 3087–3125; jensen-yu-stable-intersections 67–69; nicaise-xu-essential-skeleton 195–215 and 409–475; mustata-nicaise-weight-functions 1289–1320). All hold.
- Library declarations opened at the pins: Mathlib `PointedCone.IsFaceOf` (Mathlib/Geometry/Convex/Cone/Face/Basic.lean; its field is `a • x + y ∈ F → x ∈ F` for `x, y ∈ C`, `0 < a`), `Distribution`, `TestFunction`, `integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`, `GlueData`; Tau Ceti `Toric.Fan`, `Toric.FanHom`, `Fan.bot_mem`, `Fan.isOpenImmersion_denseTorusι`, `Fan.nsmulHom`, `nsmulHom_mul`, `stanleyReisnerIdeal`, `IsNonface`, `tangentLatticeChange` over `integralAffineGroupoid`, `IsIntegralLattice.extend`, `PrestableMap`, `IsStableMap`, `PointedPrestableFamily`. All exist.
- Automatic checks, run again: the dependency check prints `depcheck: 137 roadmaps, 677 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s)`, with MinimalModelProgramDictionary and NormalizedLinksAndModelFunctions read at the heads of the open pull requests that add them. Elaboration with `lake env lean`: two `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `aesop`) on a copy of the file: both theorems stay open, so neither is padding. The elaborated types of the five declarations carry every binder the README statements need.
- Downstream use: `exists_localModel_centralFibre`, 8 clauses: field → Mathlib; lattice map `i` → Mathlib; finite cones meeting in faces → `PointedCone.IsFaceOf`; convex support → `Convex`; strictly convex integral φ → `IsStrictlyConvexOnFan` (3.4); `k[P_φ]` → `localModelAlgebra` (4.4); q → `AddMonoidAlgebra.single`; surjection onto `fanRing` (3.1) with kernel `(q)` → `RingHom.ker`, `Ideal.span`.
- Downstream use: virtual resolutions of length at most `dim X` (Hanlon–Hicks–Lazarev, from Downstream consumers), 6 clauses: smooth projective toric X → WeilConjectures §6.2 and 1.1; Cox presentation → 2.1; graded module → 2.1; sheafification → 2.1 through WeightedBlowUps §0.3; virtual resolution and length → 2.2; `dim X` → WeilConjectures §6.2. Not statable at the pins; the docstring names Layer 2. Downstream use: smoothing of `X₀(B, P, s)` (Chan–Leung–Ma), 6 clauses: integral tropical manifold → 3.2; positive → 3.5; strongly simple → 3.7; open gluing data with lifting condition → 4.1; `X₀` → 4.2; log structure from slab functions → 4.3–4.4.
- Filed text: 26 definition sections and the scope, rules and sources paragraphs compared; departures: none. Rows recorded as corrected were checked: the dense torus needs Σ nonempty (computed); the vertex requirement (gross-siebert-real-affine-complex line 290); components meeting in several strata (circle of two segments); punctures absent from the basic monoid (acgs-punctured-log-maps lines 1255–1257); the whole skeleton of a good minimal dlt-model (nicaise-xu-essential-skeleton line 467). The filed citation of AlgebraicGromovWittenTheory §3.1 is carried as the Tau Ceti declarations for stable maps, which exist at the pin.
- Overlap check: read ConeComplexesAndSubdivisions, ToroidalEmbeddings, ToroidalSemistableReduction, ToricWeakFactorization and NormalizedLinksAndModelFunctions; shared objects and owners: stacky fans (ConeComplexesAndSubdivisions §2.5, added here), generalized cone complexes (ConeComplexesAndSubdivisions §6.1), toric log schemes and `Σ_X` (ToroidalEmbeddings), models and skeleta (NormalizedLinksAndModelFunctions, which leaves weight functions to others); all cited. A search of every README on main for toric stacks, Artin fans, punctured log maps, superforms, δ-forms, integral tropical manifolds, open gluing data, virtual resolutions and the two skeleta finds only bibliography entries; ownership against open pull requests rests on the overlap report, which lists no shared object.

Source independence: 22 passages compared with 12 sources; nothing shared beyond forced formulas, standard names and hypothesis lists. Largest shares acgs-punctured-log-maps, 40 of about 250 locators, and mihatsch-delta-forms-lubin-tate, 38; contents compared with both: independent (Layers 5–8 mix five further sources each, and their order is forced by the *Needs* chains 7.1 → 7.5 → 8.2 and 5.3 → 6.6).

Research link: Layers 3–4 are the Gross–Siebert data (2011) with which Chan–Leung–Ma (2025) smooth maximally degenerate Calabi–Yau spaces; Layers 5–6 the punctured maps of Abramovich–Chen–Gross–Siebert behind intrinsic mirror symmetry (Gross–Siebert 2026); Layers 7–8 Mihatsch's δ-forms (2024) and Mustaţă–Nicaise weight functions. Rests on the README's Downstream consumers and the sources read.

Scope: mainstream mathematics — headline facts in Gross–Siebert, Ann. of Math. 174 (2011), and Chan–Leung–Ma, Forum Math. Pi 13 (2025), both verified (arXiv journal reference; publisher's page); other notions in Trans. AMS 367 (2015), JAMS 18 (2005), Duke 173 (2024), by manifest record. No cited author matches the pull request's author.

## Not verifiable

- Olsson, *Logarithmic geometry and algebraic stacks* (Definition 5.1, Corollary 5.8, Proposition 5.17, §5): recorded as paywalled; only its recollection in gross-siebert-log-gw §1.1 and abramovich-wise-birational-invariance §2.2 was read.
- Locators outside the sample were not opened: Yang Li §2.3, Chambert-Loir–Ducros, Gubler, Lagerberg, Gubler–Künnemann, Kim, Cox, Berkesch–Erman–Smith, Hanlon–Hicks–Lazarev, Abramovich–Chen, Mustaţă–Nicaise §§4.2–4.4.
- "Gross and Siebert also use strong simplicity" (3.7, carried from the filed text): the only support read is Chan–Leung–Ma's remark after Definition 2.9 that the stronger condition is needed to apply a later Gross–Siebert theorem.
- No PDF page could be rendered; the fraction in the two definitions of `D(μ, ρ, v)` was read from glyph coordinates.

## Source issues

- **Misprint** in chan-leung-ma-fukaya-conjecture at (2.5), printed p. 11: the source says σ ranges over the cells of dimension n−1 containing ω; it should be the maximal cells, between which the vectors `n^(σ₀σ)_ω` of (2.1) are defined; affects nothing.

## For the human reviewers

- The previous review's report lists two misprints (Gross–Siebert (1.5), Chan–Leung–Ma Definition 2.15: product for quotient). Both sources print a fraction; if those entries reached the errata register, they should be removed.
