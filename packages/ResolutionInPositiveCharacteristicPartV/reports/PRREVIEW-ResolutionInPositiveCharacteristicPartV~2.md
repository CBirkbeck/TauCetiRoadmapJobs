# Review of ResolutionInPositiveCharacteristicPartV (pull request #7897 at 4c4c733)
**Verdict:** accepted

**Summary.** No finding: every statement, route and Check I recomputed holds, the 15 sampled sections match the cited OAI26lib files, and the eight headline theorems elaborate, say what the README says and compose (5.4, 5.5 and 7.3 give 7.4 in Lean). The head is the one the previous review read, which had no finding; its small correction and its format note are both still open. There are two small corrections (the gloss of the T2 status, and a clash of two open pull requests over the number SchemeAndStackFoundations §4.26) and two format notes, none blocking. A human should decide on attribution for Lean declarations that follow the Apache-2.0 source closely.

## C01 — The Statuses bullet says a T2 status means OAI26lib only outlines the route, but the cited OAI26lib files prove every T2 statement

A reader planning the formalisation of 1.4(a)–(c), 2.4, 3.1–3.3, 4.4 or 4.5 would conclude that the source has no proof to follow there. The bullet under Conventions (line 55) says each status says "how far OAI26lib takes its route" and that T2 "means the route is outlined there". The cited files contain complete proofs of these statements, with no `sorry` and no axiom in any of the 32 files I read: G/MarkedAlgebra/Tilt.lean (`tilt`, `tilt_le`, `lt_tilt`, `le_weight`), G/ValuationFamily/IdealValues.lean (`hasIdealValues_of_commonMax`), S/DegreeFiltration.lean (`exists_degree_bound_of_frobenius`), S/CartierFrame/Filtration.lean (`IsDenominator.exists_filtration`), S/CartierFrame/Adaptation.lean, S/CartierFrame/Expansion.lean, G/Cox/Subdivision.lean (`exists_ray_of_degree_neg`) and G/Cox/Ampleness.lean (`Anchored.ample`, `Ample.subdivide`, `Ample.fullRank`, `Ample.hasAmpleDegree`).

In the filing, T2 marks an exact statement whose route the filing itself outlines; it says nothing about a gap in the source. The statuses stay as they are; only the bullet needs rewording, for example: "T1 means the route written here is complete; T2 means the statement is exact and its route was outlined in the filing, OAI26lib's cited files proving it; 'T1 given …' means complete given the named statements." This was the previous review's small correction and is unchanged at this head.

## C02 — Two open pull requests give SchemeAndStackFoundations §4.26 to different sections, so the six citations of that number may come to name the wrong one

The README cites SchemeAndStackFoundations §4.26 for monomial ideals (lines 42, 48, 1179, 1215, 1235 and 1276), and so do two docstrings of `Suggested.lean`. On main that layer ends at §4.25. The pull request that adds ResolutionInPositiveCharacteristic adds §4.26 as *Ideal sheaves monomial along a strict normal crossings support*; the open pull request that adds TwistedBundlesAndHermitianPencilsPartII adds §4.26 as *The embedding of a blow-up by generators of its centre*. Whichever merges second renumbers its addition and its citations. If the monomial-ideals section becomes §4.27 or later, the citations here must follow it. Citing it by its title beside the number, as line 42 already does, keeps the other five places readable through a renumbering.

## N01 — The Needs lines of 6.2 and 7.3 cite a whole layer for one section

Line 1056 cites "LocalUniformization Layer 2 (its section on …)" and line 1168 cites that and "SchemeAndStackFoundations Layer 4 (its section on …)". The Dependencies paragraphs (lines 1094 and 1215) already cite LocalUniformization §2.6 and SchemeAndStackFoundations §4.26; once those sections are on main the Needs lines could do the same. Unchanged from the previous review.

## N02 — Two docstring lines of `Suggested.lean` exceed 100 columns

Line 249 (123 columns, in the docstring of `exists_dominating_valuation`) and line 272 (103 columns, in the docstring of `cartierCoeff`).

## Verified sound

| statement | instances tried | values computed (this side / other side) | result | change |
|---|---|---|---|---|
| 1.1 weights | degree weight on k[t], f = 1+t; trivial weight | f₁ = t = lead f, W(f − lead f) = 0 < 1; (t(1+t))₂ = t² = t·(1+t)₁; (c) holds on all of K | holds | none |
| 1.2 marked algebras (sample) | marks {1}; line; marks {t, 1−t} | blow-up points of A over A are the A_𝔭; t + (1−t) = 1, neither a unit of k[t]; source `MarkedAlgebra` has the same fields | holds, locator exact | none |
| 1.3(c) domination (headline) | R = K; x = −ε·ord_t; lexicographic k(s,t) | trivial x; x(t) = −ε; x(s/tᵐ) = −ε + mε² < 0; f = 0 gives x f = 0 ≠ 1 in Lean | holds | none |
| 1.4 tilts | degree weight, x(t) = −δ; f = 1/t | tilt = (1−δ)deg; tilt(1/t) = −1+δ > −1; ultrametric case W(f) > W(f+g) uses real gap | holds | none |
| 2.1 Cartier frames (sample) | p = 3, k[t², t³]; (d) with p = 2 | m = 2,3,4,5 → (e,j) = (1,0),(0,1),(2,0),(1,1); C₀(t³) = t ∉ A; d·C_e(d^(p−2)·d²f) = d²C_e(f) | holds; source `IsDenominator`, `pSum` match | none |
| 2.2 common-maximum formulas (sample) | −m·depth; each of the 8 rules | negate (depth, depth), scale by m; every rule keeps f ≤ f′; source `TropicalBounds` has the same 8 constructors | holds | none |
| 2.3 valuation families | line, g = −depth·ord_t; g = x at t = 1 | x(tᵐu) = −mδ + x(u) ≤ −mδ; g(t) = −δ; x(t−1) < 0 = W at depth 0 | holds | none |
| 2.4(b) ideal values (headline) | depth generator; negation; scaling by u/v | d = −2·depth: (−depth, −depth) with b = M; negation d′ = Nf + 2d gives 2d; at x = 0: a = N·W(f) + a′ | route complete | none |
| 3.1 filtrations (sample) | B = 2C + D + E, p ≥ 2; line | ⌊(B+p^(l+1))/p⌋ + C ≤ B + p^l iff B ≥ 2C; d³S₀ ⊆ d·V^(B+1); source hypotheses 0 < q, surjective q-th power | holds | none |
| 3.2 uniform spanning sets | U = span{1,t}; h_c = −ord_(t−c); f = 0 | C₀(1) = 1, C₁(t) = 1; sublevel −1 of h_c is k·(t−c); φ_i(⊥) = ⊥ from h(0) = ⊥ | holds | none |
| 3.3 bounded expansions (headline) | p = 2, 3; N = 0, 1, 2; exponents | q = 2,2,4 ≤ 2,4,6; q = 3,3,3 ≤ 3,6,9; p·e′ + e ≤ p(p^(l−1) − 1) + p − 1 = p^l − 1 | holds | none |
| 4.2 refinement (sample) | deg (−1,−1), ρ (1,1) → (½,½); radii (1,0) → (0,1) | weight −2 → −1; active sets {j,2} and {j,1}; source `Refines` has the five clauses | holds | none |
| 4.3 subdivisions (sample) | r = (1,1), q = 2 on the index-2 frame; J = ∅, q = 1 | remainders 0,0,1,1; s = 1; radii (0,0,2); weights −2, 0 unchanged; q·δ′_∗ > −q in (b) | holds; six clauses match source `Subdivision` | none |
| 4.4 conflict count | δ = (−1, 2), ρ = (1,1) | r = (2,1), ⟨δ,r⟩ = 0, s = ½, radii (0,½,½), count 1 → 0 | holds | none |
| 4.5 ample frames (sample) | anchored one-axis frame; index-2 frame | π = e_m, λ = −e_m: shifts e_m+e_(j₀), e_m, 2e_m+e_τ; monoid {u+v even, \|u\| ≤ −v}, e₁ ∉ L_x | holds | none |
| 4.6 index pair | L = ⟨(−1,−1),(1,−1)⟩ | index 2; new characters generate ℤ³, pair (2,1) → (1,1); cone ⟨(2,−1),(0,1)⟩ ↦ ⟨(1,2),(1,0)⟩, box point (1,1) | holds | none |
| 4.7 ample refinement (headline) | T = ∅; anchored frame with D = ∅ | θ = (), π = 0, inequalities e_i ≥ 0; θ = (−1) as in 4.5; weights kept at q = 1 so 4.4 applies | holds | none |
| 5.1 compatible frames (sample) | z = (1,t,t), deg (0,0,−e_τ), ρ = depth | weights 0, 0, −depth; mark active; as base index weight 0 ≠ −δ; source `Compatible` has the five clauses | holds | none |
| 5.2 expansions and bounds (sample) | Y = {m}; Y = {j₁} | ⟨e_m,w⟩ = −depth ≤ 0; with p ∣ a_m = pc: c ≥ 1 forces a_(j₁) = 1 − pc < 0 | holds, Check true | none |
| 5.3 scalar bounds (sample) | line; coincident lead y, lead d, lead x_i | Z = {1,t}; exponents q+e_i, e_i−3q, −2q: p ∣ off the n coordinate indices, negative only at the active denominator | holds; source `admitsScalarBounds_of_frames` | none |
| 5.4 anchored presentation (sample, headline) | line; weights of the three kinds | (N/N_f)(b − b′)/N = r_x(f); list member weight b(x); five axes, radii δ, δ, 0, 0, 0 | holds | none |
| 5.5 ample presentation (headline) | line; p = 0 in Lean | (deg_(j₁) − deg_m)_τ = 1 ≥ 0; e_j − a admissible through j; p = 0 reads a_i = 0, route unchanged | holds | none |
| 6.1 values of monomials (sample) | line, θ = (−1) | x(z_m) = −δ = ⟨θ,ρ⟩; t² = z^(e_(j₁)+e_m): −2δ < −δ | holds | none |
| 6.2 saturated blow-up points (sample) | line | a_m = a_τ + 1, C = (t); u = (t, 1, t); source `Saturated` has (i)–(iii), `exists_saturated_blowup` assumes EssFiniteType | holds | none |
| 7.1 expansions with characters (sample) | line at the origin | P = {m,τ}, z_(j₁) = z^(e_m+e_τ), character −1+1 = 0; \|P\| = 2 = n + \|T\| | holds | none |
| 7.2 Frobenius generators (sample) | line at the origin | B = {m}, Q = {τ}, \|Q\| + \|T\| = 2 ≤ 2, u′_τ = t; (y⁻¹)^p·y^(p−1) = y⁻¹ | holds | none |
| 7.3 resolving centre (headline) | line; k = 𝔽_p(s) | z_j = u′_j·∏u′_t^(−β_t) with −β_t ≥ 0; boundary (t); R^p[t] ⊆ 𝔽_p(s^p)(t) ∌ s | holds | none |
| 7.4 resolving centres (headline) | A = K = k; chain in Lean | n = 0, C = A, P = Q = ∅; 5.4, 5.5, 7.3 compose to 7.4 without the EssFiniteType instance | holds | none |
| PurityForFlatCohomology §5.11 as used in 3.2 | Frobenius on 𝔽̄_p²; ι = ∅; unused factors | p + 3 saturated subspaces; only E; records of unused factors point to themselves | holds | none |
| DerivedDeRhamCohomology §0.27 as used in 7.3 | k[t]_(t); cusp; k[η]/(η²); R = k | 1 = trdeg; dimension 2 > 1; η^p = 0; empty family p-spans a perfect field | holds | none |
| Statuses bullet (C01) | T2 sections against the cited files | README: T2 = "outlined there"; files: complete proofs, 0 `sorry`, 0 axioms in 32 files | gloss wrong, statuses as filed | C01 |
| SchemeAndStackFoundations §4.26 (C02) | main; the two open heads | main ends at §4.25; one head: monomial ideals; the other: embedding of a blow-up | two sections under one number | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ResolutionInPositiveCharacteristic §3.1 | open head | yes | units for R, principal spans, clause (a) |
| 1.2 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | smooth off, blow-up points, resolves |
| 1.3 | LocalFieldsRamificationPartII §5.3 | main | yes | rr(Γ_L/Γ_K) + trdeg(κ_L/κ_K) ≤ trdeg(L/K) |
| 2.1 | DerivedDeRhamCohomology §0.23 | main | yes | p-bases of fields |
| 3.2 | PurityForFlatCohomology §5.11 | this pull request | yes | clause (c), one finite set for every chain |
| 4.6 | ConeComplexesAndSubdivisions §§3.1–3.2 | main | yes | comparison only; box point (1,1) of ⟨(1,0),(1,2)⟩ |
| 6.2 | ResolutionInPositiveCharacteristic §3.1 | open head | yes | clause (a) |
| 6.2 | ResolutionInPositiveCharacteristic §3.2 | open head | yes | domination |
| 6.2 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | blow-up points |
| 6.2 | LocalUniformization Layer 2 (§2.6) | open revision | yes | minimality in the definition |
| 7.3 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | resolves |
| 7.3 | LocalUniformization Layer 2 (§2.6) | open revision | yes | clause (d), essentially of finite type |
| 7.3 | SchemeAndStackFoundations Layer 4 (§4.26) | open revision | yes | parameters, monomial ideals; see C02 |
| 7.3 | DerivedDeRhamCohomology §0.27 | this pull request | yes | (a), (b), (c) |
| 7.4 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | resolves |

- Source locators: the 15 sampled sections and 7.4 checked against 33 OAI26lib files at commit 25d68c0; all 99 declaration names looked up exist; no file has `sorry` or an axiom.
- Library declarations opened at the pins: 16 of Mathlib (among them `hahnEmbedding_isOrderedAddMonoid`, `LocalSubring.exists_le_valuationSubring`, `Hyperreal.archimedeanClassMk_epsilon_pos`, `RingHom.rangeRestrictFieldEquiv`, `Valuation.IsTrivialOn`, `Algebra.FiniteType.isNoetherianRing`, `Submodule.pow_succ`) and 14 of Tau Ceti (among them `TauCeti.IsPBasis`, `TauCeti.isPBasis_iff_fintype`, `TauCeti.IsPBasis.fintypeBasis`, `Valuation.centerIdeal`, `TauCeti.formallySmooth_of_isRegularLocalRing`); all exist.
- Cross-roadmap citations: the 15 rows above resolved; the eight restated predicates agree with ResolutionInPositiveCharacteristic's `Suggested.lean` at its open head, `IsMonomialIdeal` up to explicit binders.
- Automatic checks: every check passed. Dependency check: `depcheck: 78 roadmaps, 287 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, citations of ResolutionInPositiveCharacteristic read at its open head. No change outside the three folders.
- Elaboration: `Suggested.lean` gives 8 `sorry` warnings and nothing else; the two supplier files elaborate with `sorry` warnings only. The one-tactic probe (`rfl`, `trivial`, `infer_instance`, `simp`) closes none of the 8 theorems. The three headline signatures I printed with `#check` carry every binder of their README statements; the other declarations were compared by reading the file.
- Filed text: 7 sections compared (board issue 40705, §§1–7); departures: none. The hypothesis "K essentially of finite type" of filed §§5(b) and 6 is left out of 6.2 and 7.3 as implied by 1.2(b), and kept in 7.4; the vocabulary the filing cites from Part II is stated in Layers 1–2 with Part II's statuses, Part II not being on main; the two filed additions are DerivedDeRhamCohomology §0.27 and PurityForFlatCohomology §5.11.

Downstream use: 7.4, the second named input of ResolutionInPositiveCharacteristicPartII, 6 clauses: k perfect of prime characteristic p → Mathlib `PerfectField`, `Fact p.Prime`, `CharP K p`; K essentially of finite type → Mathlib `Algebra.EssFiniteType`; marked algebra → 1.1, 1.2, ResolutionInPositiveCharacteristic §3.3; valuation family → 1.3, 1.4, 2.3; finite cover → 2.1, 2.2, 2.3 on `TauCeti.IsPBasis`; resolving centre → 1.2, ResolutionInPositiveCharacteristic §§3.1 and 3.3, LocalUniformization §2.6, SchemeAndStackFoundations §4.26. Written out in Lean against the file, it follows from `hasResolvingCenter_of_hasFiniteCover` with no further instance.

Downstream use: what ResolutionInPositiveCharacteristicPartIII takes, 3 clauses: Cartier frames → 2.1; common-maximum formulas → 2.2; a C_e-stable finite-dimensional subspace containing a given finite set → 3.1(c).

Overlap check: read ResolutionInPositiveCharacteristic, LocalUniformization (main and its open revision), MetricUltraproductsOfNormedRings, NormalizedLinksAndModelFunctions; shared: spans, localisations, "smooth off" and resolving (owner ResolutionInPositiveCharacteristic §§3.1–3.3, cited, restated in Lean only), blow-up points (owner LocalUniformization §2.6), monomial ideals (owner SchemeAndStackFoundations §4.26); nothing shared with the other two.

Source independence: 22 passages compared with 1 source (the 15 sampled sections and the docstrings of MarkedAlgebra, Compatible, CartierExpansion, Refines, AmpleMonomial, Subdivision and exists_filtration); no wording shared beyond forced formulas and Lean field names; largest share OAI26lib, 29 of 29 locators; contents compared with OAI26lib's module tree: independent (each of Layers 1, 2 and 5 draws on two or three of its folders, and the Needs lines force the order of Layers 4 to 7).

Research link: 7.4 is the resolving-centre step of the graded affine resolution of OAI26lib (G/AffineResolution.lean, read), which the README's Summary places behind the Tate-divisor and function-field Tate–Shafarevich statements of DivisorClassesOnSurfacesOverFiniteFields. Rests on the README and the source read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests: openai/math, lean/OAI at commit 25d68c0, read at the repository, carries every headline and notion, 7.4 as the composite in AffineResolution.lean. Field: algebraic geometry. No cited author is the pull request's author. Lowest rung: Mathlib valuations and Tau Ceti p-bases.

## Not verifiable

- OAI26lib was read as text; nothing in it was built, so "proved there" rests on the absence of `sorry` and axioms in the files read.
- The docstring search for library near-matches was unavailable; duplication was checked by name and by object in the pinned sources instead.

## Source issues

- none

## For the human reviewers

- Licence: several `Suggested.lean` declarations follow OAI26lib's Lean closely: `HasResolvingCenter` (same name and body), the fields of `MarkedAlgebra` and `Presentation` (`base`, `mark`, `image_base`, `image_mark`), the constructors of `TropicalBound`. openai/math is Apache-2.0; whether attribution is needed is yours.
