<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39350#issuecomment-7864598956 -->
Red team round 1 pass b (claude) of 2672457

Verdict: accepted

**Source independence:** 9 passages compared with 1 source (AAC26: the definitions of data, sections and hulls, graded and saturated families, saturated filtrations and jet pairings, placed fibres and Frobenius approximants, the laws of Frobenius limits, the master error term and the constant 90), no wording shared, since the 34 cited files hold Lean code and no prose (no docstring in any of them); largest share AAC26, 42 of 42 section locators; contents compared with the folders of AAC26 named in the README: independent (Layers 1 to 6 all draw on the one folder SaturatedFamilies, Layer 7 on three folders, Layer 8 on three; no layer maps to a folder). Only the cited files were opened, not the full folder listings. Six definitions of `Suggested.lean` share their defining expression with AAC26, and the order of the ten laws of Frobenius limits is that of one source file: both are reported to the human reviewers below.

**Research link:** The headline targets are the binary-form layer of the Alpöge–Anonymous–Claude Lean development (2026), project 11 (abc, Roth, subspace theorem, class groups): its saturated families, data at points, Frobenius limits and degree bounds for sections. This rests on AAC26 as read, and on the README's Sources paragraph; no refereed text states these notions.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26 (GitHub, unrefereed), which carries every headline, as verified in its files. Field: number theory. No author of AAC26 is the pull request's author. Fit: six suppliers are still open pull requests.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Two small corrections and four format notes, none blocking. Every line of `packages/HeightsOfFilteredBinaryForms/README.md` (1366 lines) and of `packages/HeightsOfFilteredBinaryForms/Suggested.lean` (1675 lines) was read. The worked examples and Checks were recomputed, the 115 supplier citations of the `*Needs:*` lines were opened at the suppliers' current heads, the 71 restated supplier definitions were compared with the suppliers' companion files, and the 34 cited files of AAC26 were opened.

Source independence: 9 passages compared with 1 source (AAC26: the definitions of data, sections and hulls, graded and saturated families, saturated filtrations and jet pairings, placed fibres and Frobenius approximants, the laws of Frobenius limits, the master error term and the constant 90), no wording shared, since the 34 cited files hold Lean code and no prose (no docstring in any of them); largest share AAC26, 42 of 42 section locators; contents compared with the folders of AAC26 named in the README: independent (Layers 1 to 6 all draw on the one folder SaturatedFamilies, Layer 7 on three folders, Layer 8 on three; no layer maps to a folder). Only the cited files were opened, not the full folder listings. Six definitions of `Suggested.lean` share their defining expression with AAC26, and the order of the ten laws of Frobenius limits is that of one source file: both are reported to the human reviewers below.

Research link: The headline targets are the binary-form layer of the Alpöge–Anonymous–Claude Lean development (2026), project 11 (abc, Roth, subspace theorem, class groups): its saturated families, data at points, Frobenius limits and degree bounds for sections. This rests on AAC26 as read, and on the README's Sources paragraph; no refereed text states these notions.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26 (GitHub, unrefereed), which carries every headline, as verified in its files. Field: number theory. No author of AAC26 is the pull request's author. Fit: six suppliers are still open pull requests.

## C01 — The manifest says that no identifier or line of the source is reused, but three names and six defining expressions of the Lean file coincide with the source's

A reader of `packages/HeightsOfFilteredBinaryForms/sources.toml` is told, in the `version_note` of AAC26, "No identifier or line of it is reused". The README's own sentence (Conventions, Sources: none of the *machine-made* identifiers is used) is true; the manifest's stronger one is not. In AAC26, SaturatedFamilies/Data.lean, the declarations `sections` and `generatedSections` carry the names of `PointData.sections` and `PointData.generatedSections`, and the fibre of the placed data is taken of `saturatedFiltration` (ProjectiveLineConfigurations/OneCoordSub.lean), the name of `PointData.saturatedFiltration`. The defining expressions agree as well, up to the names of the matrices:

- the supremum over `Fin (e' - e + 1)` of the images under multiplication by `X ^ (i : ℕ)` (AAC26 Data.lean, line 34 of the extraction; `PointData.generatedSections`);
- the preimage of `generatedSections (min e (2 * ΣR + 1)) (e' + 2 * ΣR)` under multiplication by the vanishing polynomial (line 37; `PointData.hull`);
- the level index `((ΣR : ℤ) - ⌈a⌉ + 1).toNat` (line 39; `PointData.saturatedFiltration`);
- `p.1 ^ (i : ℕ) * p.2 ^ (e - 1 - i)` (SaturatedFamilies/Frobenius.lean, line 35; `formEval`);
- `s.elim !![0, 1; -1, 0] fun a => !![1, -a; 0, 1]` and `s.elim (1, 0) fun a => (a, 1)` (lines 43 and 44 there; `stdMatrix` and `stdPoint`).

Most of this is what the mathematics forces, and the source is under the Apache-2.0 licence, so nothing needs to change in the Lean file. The smallest repair is the sentence: say that no machine-made identifier is reused, and that three descriptive names and the definitions of the sections, generated sections, hull, level index, evaluation row and standard matrices have the form they have in the source. Whether the reuse needs an attribution line is for the human reviewers (below).

## C02 — The `*Needs:*` line of 6.8 omits the two sections that give the value of the defect on constant families

The route of 6.8(b) (line 975) starts from "Φ_E(const S) = Σ_v ⟨1_S, z_v⟩". That identity is the definition of Φ_E in 6.5(b) with J_g(const S; z) = ⟨1_S, z⟩ from 6.2(c); neither 6.2 nor 6.5 is on the `*Needs:*` line of 6.8 (line 978), which lists 5.4, 5.6, 6.3, 6.4, 6.6, 6.7. No cycle arises (6.6 and 6.7 already need both), so an implementer is only sent one step further than necessary. Add 6.2 and 6.5 to the line and to the Dependencies sentence of Layer 6.

## N01 — The laws of Frobenius limits are numbered (1), (2), (4) in 7.3 and (3), (5)–(8), (10) in 7.4

The numbering runs across 7.3–7.5 out of order, so a reader of 7.3 meets (4) before (3) exists. The order (1)–(10) is the order of the statements in AAC26, ProjectiveLineConfigurations/AppRangeCondition.lean. Would the laws be clearer numbered within their sections, or lettered (a), (b), … as in every other section?

## N02 — A shorthand for another roadmap in the route of 8.1(d)

"then §3.3(d) there" (line 1153) means ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3(d). This roadmap has no §3.3 today, but a bare section sign reads as its own; write the roadmap's name.

## N03 — A remark on the `*Needs:*` line of 5.1

"2.1 for the definition of saturation" (line 610): list 2.1 with the other sections and leave the reason to the route.

## N04 — Three items of `*Needs:*` lines that no statement or route of their section uses

Mathlib `Polynomial.expand` in 2.5 (line 327), and ContinuousRankLatticesAndFiltrations §10.3 and ContinuousRankLatticesAndFiltrationsPartII §7.2 in 7.2 (line 1043). Drop them or say where they enter.

## Verified sound

Counts: 118 declarations read (71 restated supplier definitions, 33 definitions and 14 theorems of this roadmap); 42 numbered sections read with all their targets; 34 source files opened, the locators of all 42 sections found in them; 98 Checks read and evaluated against their sections, none false; 115 supplier citations on `*Needs:*` lines checked (table below), and the citations in the Conventions, routes, Checks and supplier contracts with them.

**Headline theorems and padding.** The README's headlines are interpolation 1.4 and the rank of the sections 4.3(b); the slope inequality 6.7(a) with its equality case 6.7(c); the distance bound 6.8(a) and the two-point value 6.8(c); Frobenius limits 7.3(1), 7.3(4), 7.4(5), 7.4(8); the master inequality 8.2(c), the bounds 8.3(A), (B) and the reduction 8.4. All fourteen are stated in the Lean file. The forms of 8.2 and 8.3(A) for a nontrivial change of integral structure are named in the module docstring as not statable; I confirmed that neither the pinned libraries nor the companion files of ArakelovDegreesOnArithmeticGaussianGeometriesPartII and LatticeSystemsWithRealScalingAndPlaces carry a local height of a subspace. None of the fourteen follows by one tactic, restates a definition, mirrors a Check or treats a boundary case. No definition is unused: every restated supplier definition is reached from `Alphabet.IsArithmeticGaussianGeometry`, `IsArakelovDegree` or a headline. No `set_option`, `lemma`, `#eval`, `#check`, sorry'd data, `True` placeholder or process comment. I ran no Lean; the elaborated types supplied with this pass list no declaration that lost a binder, and I compared the types of the fourteen theorems with the README by reading.

**Restated supplier definitions.** All 71 agree, token for token after whitespace, with the declarations of the same name in the companion files at the open heads of ContinuousRankLatticesAndFiltrations, its Part II, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels, its Part II, ArithmeticGaussianGeometriesPartII, ArakelovDegreesOnArithmeticGaussianGeometries and its Part II. No declaration of this file has the fully qualified name of a declaration of another roadmap (the namespace is this roadmap's).

**Pinned declarations.** Found at the pins, in the files the supplier contracts name, with the conventions the README states: Tau Ceti `Polynomial.homogSubst` (the evaluation of the homogenisation at `C (M 0 0) * X + C (M 0 1)` and `C (M 1 0) * X + C (M 1 1)`, which is the column convention of `formSubst`), `Polynomial.homogSubst_mul_matrix` (a right action), `MvPolynomial.linearSubst` (X_i ↦ Σ_j M_ij X_j), `TauCeti.SpecialLinear.frobeniusBinaryForms`, `TauCeti.SpecialLinear.binaryForms`, `Polynomial.hasseJet_surjective`, `Polynomial.ker_hasseJet_of_pairwise_isUnit_sub`, `Polynomial.hermiteJetEquiv`, `Submodule.saturation`; Mathlib `Polynomial.homogenize`, `MvPolynomial.IsHomogeneous`, `Matrix.det_fin_two`, `Matrix.adjugate_fin_two`, `Infinite.exists_notMem_finset`, `Filter.cofinite`, `OnePoint` (with `OnePoint.elim` taking the value at ∞ first, as `stdMatrix` and `stdPoint` use it), `add_pow_char_pow`, `PerfectRing`, `frobeniusEquiv`, `Polynomial.expand`, `MeasureTheory.integral_prod`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `Real.log`, `ZMod`.

**Ownership.** No roadmap on main and no open roadmap states product filtrations of Sub(q), saturated families of binary forms, data at points, or Frobenius limits of placed filtrations (searched by object across main and the open heads). ContinuousRankLatticesAndFiltrationsPartII Layer 8 at its open head has no product of filtrations, so stating 6.1 here, with the sentence saying where it belongs, is right while that supplier is still a pull request; `additions.json` records it so. The four planned consumers are named as planned. CATZeroSpaces §1.3, ArithmeticInterpolationDeterminants §§1.1 and 1.2 and SymmetricPolynomialsAndBinaryForms Layer 5 are on main and say what is cited.

**Dependency check.** Output: `depcheck: 50 roadmaps, 177 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.

**Needs check.** Output: 112 lines of the form `UNRESOLVED: … <Roadmap> §<id>: no roadmap has that name`, and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. All 112 name one of six suppliers that are open pull requests and so are absent from main: ContinuousRankLatticesAndFiltrations (84), ContinuousRankLatticesAndFiltrationsPartII (14), ArakelovDegreesOnArithmeticGaussianGeometriesPartII (7), ArithmeticGaussianGeometriesPartII (4), ArakelovDegreesOnArithmeticGaussianGeometries (2), EntropyProfilesAndGaussianModels (1). Each of these citations resolves at the supplier's open head (table below), all six are earlier in the merge order, and the lines disappear when the suppliers reach main. This is the state of main, not a defect of the README.

### The adversarial pass: Lean declarations

| declaration | context | instances tried, values on each side | result |
|---|---|---|---|
| `formMul` | `CommRing K` | X·(f_0, f_1): entry u_(i−j) gives (0, f_0, f_1); Y·(f_0, f_1), u = C 1 at formal degree 1: (f_0, f_1, 0) | agrees with the Conventions |
| `formSubst` | `CommRing K` | e = 2, γ = [[1,1],[0,1]]: columns (1,0), (1,1), so (f_0 + f_1, f_1); e = 0: empty matrix, e − 1 = 0 harmless | agrees |
| `formEval` | `CommRing K` | e = 2: f_0·p₂ + f_1·p₁; e = 0: empty row | agrees |
| `jetMatrix`, `stackedJetMatrix` | `CommRing K` | γ = g⁻¹, g = [[1,−a],[0,1]], f = X², e = 3: rows give a², 2a, 1; rows j ≥ e are 0 | agrees with 1.2 |
| `range_stackedJetMatrix_eq_top_and_ker_eq` | `Field K`, any K-module W, `Fintype ι` | ι empty: range ⊤ in the zero module, kernel everything = range of `formMul 1 e e`; g_0 = 1, g_1 = [[0,1],[−1,0]], q = (1,1): J(f) = (f_0, ±f_(e+1)), kernel X·Y·Form_e, and λ = Y dehomogenises to the constant `C 1`, which `formMul` handles; g_0 = g_1 excluded by `hrows` (then J = (f_0, f_0) is not onto) | true as typed |
| `IsSaturatedFamily` | `Field K` | 𝔞(e) = l_p·Form_(e−1): comap of 𝔞(2) under l_p contains 1 ∉ 𝔞(1), fails; const S passes | the intended notion |
| `familyRank`, `familyDegree` | — | tautological line: increments 0, 1, 1, …, rank 1; e − (e − 1) = 1, degree 1; const W: mass and 0 | agree with 2.2 |
| `fibre`, `fibreFiltration` | `eo : 𝔏 ≃o DistOneCoord D` | const W at p ≠ 0: n = 0 gives ⊥, n ≥ 1 gives ⊤, supremum ⊤; const 0: ⊥ | agree |
| `IsSaturatedFiltration`, `integratedDegree` | — | 1_S-type: const W, const S, const 0, integrand 0; left-constancy field excludes the jump at a < 0 / a ≥ 0 | agree with 2.6 |
| `PointData`, `IsValid` | — | `IsOnGrid 1 R` with `Antitone` gives y_(R+1) = ⊥ and conversely; const_(1/2) fails at a = 1/2 | the notion of 4.1 |
| `PointData.sections` | — | ι empty: ⊤; one point g = 1: ∏_(j<e) z_(R−j) | agrees |
| `PointData.generatedSections` | used for e ≤ e′ | one point, z = 1_S, R = 1: G(1,2) = S × S; junk for e > e′ occurs in `hull` only at n = 0, where the module is zero | agrees |
| `PointData.hull`, `saturatedFiltration` | `Fintype ι` | ι empty: hull 0 = const 0, hull e = const W for e ≥ 1, level index ≥ 1 exactly for a ≤ 0, fibre const_0 | agree with 5.1, 5.4 |
| `PointData.rank_sections_add` | finite-mass system, valid data | one point: Σ_(j<e+2R) rank z_(R−j) = e·mass + (m(z) + R·mass), with `firstMoment` = Σ_(−R<i≤R) rank z_i − R·mass; z = 1_S: m = rank S | true |
| `familyJetPairing`, `jetPairing`, `totalJetPairing` | — | tautological line, z = 1_L, R = 1: 1 if L = K·(0,1), else 0; const(const_c): c·m(z) for c > 0 and c < 0, so the indicator [a < 0] has the right sign | agree with 6.2, 6.4 |
| `…totalJetPairing_sub_integratedDegree_le` | `Infinite K`, finite-mass, valid E, saturated filtration c, p ≠ 0 | ι empty: −∫degree c ≤ ⟨c(p), const_0⟩ = 0; tautological c, one point, z = 1_L: δ − 1 ≤ rank(K·p ∩ L) | true as 6.7(a) |
| `…_saturatedFiltration` (6.7(c)) | same | one point: J(const(z); z) = ‖z‖², degree 0 | true |
| `…filtrationDist_saturatedFiltration_le` | same, `E'.mat = E.mat` | one point: equality d(z, z′) | true |
| `…fibreFiltration_saturatedFiltration_eq_supConv` | data on `Fin 2` | two distinct lines in K²: `supConv` gives W for c ≤ 1 and 0 after, const_1, first moment 2 = 1 + 1 | true |
| `filtrationDist`, `filtrationPairing` (restated) | — | d(const_0, const_c)² = 2∫_0^c (c − r) dr·mass = c²·mass | normalisation right |
| `stdMatrix`, `stdPoint` | — | a: zero of X − aY is (a, 1); ∞: λ = Y, zero (−1, 0) ∼ (1, 0) | agree |
| `frobeniusApprox` | `ExpChar K p`, `PerfectRing K p` | one point, z = const_(1/2): const_(p^(−f)·⌊p^f/2⌋), also at f = 0 (truncation at 0 gives const_0); filtrations p^f·z_v truncated at f·p^f, radii f·p^f, points φ^(−f)v | is Fr_f of 7.2 |
| the four theorems on `frobeniusApprox` | `Infinite K`, `Fact p.Prime`, `CharP K p`, `PerfectRing K p`, z_v L² for v ∈ N | N empty: limit const_0; one point: limit z_a; two lines: const_1, and (5) reads 0 + 0 ≤ 1 | true as 7.3(1), (4), 7.4(5), (8) |
| `IntegralData`, `IsValid`, `toPointData`, `height`, `jetMap`, `jetLevels`, `jetDefect`, `reducedFiltration`, `reduce` | — | m = [[1,−1],[0,1]], adj = [[1,1],[0,1]], e = 3: rows (1,1,1), (0,1,2), (0,0,1), largest entry 2 ≤ (2H)² = 4; `jetDefect` is ldef_P([co_e ∣ −1], W^e ⊕ Λ_E) | agree with 8.1, 8.2 |
| `IntegralData.master_le_deg_sections` | `Nonempty ι`, 1 ≤ e | error at e = 1, ΣR = 1: 3λ(5) = 15·log 10; full levels: −error ≤ 0 | is 8.2(c) |
| `IntegralData.neg_ninety_le_deg_sections` | 2ΣR ≤ e | ΣR = 0, ι empty: H = 0, log 0 = 0, 0 ≤ deg(W^e) = 0; ΣR = 0, e = 0: 0 ≤ 0; μ = 1, e = 3: 58.2 ≤ 62.4 | true as 8.3(A), trivial change |
| `IntegralData.neg_ninety_le_deg_sections_of_le` | 1 ≤ ΣR, 1 ≤ e ≤ 2ΣR + 1 | e ≤ 3ΣR holds; k ≥ 1 follows from ΣR ≥ 1 | is 8.3(B) |
| `IntegralData.rank_reduce_sections_sub_le` | P divides no minor | one point: rank jump 0; points 0 and P: minor −P, excluded | is 8.4 |
| 71 restated supplier definitions | as in the suppliers | compared textually with the suppliers' companion files | identical |

### The adversarial pass: README sections

| section | instances tried, values computed | result |
|---|---|---|
| Conventions | substitution, evaluation and local-coefficient witnesses recomputed; m(1_S) = rank S; const_(1/2) has no integer steps | hold |
| 1.1 | f = X, γ, δ as in the Check: (f∘γ)∘δ = 2X + Y = f∘(γδ), f∘(δγ) = X + Y; ev_(2p) = 2^(e−1)·ev_p | hold |
| 1.2 | (c) fails for the decreasing levels of the Check: K·Y against K·(X + Y); (d) fails at l = λ_g; X² at a: a², 2a, 1 | hold; hypotheses needed |
| 1.3 | split sequence: a·b + s·J = 1, b·s = 0; ev_0 = 0 on Form_(e+1), e ≥ 1 | hold |
| 1.4 | one point; 0 and ∞; coinciding points: kernel of rank (e + 1)·mass | hold |
| 2.1 | l_p·Form closed, not saturated; (X² + Y²)·Form over ℝ and over ℂ | hold |
| 2.2 | tautological line: rank 𝔟(e) = e − 1, rank 1, degree 1, fibre K·p; (X² + Y²): rank 1, degree 2, full fibres; mass 1: e − rank 𝔟(e) ≤ d − 1 | hold |
| 2.3 | jets at 0 of the tautological line: ((0, u_0), (u_0, u_1)), rank 2; kernel of truncation rank 1 | hold |
| 2.4 | sat(l_p·Form) = const W; tautological line + const(K·(1,0)): second coordinate divisible by Y, saturation const W | hold |
| 2.5 | e_r = ⌈(e − r)/q⌉; q = 2: ranks 2 and 3 in degrees 4 and 5, defect 2 = 2·degree; s_0 = 0 in Form_(pm+1), p − 1 in Form_(pm) | hold |
| 2.6 | const(1_S); the non-left-constant example | hold |
| 3.1 | F_2 example: rank 2e − 3 > e for e ≥ 4; (a) reads 5 ≤ 3 + 2 with equality | hold |
| 3.2 | (b) rederived from 3.1(a) and 2.2(d); line against tautological line: 2 + 0 = 1 + 1, and [∞ ∈ T] ≤ 1 | hold |
| 4.1–4.3 | trivial filtrations: rank max(e − ΣR, 0)·mass; one point; single jumps: order R_v − c_v | hold |
| 4.4 | one point: ev_p(S(e)) = z_(R−e+1), spec_p = z; ev_P(S(e)) = z_R; single jumps: const_(Σc_v) | hold |
| 4.5 | kernel lemma: l, l_p span the linear forms; G(1,2) = S × S, rank 2·rank S | hold |
| 4.6 | shifted levels (z′)_(R′−j) = z_(R−j); raising a radius | hold |
| 5.1–5.3 | k = 0; one point H_e = const z_(R−e+1); degree(H_e) = 0 ≤ e·ρ_e − rank S(e) | hold |
| 5.4 | (d) verified by Abel summation for arbitrary ranks r_i; z = 1_S, R = 1: 4s + 2μ on both sides; trivial filtrations | holds |
| 5.5 | radii R + 2·abs(q) and R + 2·abs(q) + q carry z and shift_q(z) | holds |
| 5.6 | w·∏λ_v^(j_v) lies in S(1 + Σj_v); k = 0 | holds |
| 5.7 | two lines: ranks 0, 2, 4, 6, norm² 2·12 − 22 = 2; after the lax map 1, 2, 4, 6, norm² 4; P_(gγ) = γ⁻¹P_g | hold |
| 6.1 | (c) checked on x = (const_1, const_0), y = (const_0, const_1): both sides const_1, and in general by the criterion of the box sum; m(Π_q 0) = mass·q(q − 1)/2 | holds |
| 6.2 | (a) R → R + 1 changes neither term; (b) levels of Π_q z on (n − 1, n], at most 4R − 2 exceptional levels, each within 2R·mass; (e) ∫_0^1 ⌊c + θ⌋ dθ = c, disc_(1,θ)(0) = const_(θ−1); (f) z = 2·1_L: 3 − 2 = 1 < 2, and equality for every filtration in a window of width 1 by (e) | hold |
| 6.3 | tautological filtration against 1_L: generic pairing 0, pairing 1 at the point of L | holds |
| 6.4 | Reshetnyak's inequality with x₁ = w′, x₂ = w, x₃ = x, x₄ = x′ gives the pairing form quoted; J(const(y); const_a) = a·m(y) | hold |
| 6.5 | tautological line: rank e − 2 or e − 1, Φ = −1 or 0 = j − 1 | holds |
| 6.6 | H_e at one point: both sides rank S(e) − (e − R)·ρ_e, computed | holds |
| 6.7 | one point: equality at const(z); tautological: δ − 1 ≤ 0 | holds |
| 6.8 | (a) rederived from 6.7 and 6.4(d); two lines and a third: 0 + 0 < 1 | holds |
| 7.1 | q = 2, z = 1_S: levels S, S, W = A_(⌊j/2⌋); the non-closed family: w·XY against w·(XY + Y²); the closed one: both sides the three conditions stated | hold |
| 7.2 | Frobenius step: (φ^(−f−e)s)^(q^e) = φ^(−f)s, first rows match in every characteristic; rounding const_(1/2) gives const_0 at distance mass^(1/2)/2 | hold |
| 7.3–7.5 | const_(1/2): limit const_(1/2), exact for p = 2, f ≥ 1; (10) direction from 5.7(a); (9) by G_(f−e) | hold |
| 8.1 | minor −P for the points 0 and P; jet bound 2 ≤ 4 | hold |
| 8.2 | error terms match the supplier's with card ι = e, card κ = 2ΣR, N = (2H)^(e−1) | holds |
| 8.3 | log 14 ≈ 2.639 ≤ 4·log 2 ≈ 2.773; 6μ²·log(2H) + 84μ²·log(2μ) ≤ 90μ²·log(2Hμ) for H ≥ 1; 58.2 < 62.4 | hold |
| 8.4 | one point and trivial filtrations: rank jump 0 | holds |

### Supplier citations of the `*Needs:*` lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 1.1 | ContinuousRankLatticesAndFiltrations, Conventions | yes | yes | the matrix action on W^ι |
| 1.2 | ContinuousRankLatticesAndFiltrations §9.2 | yes, at its open head | yes | products and powers are distinguished |
| 1.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 1.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 1.4 | ContinuousRankLatticesAndFiltrations §9.2 | yes, at its open head | yes | products and powers are distinguished |
| 1.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes, at its open head | yes | products and powers are distinguished |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.3 | yes, at its open head | yes | morphisms commute with images and preimages |
| 2.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes, at its open head | yes | (b) directed joins and ranks, (d) distributivity over directed joins |
| 2.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 2.2 | ContinuousRankLatticesAndFiltrations §10.3 | yes, at its open head | yes | Sub(ι) a continuous rank lattice; images commute with joins |
| 2.2 | ContinuousRankLatticesAndFiltrations §12.1 | yes, at its open head | yes | rank-preserving morphisms commute with joins and meets |
| 2.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes, at its open head | yes | (b) directed joins and ranks, (d) distributivity over directed joins |
| 2.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 2.3 | ContinuousRankLatticesAndFiltrations §10.3 | yes, at its open head | yes | Sub(ι) a continuous rank lattice; images commute with joins |
| 2.3 | ContinuousRankLatticesAndFiltrations §12.1 | yes, at its open head | yes | rank-preserving morphisms commute with joins and meets |
| 2.4 | ContinuousRankLatticesAndFiltrations §1.3 | yes, at its open head | yes | (b) directed joins and ranks, (d) distributivity over directed joins |
| 2.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 2.4 | ContinuousRankLatticesAndFiltrations §10.3 | yes, at its open head | yes | Sub(ι) a continuous rank lattice; images commute with joins |
| 2.5 | ContinuousRankLatticesAndFiltrations §9.2 | yes, at its open head | yes | products and powers are distinguished |
| 2.5 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 2.6 | ContinuousRankLatticesAndFiltrations §3.1 | yes, at its open head | yes | L² filtrations, conditions (1)–(6) |
| 2.6 | ContinuousRankLatticesAndFiltrations §3.2 | yes, at its open head | yes | const_c, 1_S, shift_c, finite-step |
| 2.6 | ContinuousRankLatticesAndFiltrations §4.2 | yes, at its open head | yes | joint rank measure, existence and uniqueness |
| 3.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes, at its open head | yes | (b) directed joins and ranks, (d) distributivity over directed joins |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 3.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 4.1 | ContinuousRankLatticesAndFiltrations §3.1 | yes, at its open head | yes | L² filtrations, conditions (1)–(6) |
| 4.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes, at its open head | yes | submodule systems |
| 4.3 | ContinuousRankLatticesAndFiltrations §4.3 | yes, at its open head | yes | marginals, first and mixed moments |
| 4.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 4.4 | ContinuousRankLatticesAndFiltrations §3.1 | yes, at its open head | yes | L² filtrations, conditions (1)–(6) |
| 4.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 4.5 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 4.6 | ContinuousRankLatticesAndFiltrations §3.2 | yes, at its open head | yes | const_c, 1_S, shift_c, finite-step |
| 4.6 | ContinuousRankLatticesAndFiltrations §3.4 | yes, at its open head | yes | images under monotone maps of controlled rank |
| 4.6 | ContinuousRankLatticesAndFiltrations §9.3 | yes, at its open head | yes | morphisms commute with images and preimages |
| 4.6 | ContinuousRankLatticesAndFiltrations §9.4 | yes, at its open head | yes | generated families, closed under ∩, +, images, preimages |
| 4.6 | ContinuousRankLatticesAndFiltrations §12.1 | yes, at its open head | yes | rank-preserving morphisms commute with joins and meets |
| 4.6 | ContinuousRankLatticesAndFiltrations §12.4 | yes, at its open head | yes | (a) lax morphisms, with t·ψ(A) ⊆ ψ(tA), ψ(t⁻¹B) ⊆ t⁻¹ψ(B) and direct sums |
| 5.4 | ContinuousRankLatticesAndFiltrations §4.2 | yes, at its open head | yes | joint rank measure, existence and uniqueness |
| 5.4 | ContinuousRankLatticesAndFiltrations §4.3 | yes, at its open head | yes | marginals, first and mixed moments |
| 5.4 | ContinuousRankLatticesAndFiltrations §5.1 | yes, at its open head | yes | d, d² = ∫(s−t)² dν, M(x,x) |
| 5.5 | ContinuousRankLatticesAndFiltrations §3.2 | yes, at its open head | yes | const_c, 1_S, shift_c, finite-step |
| 5.7 | ContinuousRankLatticesAndFiltrations §3.4 | yes, at its open head | yes | images under monotone maps of controlled rank |
| 5.7 | ContinuousRankLatticesAndFiltrations §9.4 | yes, at its open head | yes | generated families, closed under ∩, +, images, preimages |
| 5.7 | ContinuousRankLatticesAndFiltrations §12.1 | yes, at its open head | yes | rank-preserving morphisms commute with joins and meets |
| 5.7 | ContinuousRankLatticesAndFiltrations §12.4 | yes, at its open head | yes | (a) lax morphisms, with t·ψ(A) ⊆ ψ(tA), ψ(t⁻¹B) ⊆ t⁻¹ψ(B) and direct sums |
| 6.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes, at its open head | yes | (b) directed joins and ranks, (d) distributivity over directed joins |
| 6.1 | ContinuousRankLatticesAndFiltrations §3.1 | yes, at its open head | yes | L² filtrations, conditions (1)–(6) |
| 6.1 | ContinuousRankLatticesAndFiltrations §3.2 | yes, at its open head | yes | const_c, 1_S, shift_c, finite-step |
| 6.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes, at its open head | yes | reparametrisation; (b) shift, dilation, truncation, discretisation |
| 6.1 | ContinuousRankLatticesAndFiltrations §4.2 | yes, at its open head | yes | joint rank measure, existence and uniqueness |
| 6.1 | ContinuousRankLatticesAndFiltrations §4.3 | yes, at its open head | yes | marginals, first and mixed moments |
| 6.1 | ContinuousRankLatticesAndFiltrations §5.1 | yes, at its open head | yes | d, d² = ∫(s−t)² dν, M(x,x) |
| 6.1 | ContinuousRankLatticesAndFiltrations §7.2 | yes, at its open head | yes | (a) x ∗ const_c = shift_c(x), (b) m(x ∗ y) = m(x) + m(y) |
| 6.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes, at its open head | yes | products and powers are distinguished |
| 6.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 6.1 | ContinuousRankLatticesAndFiltrationsPartII §1.1 | yes, at its open head | yes | (d) distance-preserving maps preserve geodesic points |
| 6.1 | ContinuousRankLatticesAndFiltrationsPartII §4.2 | yes, at its open head | yes | (a) norms of box sums, (b) superadditivity, (d) laws, (f) criterion |
| 6.1 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes, at its open head | yes | cone theorem: Hadamard space, ⊞ = ∗, ⟨x,y⟩ = M(x,y) |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes, at its open head | yes | (b) directed joins and ranks, (d) distributivity over directed joins |
| 6.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes, at its open head | yes | reparametrisation; (b) shift, dilation, truncation, discretisation |
| 6.2 | ContinuousRankLatticesAndFiltrations §8.1 | yes, at its open head | yes | (b) layer cake, (d) monotone pairing and x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes, at its open head | yes | (d) ⟨z,·⟩ is ‖z‖-Lipschitz and geodesically concave |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes, at its open head | yes | cone theorem: Hadamard space, ⊞ = ∗, ⟨x,y⟩ = M(x,y) |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §8.1 | yes, at its open head | yes | (a) ⟨φ∘x, ψ∘y⟩, (d) discretisation estimate, (e) truncations converge |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes, at its open head | yes | (c), (d) rank-preserving morphisms preserve joint rank measures |
| 6.3 | ContinuousRankLatticesAndFiltrations §4.3 | yes, at its open head | yes | marginals, first and mixed moments |
| 6.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes, at its open head | yes | d, d² = ∫(s−t)² dν, M(x,x) |
| 6.3 | ContinuousRankLatticesAndFiltrations §8.1 | yes, at its open head | yes | (b) layer cake, (d) monotone pairing and x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 6.4 | CATZeroSpaces §1.3 | on main | yes | on main; Reshetnyak quadruple inequality in the form quoted |
| 6.4 | ContinuousRankLatticesAndFiltrations §7.2 | yes, at its open head | yes | (a) x ∗ const_c = shift_c(x), (b) m(x ∗ y) = m(x) + m(y) |
| 6.4 | ContinuousRankLatticesAndFiltrations §8.1 | yes, at its open head | yes | (b) layer cake, (d) monotone pairing and x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 6.4 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes, at its open head | yes | (d) ⟨z,·⟩ is ‖z‖-Lipschitz and geodesically concave |
| 6.4 | ContinuousRankLatticesAndFiltrationsPartII §4.2 | yes, at its open head | yes | (a) norms of box sums, (b) superadditivity, (d) laws, (f) criterion |
| 6.4 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes, at its open head | yes | cone theorem: Hadamard space, ⊞ = ∗, ⟨x,y⟩ = M(x,y) |
| 6.5 | ContinuousRankLatticesAndFiltrations §1.2 | yes, at its open head | yes | (c) joint Lipschitz inequality |
| 6.5 | ContinuousRankLatticesAndFiltrations §9.2 | yes, at its open head | yes | products and powers are distinguished |
| 6.5 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 6.6 | ContinuousRankLatticesAndFiltrations §8.1 | yes, at its open head | yes | (b) layer cake, (d) monotone pairing and x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 6.6 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at its open head | yes | rank–nullity, additivity on products, strict monotonicity, modularity |
| 6.7 | ContinuousRankLatticesAndFiltrations §8.1 | yes, at its open head | yes | (b) layer cake, (d) monotone pairing and x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 6.8 | ContinuousRankLatticesAndFiltrations §7.1 | yes, at its open head | yes | sup-convolution formula |
| 6.8 | ContinuousRankLatticesAndFiltrations §7.2 | yes, at its open head | yes | (a) x ∗ const_c = shift_c(x), (b) m(x ∗ y) = m(x) + m(y) |
| 6.8 | ContinuousRankLatticesAndFiltrations §8.1 | yes, at its open head | yes | (b) layer cake, (d) monotone pairing and x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 7.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes, at its open head | yes | reparametrisation; (b) shift, dilation, truncation, discretisation |
| 7.1 | ContinuousRankLatticesAndFiltrations §8.1 | yes, at its open head | yes | (b) layer cake, (d) monotone pairing and x ≤ y, m(y) ≤ m(x) ⇒ x = y |
| 7.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes, at its open head | yes | reparametrisation; (b) shift, dilation, truncation, discretisation |
| 7.2 | ContinuousRankLatticesAndFiltrations §10.3 | yes, at its open head | yes | Sub(ι) a continuous rank lattice; images commute with joins |
| 7.2 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes, at its open head | yes | cone theorem: Hadamard space, ⊞ = ∗, ⟨x,y⟩ = M(x,y) |
| 7.2 | ContinuousRankLatticesAndFiltrationsPartII §8.1 | yes, at its open head | yes | (a) ⟨φ∘x, ψ∘y⟩, (d) discretisation estimate, (e) truncations converge |
| 7.3 | ContinuousRankLatticesAndFiltrations §6.2 | yes, at its open head | yes | completeness for d |
| 7.3 | ContinuousRankLatticesAndFiltrationsPartII §8.1 | yes, at its open head | yes | (a) ⟨φ∘x, ψ∘y⟩, (d) discretisation estimate, (e) truncations converge |
| 7.4 | ContinuousRankLatticesAndFiltrations §5.2 | yes, at its open head | yes | levelwise L¹ bound |
| 7.4 | ContinuousRankLatticesAndFiltrations §6.3 | yes, at its open head | yes | (a) the levelwise order is closed |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.1 | yes, at its open head | yes | rank-preserving morphisms commute with joins and meets |
| 7.4 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes, at its open head | yes | (d) ⟨z,·⟩ is ‖z‖-Lipschitz and geodesically concave |
| 8.1 | ArithmeticGaussianGeometriesPartII §4.1 | yes, at its open head | yes | (N1)–(N5), (a) red(W^ι), (b) products, (c) preimages, (e) reduced filtrations |
| 8.1 | ArithmeticGaussianGeometriesPartII §5.1 | yes, at its open head | yes | arithmetic Gaussian geometries, residue data over F̄_P, ldef_ℓ |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes, at its open head | yes | (D1)–(D8); (D1), (D2) used |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1 | yes, at its open head | yes | D(y), (a) D ≥ 0, (f) integer steps |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3 | yes, at its open head | yes | deg_ν, D_ν, (b) products and W^ι, (c) trivial change, (d) integer steps |
| 8.1 | EntropyProfilesAndGaussianModels §1.1 | yes, at its open head | yes | coordinate alphabets |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometries, Conventions | yes | yes | step family and its closure properties |
| 8.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes, at its open head | yes | (D1)–(D8); (D1), (D2) used |
| 8.2 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3 | yes, at its open head | yes | deg_ν, D_ν, (b) products and W^ι, (c) trivial change, (d) integer steps |
| 8.2 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.1 | yes, at its open head | yes | degree of a preimage, with N ≥ 1 real and s disjoint from supp ν |
| 8.3 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1 | yes, at its open head | yes | D(y), (a) D ≥ 0, (f) integer steps |
| 8.3 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3 | yes, at its open head | yes | deg_ν, D_ν, (b) products and W^ι, (c) trivial change, (d) integer steps |
| 8.4 | ArithmeticGaussianGeometriesPartII §4.1 | yes, at its open head | yes | (N1)–(N5), (a) red(W^ι), (b) products, (c) preimages, (e) reduced filtrations |
| 8.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes, at its open head | yes | arithmetic Gaussian geometries, residue data over F̄_P, ldef_ℓ |
| 8.4 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.2 | yes, at its open head | yes | rank jump ≤ ldef_P([t | −1], W^ι ⊕ Λ) |

The open heads read: ContinuousRankLatticesAndFiltrations at 6bd1b315, ContinuousRankLatticesAndFiltrationsPartII at 17e47b7a, and the heads of ArithmeticGaussianGeometriesPartII, ArakelovDegreesOnArithmeticGaussianGeometries, its Part II and EntropyProfilesAndGaussianModels as checked out for this pass. CATZeroSpaces was read on main.

## Not verifiable

- Elaboration of `Suggested.lean`: this pass runs no Lean. The types were compared with the README by reading them.
- The proofs inside AAC26: each cited file was opened and its definitions and statement headers were compared with the README; the Lean proofs behind them were not replayed.
- The step that 7.1(a) names as carrying the difficulty (the equivariance of pullbacks under substitution) is outlined in the README and located in AAC26, LocalConditionsAtPoints/ExpandCondition.lean; I checked it on the two instances of its Check, not in general.
- The routes of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3 and 4.1, which the README says rest on outlined statements of LatticeSystemsWithRealScalingAndPlaces §§13.3 and 13.5: the statements were read, their routes were not.

## Source issues

- none

## For the human reviewers

- **Licence.** Six definitions of `Suggested.lean` (listed in C01) have the defining expressions, and three the names, of AAC26, SaturatedFamilies/Data.lean and Frobenius.lean (GitHub AndrewVSutherland/alpoge-anon-claude, Apache-2.0).
- **Licence.** The ten laws of Frobenius limits (7.3–7.5) are numbered in the order of the statements of AAC26, ProjectiveLineConfigurations/AppRangeCondition.lean; the wording and the grouping into sections are the roadmap's.
- **Not tested.** AAC26 has no table of contents; the arrangement was compared with the folders of the 34 cited files only, not with the complete listing of the repository.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2672457bd159f05be6b5672f99ed06895b05ae6e", "job": "RT-HeightsOfFilteredBinaryForms~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
