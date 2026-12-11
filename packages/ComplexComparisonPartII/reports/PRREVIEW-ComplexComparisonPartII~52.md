# Review of ComplexComparisonPartII (pull request #4811 at 560cf8e)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 149 changed lines since `8d192db`. It covers the new §C5.8 (Griffiths's residue description) and §C6.7 (direct images of local systems along fibre bundles), their Checks, the added consumer, dependency, contract and reference lines, the sections and suppliers they cite, Batyrev–Cox, Deligne and Hatcher at the cited locators, the build and the dependency check. Both findings of the previous review are repaired, and the statements and Checks of C5.8 and C6.7 are correct. One finding remains: the group-cohomology clause of C6.7 rests on the contractibility of the universal cover of an aspherical manifold, which none of the sections its `*Needs:*` line cites provides (R01). There are two small corrections and no format note; nothing is left for the human reviewers to decide.

## R01 (P2) — C6.7 derives the group-cohomology clause from a contractible universal cover, and the sections it cites give only a simply connected one

An implementer who follows the `*Needs:*` line of C6.7 cannot prove that the stalk is `H^q(π₁(F_s, t), V_t)`: the step that turns asphericity into a free resolution has no cited provider.

The route says (line 4502) "A connected aspherical manifold has a contractible universal cover, whose singular chains are a free resolution of `ℤ` over the group ring", and the `*Needs:*` line cites, for this, "UniversalCovers Stages 0–2". Those stages construct the cover, prove it simply connected, give the action of `π₁` and the Galois correspondence. That the cover has the higher homotopy groups of the base is Stage 3, item 10 (`p_* : π_n(X̃) ≅ π_n(X)` for `n ≥ 2`), which is not cited. Passing from vanishing homotopy groups to contractibility needs Whitehead's theorem for spaces of CW type (AlgebraicTopology §8.5, Tau Ceti's `ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`) and the CW type of the manifold, noncompact in the consumer's use (punctured curves); neither is cited. AlgebraicTopology Stages 2.6 and 6.1, which are cited, give local coefficients, direct cochains and homotopy invariance, not this.

The smallest repair is in the route sentence and the `*Needs:*` line, with the same additions in the C6.7 sentence of Layer C6's Dependencies. Either of two routes works:

1. Avoid contractibility: the universal cover is simply connected with vanishing higher homotopy groups (UniversalCovers Stage 3, item 10), so by the absolute Hurewicz theorem (AlgebraicTopology §8.3, Tau Ceti's `HomotopyGroup.bijective_hurewicz`) its reduced singular homology vanishes, and its singular chains are a free resolution of `ℤ` over the group ring.
2. Keep contractibility: cite UniversalCovers Stage 3, AlgebraicTopology §8.5 and the section that gives the manifold CW type (AlgebraicTopology takes smooth triangulations from GeometricTopology Layer 11.3).

In either case the last step is already in the pinned Tau Ceti and would be named: `IsQuotientCoveringMap.cochainComplexIsoLinearYonedaObj` and, for a contractible cover, `IsQuotientCoveringMap.cohomologyIsoGroupCohomology` (`TauCeti/AlgebraicTopology/Cohomology/Twisted/Direct/GroupCohomology.lean`) identify direct local-coefficient cochains of the base of a quotient covering with `Hom_G` from the singular chains of the cover, and the cohomology with Mathlib's group cohomology.

## C01 — Hatcher proves homotopy invariance of cohomology with local coefficients on p. 334, not p. 333

The route of C6.7 (line 4498) cites "Hatcher, §3.H, printed p. 333" for the homotopy invariance of cohomology with local coefficients. Page 333 has the homology statement (the map induced by a bundle map depends only on the homotopy class); the cohomology groups are defined at the foot of that page and their homotopy invariance is on p. 334. §C6.1 of this README already gives the locator "Hatcher, §3.H, printed pp. 333–334"; the same range is right here.

## C02 — The build guide and the Layer C5 introduction still describe C5 as seven parts ending with C5.7

Lines 80–84 ("C5 is the de Rham layer, in seven parts: …") and lines 2173–2177 ("Its seven parts are: … (C5.7)") list C5.1–C5.7, so a reader of either overview does not learn that C5 now ends with Griffiths's residue description; the build guide's sentence on C6 likewise stops at the adic comparison and does not mention C6.7. A supplier addition leaves old lines as they stand, so this belongs to the next revision of this roadmap: "eight parts", with C5.8 added to each list, and a clause for C6.7.

## Verified sound

### The previous review's findings

- R01 (toric generality credited to Batyrev–Cox): repaired. Lines 3847–3851 now read "outside the middle degree; in the middle degree they give an exact sequence whose extra term vanishes when cup product with the class of the hypersurface maps the ambient cohomology of degree `m − 1` isomorphically onto that of degree `m + 1`", with "BC, Theorem 10.13 and Remark 10.14, p. 34". BC lines 1341–1352: `d = m + 1`, degrees `d − 2`, `d` ✓.
- R02 (Gysin map, residue sequence, Bott's vanishing unowned): repaired. The primitive part is "the kernel of `h ∪ − : H^m(X, ℂ) → H^(m+2)(X, ℂ)`"; the second paragraph of C5.8 states the Euler sequence, Bott's vanishing and the residue sequence of a smooth divisor as inputs proved in the section; the `*Needs:*` line cites `LogDeRham`, `logAnalytification` and AlgebraicModuliForArithmeticGeometry §1.2.
- C01 (description omits §C5.8): repaired; the table row reads "ComplexComparisonPartII | §C5.8, §C6.7" and two paragraphs describe both sections.
- C02 (seven parts): not repaired; raised again as C02.
- N01 (deprecated alias in `Suggested.lean`): repaired, `contMDiff_subtypeVal`. N02 (quadric wording): repaired, "the middle cohomology `H^m`". N03 (`F` for polynomial and filtration): repaired, the polynomial is `f`.

### Adversarial table

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| C5.8 isomorphism, quartic Check | `m = 2`, `d = 4`, `q = 0,1,2` | `(1+t+t²)⁴` coefficients `1,4,10,16,19,16,10,4,1` (sum 81); degrees 0,4,8: `1,19,1`; K3 primitive `1,19,1` | agree | none |
| C5.8, cubic Check | `m = 1`, `d = 3` | degrees `0, 3` of `(1+t)³`: `1, 1`; genus 1 | agree | none |
| C5.8, quadric Check | `d = 2`, `m = 1, 2, 3` | degree `2q − m`; `m = 2`: `q = 1`, line of type (1,1), `2 − 1 = 1`; `m` odd: no integer `q`, `H^m = 0` | agree | none |
| C5.8, `d = 1` | hyperplane | degree `q − m − 1 < 0`; `H^m(ℙ^m)_prim = 0` | agree | none |
| Primitive part as `ker(h ∪)` | `m` odd; `m` even | odd: `H^(m+2)(X) = 0`, all of `H^m`; even: target a line, `h^(m/2+1) ≠ 0` as `∫_X h^m = d`, codimension 1 | equals image of `Res` | none |
| Degree of the form | `P·Ω₀/f^(q+1)` | `deg P + (m + 2) − (q+1)d = 0` | homogeneous of degree 0 | none |
| Filtration index | `q = 0` | simple pole, residue a holomorphic `m`-form, `F^m = F^(m−q)` | agree | none |
| Euler sequence, exterior powers | `j = N + 1`; `N = 1`, `j = 1` | `0 → 0 → O(k − N − 1) → Ω^N(k) → 0`; `Ω¹ = O(−2)` on `ℙ¹` | `Ω^N ≅ O(−N−1)` ✓ | none |
| Bott's vanishing by descending induction | step `j + 1 → j`, `i = N` | `H^N(O(k−j−1)) ≠ 0` iff `k ≤ j − N ≤ 0`; excluded by `k > 0` | true | none |
| Residue sign rule | `β ∧ dlog z ∧ η` | `= (−1)^(deg β) dlog z ∧ β ∧ η`, residue `(−1)^(deg β) β|_D ∧ η|_D` | agree | none |
| Pole-order filtration | degree `k`, level `p` | Deligne (3.1.10.1)–(3.1.10.2): `P^(p−k)` of `j_*O` = poles of order `≤ k − p + 1` | agree | none |
| Truncated pole-order complex | `k = m+1`, `k = m`; `p = m + 1` | `Ω^(m+1)((m+2−p)X)`, `Ω^m((m+1−p)X)`; at `p = m+1` the second is `H⁰(Ω^m) = 0` | agree, twists `(k−p+1)d > 0` | none |
| Injectivity on `Ω^(≥p)(log X)` | `m` odd, `p ≤ (m+1)/2` | `F^pH^(m+1)(ℙ)` a line; `h^((m−1)/2) ∈ F^(p−1)` iff `(m−1)/2 ≥ p − 1` | spanned by `δ(h^((m−1)/2))` | none |
| Graded quotient | `p = m + 1 − q` | `S_((q+1)d−m−2)` modulo `f·S_(qd−m−2)` and `d`-exact; BC Theorem 10.6 with `d_BC = m+1`, `p_BC = m+1−q` | agree | none |
| BC locators | Theorem 10.6, 10.13, Remark 10.14 | BC lines 1237–1258 printed p. 31, Lemma 10.7 p. 32; 1341–1352 printed p. 34 | agree | none |
| Deligne locators | (3.1.5.2), (3.1.11) | deligne-hodge2 line 1026 on printed p. 32; line 1099 on printed p. 34 | agree | none |
| C6.7 Check 1 | `ℂ^×`, rank one, monodromy `a` | `H⁰ = ker(a−1)`, `H¹ = coker(a−1)`: `ℂ, ℂ` for `a = 1`; `0, 0` otherwise | agree | none |
| C6.7 Check 2 | `A = ℂ[x,y]/(x,y)²`, monodromy `1 + x`, `W = A/𝔪` | `ker(x) = 𝔪`, dim 2; `𝔪 ⊗ A/𝔪 = 𝔪/𝔪² = 𝔪`, dim 2; `f_*(V ⊗ W) = ℂ`, dim 1 | Check true, freeness needed | none |
| C6.7 Check 3 | `ℂ × ℂ^× → ℂ` | fibre `ℂ^×`, `H¹ = ℂ`, trivial bundle | constant sheaf `ℂ` | none |
| C6.7 projection formula | `W ≅ A^n` on contractible `U` | both sides `(R^q f_* V)^n` | iso | none |
| C6.7 group cohomology clause | fibre `ℂ^×`; route step | `H^q(ℤ, V_t)` = Check 1 values; contractibility of the cover: no cited provider | statement true, route uncited | R01 |
| Hatcher locator | §3.H | hatcher-at lines 14562–14564 (p. 333, homology), 14599–14600 (p. 334, cohomology) | page off by one | C01 |
| `holomorphicPoincare` (Lean) | elaborated type before and after | only the proof argument `contMDiff_subtypeVal` changed | statement unchanged | none |

### Supplier and internal citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| C5.8 | `properPureHodge` (C5.3) | yes, line 2863 | yes: form-degree Hodge filtration | none |
| C5.8 | `relativeHodgeBundles` (C5.3) | yes, line 2883 | yes: `E₁`-degeneration, any base over `ℚ`, here a point | none |
| C5.8 | `regularSingularDeRhamComparison` (C5.6) | yes, line 3729 | yes: `(O_U, d)`, log extension with residue 0 | none |
| C5.8 | `LogDeRham`, `logAnalytification` (C5.5) | yes, line 3385 | yes: log complex, `Res_z(dlog z ∧ η) = η|_(z=0)` | none |
| C5.8 | `properDeRhamBetti`, `multiplicativePeriodInterface` (C5.1) | yes, lines 2432, 2442 | yes: comparison and cup products | none |
| C5.8 | `integralLineBundleChernClass`, `chernFubiniStudyIntersection` (C5.4) | yes, lines 3187, 3258 | yes: `c₁`, `(i/2π)Θ` represents it, `∫_Z c₁(L)^d` = degree | gives `∫ H^(m+1) = 1`, `∫_X h^m = d` |
| C5.8 | `boundedOperatorHyperGaga` (C5.1) | yes, line 2359 | yes: proper `X`, bounded complex | none |
| C5.8 | AlgebraicModuliForArithmeticGeometry §1.2 | yes, `main` line 322, 350 | yes: cohomology of `O(n)` on `ℙ^N_A` | none |
| C5.8 | Mathlib `AlgebraicGeometry.Proj.basicOpenIsoSpec` | yes, `Mathlib/AlgebraicGeometry/ProjectiveSpectrum` | yes: `D_+(f)` affine for positive degree | `d ≥ 1` |
| C6.7 | §C6.1 | yes, line 4020 | yes: sheaf/native dictionary and sheaf/singular comparison for finite `Λ`, extended here | none |
| C6.7 | Tau Ceti `TauCeti.LocalCoefficientSystem` | yes, `TauCeti/AlgebraicTopology/LocalCoefficient.lean` | yes: functor from the fundamental groupoid to `ModuleCat R`, any ring | none |
| C6.7 | AlgebraicTopology Stages 2.6 and 6.1 | yes, `main` lines 387, 1948 | yes: direct cochains, homotopy invariance | none |
| C6.7 | UniversalCovers Stages 0–2 | yes, Completed | no: simply connected cover and `π₁` action; higher homotopy of the cover is Stage 3 | R01 |
| C6.7 | SchemeAndStackFoundations §§2.1–2.2 | yes, `main` lines 4383, 4473 | yes: `R^i f_*` as sheafification of `V ↦ H^i(u(V), F)` | none |
| Consumer line | MordellLawrenceVenkateshPartII §8.6 | yes, head lines 2394, 2417 | yes | none |
| Consumer line | MappingClassGroupsAndCanonicalRepresentations §§4.5, 5.4, 5.6, 5.7, 5.9, 6.3 | yes, head lines 1010, 1350, 1421, 1440, 1491, 1923 | yes: each *Needs:* cites §C6.7 | none |

- Source locators checked against the text: 7 (BC Theorems 10.6, 10.13, Remark 10.14; Deligne (3.1.5.2), (3.1.10), (3.1.11); Hatcher §3.H pp. 333–334). Of the seeded sample, only C6.1 lies in text the change relies on: its Hatcher §3.H, pp. 333–334 locator agrees with the text. The other fourteen targets are in untouched text the change does not affect. The README flags no locator as unverified.
- Library declarations opened at the pins: Mathlib `AlgebraicGeometry.Proj.basicOpenIsoSpec`; Tau Ceti `TauCeti.LocalCoefficientSystem`, `TauCeti.IsAspherical`, `IsQuotientCoveringMap.cohomologyIsoGroupCohomology`, `TauCeti.singularChainsResolution` (both require `ContractibleSpace`), `HomotopyGroup.bijective_hurewicz`.
- Cross-roadmap citations resolved: 8 (AlgebraicModuliForArithmeticGeometry §1.2; AlgebraicTopology §§2.6, 6.1, 8.3, 8.5; UniversalCovers Stages 0–3; SchemeAndStackFoundations §§2.1–2.2; the two consumers at this head).
- Record: 146 insertions, 3 deletions; all 8 layers of the merge-base README present with their titles; C5.8 and C6.7 are the next free ids at the ends of Layers C5 and C6, before the layers' Examples and Dependencies; neither carries a record line; no old line changed except by a sentence appended in the Dependencies paragraphs and the Deligne reference entry.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: four `sorry` warnings, no other warning, no error. The pull request changes no Lean statement, so no new padding probe was needed.
- Dependency check output: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`.
- Description: its sentences on §C5.8 and §C6.7 and the table row agree with the head; it states an order against the other open pull requests that change this README.
- Downstream use: MappingClassGroupsAndCanonicalRepresentations' `R^q π°_* V` for local systems of `A`-modules on the punctured universal curve, 5 clauses: coefficients `A` → C6.7 dictionary; fibre bundle, not proper → C6.7; stalk = fibre cohomology → C6.7 first bullet; stalk = group cohomology of the fibre group → C6.7 first bullet (route: R01); projection formula → C6.7 second bullet.

Overlap check: read ComplexKahlerGeometry (on `main` and at the open heads), Hyperfunctions and EtaleCohomologyFoundations; nothing shared. No other roadmap, open or on `main`, states direct images of local systems along fibre bundles in sheaf form, Griffiths's residue theorem or Bott's vanishing; AlgebraicTopology owns direct local-system cochains and their homotopy invariance, which C6.7 cites.

Source independence: changed passages only; 12 passages compared with 3 sources (C5.8's statement, inputs, route and four Checks against BC §10 and Deligne (3.1.5)–(3.1.11); C6.7's statement, route and three Checks against Hatcher §3.H), nothing shared beyond formulas and standard names; largest share among the changed passages BC, 2 of 5 locators; contents not compared, since no layer is added, removed or reordered.

Research link: Layer C5's comparisons (Grothendieck 1966; Deligne 1970, 1971) feed Lawrence–Venkatesh's period-map method: C5.8 gives the hypersurface Hodge numbers used in MordellLawrenceVenkateshPartII §8.6, and C6.7 the direct images of local systems on the universal curve used for Landesman–Litt's rank bounds in MappingClassGroupsAndCanonicalRepresentations. Basis: the README's Downstream consumers and the consumers' READMEs.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
