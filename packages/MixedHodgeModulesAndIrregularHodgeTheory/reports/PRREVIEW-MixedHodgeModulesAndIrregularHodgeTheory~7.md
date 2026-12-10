# Review of MixedHodgeModulesAndIrregularHodgeTheory (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `88b1f7a`. The change replaces the declared supplier gap for normal fans by citations of AnalyticToricGeometryPartII §0.8, which this pull request adds. I checked that §0.8 (a), (c) and (d) state what 10.4 and 10.7 use, with the same sign convention, and recomputed it on four polytopes; it does. There is no finding. Two small corrections are left: a dangling supplier in untouched Layer 1 text, and the five supplier gaps inherited from `main`. There are also two format notes. Nothing is left for a human to decide beyond the licence records noted before.

## C01 — Untouched text: Layer 1 cites StratifiedSpacesAndTameTopology, which is not a roadmap of the project

Verdier's stratification theorem in 1.1 lists "StratifiedSpacesAndTameTopology §§7.2–7.3 (Whitney stratifications with Nash strata in the semialgebraic case)" among its inputs (`README.md`, 1.1 *Needs:* line 75). The same supplier appears in the Layer 1 Dependencies (line 155), in Scope and ownership (line 1107) and under its own heading in the supplier contracts (line 1176). An implementer of 1.1 has no section to open for that input. There is no such folder on `main`, its pull request is closed, no open roadmap pull request carries it, and it is absent from the merge order. No roadmap on `main` states the existence of Whitney stratifications of semialgebraic or definable sets. AlgebraicTopologyPartII §§16.1a–16.1e, which 1.1 also cites, give condition (b), control data and the first isotopy lemma, not that existence.

The change does not touch this text, so this belongs in a separate pull request. Two repairs would work. If the route through Verdier's Bertini–Sard argument does not use the semialgebraic input, drop the citation in the four places. Otherwise, state the existence statement in Layer 1 of this roadmap with a locator, and cite it from 1.1.

## C02 — Five supplier gaps inherited from `main` are still declared

The README on `main` declares six supplier gaps. This change closes `gap:toric-normal-fan`. Five are still declared, with their "must provide" contracts at lines 1142, 1144, 1150, 1202 and 1208:

- `gap:holonomic-specializability` and `gap:regular-holonomic-stability`, used by 1.5, 4.2 and 5.1;
- `gap:rational-complex-local-system-dictionary`, used by 3.1;
- `gap:toric-rounded-vanishing`, used by the route of 10.7;
- `gap:normal-semigroup-cohen-macaulay`, used by 10.5.

The repair for each is the same: state it as a new section at the end of the layer whose subject it is, and cite that section in place of the token and contract. Alternatively, state it in this roadmap if it is special to it. The layers are:

- SpringerResolutionAndCharacteristicCycles, Layer 9 (holonomic operations), for the first two;
- ComplexComparisonPartII, Layer C6, next to §C6.1;
- AnalyticToricGeometryPartII, Layer 0, after the new §0.11;
- GroebnerGeometry, Layer 2, next to §G2.

This does not block.

## N01 — Scope and ownership does not list AnalyticToricGeometryPartII §0.8

The bullet at line 1110 assigns only §§0.1–0.3 to AnalyticToricGeometryPartII. Layers 10.4 and 10.7 now also rely on §0.8 for normal fans, their regular subdivisions and the identification `W(⌊tD_Δ⌋) = tΔ ∩ M`. Would add "normal fans of lattice polytopes and their regular subdivisions are §0.8".

## N02 — The 10.7 *Needs:* line attaches the remaining gap to §0.8

At line 1030, "AnalyticToricGeometryPartII §§0.3, 0.8 (gap:toric-rounded-vanishing)" reads as if §0.8 carried the vanishing statement. The Layer 10 Dependencies line already writes "§§0.3, 0.8 with gap:toric-rounded-vanishing"; the same wording would fit here.

## Previous findings

- R01 of the previous review concerned the description of the pull request that added this folder. It does not bear on this pull request.
- D01 (acceptance resting on the six declared supplier gaps) is partly repaired. Line 1200 now reads "AnalyticToricGeometryPartII §0.8 (normal fans of lattice polytopes: the normal fan of a full-dimensional lattice polytope …)" in place of the `gap:toric-normal-fan` contract. The other five remain (C02).

## Verified sound

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.4 Definition, *Needs:* (line 989) | AnalyticToricGeometryPartII §0.8 | yes, added here (its README line 179) | yes: (a) the normal fan, (c) the divisor `D_Δ` | the definition itself needs only §§0.1–0.3; §0.8 serves the API bullet |
| 10.4 Definition, *Needs:* (line 989) | AnalyticToricGeometry Layer 0, items 1, 2 and 6 (completed, on `main`) | yes | yes: item 1 the integral lattice `ℤ^n ⊂ ℝ^n`; item 2 `C_Δ` as a lattice-rational `PointedCone`; item 6 its lattice points as `dualSemigroup` of the dual cone (Tau Ceti `TauCeti/Geometry/Toric/Algebraic/DualSemigroup/Basic.lean`) | `C_Δ` need not be salient, and the definition does not ask it to be; Gordan (`IsToricCone.fg_dualSemigroup`) needs the dual cone salient, that is `Δ` full dimensional, which 10.5 assumes |
| 10.4 Definition, *Needs:* (line 989), first Check | PadicDifferentialEquationsAndRigidCohomology §RD.6.53 (on `main`, earlier in the merge order) | yes | yes: smooth proper geometrically connected curve in characteristic 0, `χ_dR = r·χ(U) − Σ Irr_z` | `U = G_m`, `d + dx`: `χ(U) = 0`, `Irr_0 = 0`, `Irr_∞ = 1`, `H⁰ = H² = 0`, so `dim H¹ = 1`, as the Check says |
| 10.4 API bullet (line 995) | AnalyticToricGeometryPartII §0.3 | yes | yes: `H⁰(O(D))` is free on `χ^u`, `u ∈ W_Σ(D)` | `⌊aP⌋` is integral, so §0.3 applies |
| 10.4 API bullet (line 995) | AnalyticToricGeometryPartII §0.8 | yes | yes: (c) `W_(Σ′)(⌊tD_Δ⌋) = tΔ ∩ M`, rational `t ≥ 0`, every subdivision; (d) a regular subdivision exists | `P = D_Δ` on Σ′ by the character divisors of §0.1 |
| 10.7 *Needs:* (line 1030) | AnalyticToricGeometryPartII §§0.3, 0.8 | yes | yes: the regular refinement of the route is (d); the global sections are (c) with §0.3 | the vanishing remains a gap (C02) |
| 10.7 *Needs:* (line 1030) | AnalyticToricGeometry Layer 0 (completed, on `main`) | yes | yes: item 4 regular cones, item 5 fans and subdivisions, item 9 the fan scheme `X_Σ` over `Spec ℂ`, for the regular refinement and its toric variety in the route | the citation is unchanged; the changed clause beside it is §0.8 |
| Layer 10 Dependencies (line 1065) | AnalyticToricGeometryPartII §§0.1–0.3 and 0.8 | yes | yes, as above | — |
| Supplier contracts (line 1200) | AnalyticToricGeometryPartII §0.8 | yes | yes: (a), (d), (c); its "refinement" is §0.8's "subdivision" | the coefficient sign `−min⟨u, v_ρ⟩` agrees with §0.8 |
| AnalyticToricGeometryPartII §0.8 (d), which 10.4 and 10.7 use | WeilConjectures §6.3 (on `main`) | yes | yes: its third API bullet makes a regular projective subdivision of every complete fan a target | earlier in the merge order |

Adversarial pass:

| Statement | Instances tried | Left side | Right side | Result / change |
|---|---|---|---|---|
| 10.4 API bullet with §0.8 (c), `φ = x` | `Δ = [0,1]`, rays `±1`, `a = 1` and `a = 1/2` | `{m : h(m) ≤ 1} = {0,1}`; `{m : h(m) ≤ 1/2} = {0}` | `h_Δ(1)=0`, `h_Δ(−1)=−1`, `D_Δ = D₋`; `W(D₋) = {0,1}`; `⌊D₋/2⌋ = 0`, `W(0) = {0}` | Equal; no change |
| Same, `φ = x + x⁻¹` | `Δ = [−1,1]`, `a = 3/2` | `{m : −3/2 ≤ m ≤ 3/2} = {−1,0,1}` | `D_Δ = D₊ + D₋`; `⌊(3/2)D_Δ⌋ = D₊ + D₋`; `W = {−1,0,1}` | Equal |
| Same, `n = 0`, `φ` constant | `Δ = {0} ⊂ ℝ⁰`, `a = 0` | span of `x⁰`: `ℂ`, dimension 1 | fan `{0}`, no rays, `D_Δ = 0`, `W(0) = M = {0}`: dimension 1 | Equal; `a = −1` excluded on both sides (`t ≥ 0`, `a ≥ 0`) |
| §0.8 (c)–(d) as used by 10.7, non-regular normal fan | `φ = x + y + (xy)⁻¹`, `Δ = conv((1,0),(0,1),(−1,−1))` | rays `(−1,−1)`, `(2,−1)`, `(−1,2)`, each `h_Δ = −1`; cone determinants 3, 3, 3 | adding `(1,0)`, `(0,1)` (each `h_Δ = −1`) gives determinants 1, 1, 1 in one cone; `W_(Σ′)(D_Δ)` = the 4 points of `Δ ∩ ℤ²` (Pick: 1 interior, 3 boundary) | Consistent; (d) is needed |
| Sign of the contract at line 1200 | `Δ = [0,1]`, ray `−1` | stated coefficient `−min(0, −1) = 1`: `W(D₋) = {0,1} = Δ ∩ ℤ` | opposite sign `−1`: `W(−D₋) = ∅` (§0.2 Check) | Stated sign is right |
| Headline 10.6 (Suggested.lean, unchanged) | `φ = x + y` on `(G_m)²`; `φ = x + y + (xy)⁻¹` | `dim H² = 1·1 = 1` (Künneth); 3 | `2!·(1/2) = 1`; `2!·(3/2) = 3` | Equal |
| 1.1 *Needs:* StratifiedSpacesAndTameTopology §§7.2–7.3 (C01) | `main`, open pull requests, merge order, board | no folder on `main`; pull request closed; not in the merge order | the roadmap resolver finds it nowhere | Untouched text (C01) |

- Source locators checked against the text: Yu §4, the definition on p. 25 and (24)–(25) on p. 26, and Theorem 4.6 on p. 31, the locators on the changed lines (Yu lines 1336–1342, 1376, 1389–1396 and 1663–1667). Each supports the statement as written: Theorem 4.6 is for any smooth toric compactification with simple normal crossing boundary.
- Supplier sections opened: AnalyticToricGeometryPartII §§0.1, 0.2, 0.3, 0.8 at this head; WeilConjectures §6.3 on `main`; HeightsRationalPointsAndObstructions §3.15 on `main`; ConeComplexesAndSubdivisions (open) §§7.1–7.4 and its consumer entries.
- Rerun of the automatic checks: every check 0 except the check on changes outside the roadmap folder (set aside below). Notes: a bare `import Mathlib`; five inherited gaps (C02).
- Dependency check: `depcheck: 30 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/MixedHodgeModulesAndIrregularHodgeTheory/Suggested.lean`: the only warning is `declaration uses sorry` at line 155. The file is unchanged since `88b1f7a`, so the 13 signatures stand as elaborated.
- Changes outside the folders the pull request names as its own: none. Record check: 0 layers or headings removed or retitled, 0 Lean declarations changed.
- Overlap check: read KloostermanMomentsAndPotentialAutomorphy, LefschetzPencilsAndVanishingCycles and EtaleDualityAndPerverseSheaves (none affected by the change), and ConeComplexesAndSubdivisions (open), which plans normal fans of rational-normal polyhedra and names this roadmap as a consumer. Shared object: normal fans of lattice polytopes, owner AnalyticToricGeometryPartII §0.8 (on `main`, earlier than the open roadmap), which this roadmap cites.
- Source independence: changed passages only. 5 passages were compared with Yu §4, pp. 25–26, with no wording shared. The largest share of locators is FSY, about 36 of 141 by a rough count. No layer was added, removed or reordered, so the contents comparison of the earlier reviews stands.
- Research link: the roadmap states Saito's direct-image and abelianness theorems (Sai88, Sai90), the Esnault–Sabbah–Yu `E₁`-degeneration (ESY, 2017), the Fresán–Sabbah–Yu classicality criterion (FSY, 2022) and the Adolphson–Sperber/Yu Newton theorems (AS 1997; Yu 2014), which FSY use for the Hodge theory of Kloosterman connections; README summary.

## Not verifiable

- None for the changed passages. The description's account of the other 36 folders was not checked here; each has its own review.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folder except supplier additions (it matters because an edit elsewhere would merge unreviewed) counted 24 changes in other roadmap folders when I reran it without the pull request's list of its own folders. Every one of those folders is changed by this pull request and has a review of its own, and the run of the checks on this head, which had that list, passed.

## Source issues

- **Error** in Yu at §4(a), p. 26: the source says that when the origin lies in the interior of `Δ(f)`, the map `f : U → A¹` is proper. That fails for `x + x⁻¹ + y + y⁻¹`, whose zero fibre is a positive-dimensional affine curve. It should say only that the Newton filtration is then exhaustive. Affects nothing (the README's 10.4 Check already says so).

## For the human reviewers

- Licence: the manifest records Sai88, Sai90, Kash86 and AS with an `answered-by` licence class (the operator's answer); their status rests on that answer, as in the earlier reviews.
