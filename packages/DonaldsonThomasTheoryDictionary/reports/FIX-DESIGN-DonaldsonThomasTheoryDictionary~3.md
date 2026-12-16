# FIX-DESIGN-DonaldsonThomasTheoryDictionary~3

Repair of review REV-DESIGN-DonaldsonThomasTheoryDictionary~2 (F01–F04, C01–C06). All findings
verified against the sources and applied. Files changed: `design/README.md`, `design/plan.json`,
`sources.toml` (paths relative to `packages/DonaldsonThomasTheoryDictionary/`).

## F01 (P2) — applied

4.2 "Semistable moduli": now "Let k have characteristic 0", G_d linearly reductive (ALP13 Remark
12.3), good moduli space = King's quotient (ALP13 Theorem 13.6 with Remark 13.7). The Checks using
M_d say characteristic 0. New negative Check: characteristic 2, one vertex, d = 2, BGL₂ has no good
moduli space (Sym² computation). plan.json 4.2 hypothesis updated.

## F02 (P2) — applied

4.5: new bullet "Coefficients and pushforward" defines H^n(𝔛, P), ℋ^n(p_*P) for P perverse (3.4) on
[Y/G], G special, on approximations (DM20 Propositions 2.16–2.17); two Checks. 7.1: P^W_γ glued by
BBDJS15 Theorem 2.11 (iii); H^W_γ through 4.5 (DM20 §2.2), KS11's compact-support variant named;
relative CoHA with DM20's ⊠^tw_⊕ (48); two Checks.

## F03 (P2) — applied

5.4 "Cited properties" → four bullets. Gieseker: open, proper good moduli space (AHLH23 Examples
7.25, 7.28, Theorem 7.27), S-equivalence (ALP13 Example 8.7). Bridgeland: AHLH23 Example 7.29's
three conditions and support property stated, phases (0, 1]. Tilt: openness and good moduli space
not asserted. Derived enhancement: TV07 introduction. PTK3 dropped; curve Check added.

## F04 (P2) — applied

8.1: cl : π₀(M) → 𝕄 (finite fibres, lattice, finite-fibre addition); free algebra needs G zero on
M_0; new bullets Roots (Σ, Φ⁺), Cartan matrix, Serre relations R_(m,n), n⁺; five Checks
(finiteness, ℚ-at-0 control, A₂, hyperbolic, isotropic). 8.2: 2CY assumptions glossed, generators
G_A (DHSMB §1.2, §6.4.3), BPS_(A,Lie) = n⁺; totally negative (DHSM §6) as special case.

## C01 (small correction) — applied

4.2 "King stability" → "Stability conditions": general ζ (DM20's Bridgeland condition) versus King
(Im ζ_i = 1, Re ζ_i ∈ ℚ), with the reduction for fixed d through θ(e) (compare DM20 Remark 3.2).
Pattern repaired in the Layer guide, Scope, 7.1 "Relative CoHA" and 8.2 ("μ-generic stability
condition").

## C02 (small correction) — applied

5.2 "The (b, w)-form": "no destabilising subobject" → semistable when some E[k] ∈ A_b has no
nonzero proper F with ν_(b,w)(F) > ν_(b,w)(E[k]/F), stable when none with ≥ (FT24 Definition 1.1).

## C03 (small correction) — applied

5.2 opening: ω, B rational (BMT14) or ω = αH, B = bH with real α, b (FT24 (6)–(8)); the twisted
slope is FT24's normalisation, BMT14's divided by ω³; Harder–Narasimhan filtrations justified in
both cases via μ_(αH,bH) = (μ_H − b)/α. plan.json 5.2 hypotheses updated.

## C04 (small correction) — applied

"Components" moved from 4.4 into 4.5 before "Class D"; 4.5 Needs lists 3.4 and 4.4. 4.4 drops
TopologicalKTheory T2 (Needs, plan prerequisite, contracts line and supplier entry now "(4.5,
11.3)"); its Ext Check is restated without M_α: rank χ(E, F), locally constant.

## C05 (small correction) — applied

2.3: new bullet "The reduced substack" (pullback along each smooth chart is T_red; compatible
because smooth over reduced is reduced). 2.4 Needs: "2.3 (the reduced substack X_red);
SchemeAndStackFoundations §1.22 (quasi-coherent modules and line bundles on stacks)".

## C06 (small correction) — applied

"Related roadmaps": the CountingBundlesAndHallAlgebrasOfCurves Layer 7 pointer → "No roadmap states
character quotients X//_θ G … (King's GIT construction), and 4.2 does not use them", citing ALP13
Theorem 13.6 with Remark 13.7 and DM20 §3.1.

## Checks

- **Dependency check** (command of the brief, after the last edit):

  ```
  candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
  depcheck: 36 roadmaps, 150 edges, 0 problem(s)
  ```

  No UPWARD or CYCLE line. Same edge count as before the repair: no supplier added or removed
  (TopologicalKTheory stays a supplier through 4.5 and 11.3).
- **plan.json**: statements, API lists and tests of 2.3, 4.2, 4.4, 4.5, 5.2, 5.4, 7.1, 8.1 and 8.2
  regenerated from the README; hypotheses and prerequisites edited by hand (4.4 drops
  `roadmap:TopologicalKTheory T2`; 4.5 adds `target:3.4`, `target:4.4`,
  `roadmap:MixedHodgeModulesAndIrregularHodgeTheory §1.3`; 8.2 adds `target:4.1`). Target
  prerequisites are acyclic and point backward. `validate_plan`: `[]`. Summary: "design of
  DonaldsonThomasTheoryDictionary: 12 layers, 39 targets, 166 tests, 5 gaps (5 for suppliers)". The
  README/plan comparison differs only in the locator of 0.2, which is hand-made as in earlier rounds.
- **sources.toml** `cited_for`: BBDJS15 adds 7.1; TV07 and ALP13 add 5.4; PTK3 drops 5.4; DHSM drops
  8.1 (its p. 8 is now cited from 8.2 only). Every source cited in the README is in the manifest.
- **Lean**: design stage, no `Suggested.lean`; nothing was elaborated and no `#check` was run.
- **Form**: every edited line ≤ 100 characters; no continuation line starts with a Markdown block
  marker; no LaTeX, machine path or source line number in the README or manifest.

## Adversarial pass on the new text

| statement | instances | computed values | result | change |
|---|---|---|---|---|
| 4.2 reduction of ζ to King | Q = (1 → 2), d = (1, 1), ζ_j = x_j + i | θ(e₂) = (x₁ + x₂)·1 − 2·x₂ = x₁ − x₂ ≤ 0 iff x₂ ≥ x₁, as in the slope Check; King ζ′ with θ′(e₂) = x₁ − x₂ has the same signs | ok | none |
| 4.2 good moduli space in characteristic p | one vertex, d = 2, characteristic 2 | span{x², y²} ⊂ Sym² invariant; complement xy + αx² + βy² forces β = 1 (u fixing x), α = 1 (u fixing y), α = β = 0 (diag(t, 1)) | fails without char 0 | hypothesis and negative Check |
| 4.5 perverse coefficients | 𝔸¹ × B𝔾_m, P = ℚ, p to 𝔸¹; smooth [Y/G], ℚ[dim 𝔛] | B_N = 𝔸¹ × ℙ^(M−1), (p_N)_*P_N = ⊕_(j<M) ℚ_(𝔸¹)[−2j], ℋ^(2j+1) = ℚ_(𝔸¹)[1] for all M > j; without [−rM] the degrees move by M; P_N = ℚ[dim 𝔛] | ok | none |
| 7.1 critical CoHA, W = 0 | one vertex, γ = 1 | dim 𝔐₁ = −1 = −χ_Q(1, 1); H^n(B𝔾_m, ℚ[−1]) = H^(n−1)(B𝔾_m) = H_(1,n) | ok | none |
| 7.1 relative CoHA | Jordan quiver, W = 0, d = 1 (the review's instance) | ℋ(JH_*ℚ) = ⊕_(j≥0) ℚ_(𝔸¹)[1][−2j − 1]; ℋ¹ = ℚ_(𝔸¹)[1] = BPS_1 of 8.2 | ok | Check |
| 7.1 twisted product | μ-generic ζ; L^(1/2) | ⟨d″, d′⟩ = 0 for d′, d″ of slope μ; L^(1/2) sits in degree 1 (DM20 p. 19), so L^(k/2) ⊗ F = F[−k] | ok | none |
| 5.2 twisted slope | ω = αH, B = bH | α²(H²ch₁ − bH³ch₀)/(α³H³ch₀) = (μ_H − b)/α | ok | none |
| 5.2 strict inequality | I_p ⊂ O_X → O_p on A_b | ν(O_p) = +∞, so I_p does not destabilise O_X under ">" against the quotient, as FT24 p. 5 says | ok | C02 |
| 5.4 Bridgeland conditions | curve, Z = −deg + i·rank, Γ = ℤ² | Z injective on Γ ⊗ ℝ gives the support property; a torsion subsheaf has phase 1, so class (1, d) gives line bundles = Pic^d | ok | Check |
| 5.4 tilt stability | AHLH23 Examples 7.25–7.29 | none treats weak stability conditions | not asserted | F03 |
| 8.1 roots | A₂ form on ℕ² | (m, m) = 2(m₁² − m₁m₂ + m₂²): 2 at e₁, e₂, e₁ + e₂, ≥ 6 elsewhere; Σ = Φ⁺ = {e₁, e₂}; n⁺ has ℚ in e₁, e₂, e₁ + e₂ (𝔰𝔩₃) | ok | Check |
| 8.1 roots | ℕ with −2mn; ℕ with 0 | difference 2 − 2s + 4Σ_(i<j) m_i m_j ≥ 2(s − 1)², so Σ = ℕ_(≥1); zero form: 2 ≯ 4, Σ = {1}, n⁺ = G abelian | ok | Check |
| 8.1 free algebra | M = ℕ, G = ℚ at 0; π₀ = ℤ with G at ±1 | infinite rank at 0; ℤ excluded because (k, −k) is an infinite fibre of the addition | fails without hypotheses | G zero on M_0, conditions on 𝕄 |
| 8.2 2CY generators | ℂ[x, y]-modules, K(A) = ℕ | χ(O_p, O_p) = 1 − 2 + 1 = 0; Σ = {1}; G_(A,l) = (u_l)_*ℚ_(𝔸²)[2]; BPS_(A,Lie) abelian | ok | Check |
| 8.2 totally negative | (E, F) < 0 | every a_(m,n) < 0: no real or isotropic roots, no Serre relations, free Lie algebra | ok | none |
| 2.3 reduced substack | φ : T′ → T smooth | T′ ×_T T_red smooth over a reduced scheme, so reduced, with the points of T′ | ok | none |
| 4.4 Ext rank | curve of genus g, E = F = O_X | χ(O_X, O_X) = 1 − g | ok | none |

## Supplier citations of the changed sections

Checked on main, and for QuasicoherentSheavesOnPrestacks in its board package (it is in the merge
order). "Read" means the statement was read; "heading" that the section and its title were
confirmed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes, headings: stacks, algebraic stacks, inertia, quotient stacks | — |
| 2.4 | SchemeAndStackFoundations §1.22 | yes | yes, heading: quasi-coherent modules on stacks | X_red now from 2.3 (C05) |
| 2.4 | SchemeAndStackFoundations §2.11 | yes | yes, heading: Hilbert 90, Kummer sequences | μ₂-torsors |
| 2.4 | AlgebraicVectorBundles §§3.1–3.2; ComplexManifolds §7.5 | yes | yes, headings | unchanged |
| 4.2 | QuiverRepresentations §0.1, §1.1; SchemeAndStackFoundations §1.17, §1.21; ZigzagPreprojective §6.1 | yes | yes, headings | good moduli spaces remain gap good-moduli-space |
| 4.4 | SchemeAndStackFoundations §2.18; SchemeKTheoryOperations §1.3; AlgebraicModuliForArithmeticGeometry §5.1, §7.3; ComplexComparisonPartII §C3.2c | yes | yes, headings | TopologicalKTheory T2 no longer cited (C04) |
| 4.5 | QuasicoherentSheavesOnPrestacks §2.1 | yes (board package) | yes, heading: prestacks and their points | — |
| 4.5 | EtaleHomotopyTypes §5.2; AlgebraicTopology Layers 2 and 6, §8.8; CharacteristicClasses C3.2, C5.2; TopologicalKTheory T2 | yes | yes, headings | — |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes, heading: constructible complexes and the six operations | pushforward, external product |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes | yes, read: perverse t-structure and perverse cohomology pH^j | new citation (F02) |
| 5.2 | BridgelandStability §7.1, §7.2; EtaleDualityAndPerverseSheaves §2.3 | yes | yes, headings: torsion pairs and tilts | — |
| 5.2 | SchemeAndStackFoundations §5.8; AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.2, §1.7 | yes | yes, headings | — |
| 5.4 | BridgelandStability §0.1, §1.2, §2.2, §3.1 | yes | yes, headings: slicings, t-structures of a slicing, pre-stability conditions, support property | — |
| 7.1 | QuiverRepresentations §4.1; GrothendieckEulerForms §5.8; AlgebraicTopology Layer 6 | yes | yes, headings | — |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes | yes, read: perverse sheaves | — |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes | yes, read: intermediate extension, hence intersection complexes | — |

## Notes for the maintainer

- No supplier, gap or dependency edge was added or removed. Character quotients X//_θ G (King's
  GIT construction) are stated by no roadmap on main or in the board packages;
  CountingBundlesAndHallAlgebrasOfCurves only requests them. 4.2 does not need them.
- plan.json names changed (design stage, so nothing cites them yet): 4.2 `kingStability` →
  `stabilityConditions`; 4.4 `components` moved to 4.5; 5.4 `citedProperties` → `giesekerModuli`,
  `bridgelandModuli`, `tiltLoci`, `derivedEnhancement`; 8.2 `totallyNegative2CYCategories` →
  `twoCalabiYauCategories`, `generators`, `BPSLieAlgebraSheaf`; new `reducedSubstack` (2.3),
  `perverseCoefficients` (4.5), `roots` and `cartanMatrix` (8.1). Test renames: 4.2
  `q_1_2_d_1_1_king` → `q_1_2_d_1_1_slope`; 4.4 `ext_restricted_m_m_has` → `ext_rank_euler_pairing`;
  8.1 `if_bilinear_form_vanishes_two` → `serre_relation_a_zero_commute`.
- 8.2 takes DHSMB's Assumptions 1–5 and 7 as hypotheses, glossed in one sentence, and adds the
  conditions of 8.1 on K(A) as hypotheses; DHSM §1.2.5's generators (components in Σ_A) are
  mentioned for comparison only, without a claim that the two descriptions agree.
- The review was read as data; it contains no instruction-like text.
