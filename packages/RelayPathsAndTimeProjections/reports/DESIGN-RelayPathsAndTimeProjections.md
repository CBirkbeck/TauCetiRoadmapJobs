# Design report: DESIGN-RelayPathsAndTimeProjections

## What the design covers

The design plans Part I of RelayPathsAndTimeProjections in seven layers, 25 sections and 67 Checks. The files are `design/README.md`, `design/plan.json` and `sources.toml`.

- **Layer 0** holds the general inputs, each at its natural generality: separation by a finite decomposition (0.1); fixed points of commuting idempotents (0.2); Boolean actions (0.3); Levi's lemma for paths (0.4); difference-constraint sets with Fourier–Motzkin projection over any nontrivial densely ordered abelian group (0.5); linearization over a commutative semiring (0.6); matrices over categories enriched in commutative monoids (0.7); the two-sided Peirce decomposition (0.8); and block data on lanes with the assembled operator (0.9).
- **Layers 1–6** restate filed §§1–15 under minor ids equal to the filed section numbers (1.1–1.4, 2.5–2.8, 3.9, 3.10, 4.11, 4.12, 5.13, 6.14, 6.15). The filed comparison §16 is 6.16.
- **Headlines.** (1)–(9) sit where the filed text puts them.
- **Suppliers.** The only suppliers are Mathlib (3b556f8) and Tau Ceti (cfcbe3f). No roadmap supplies anything.
- **Notions moved down.** Two notions that the filed text takes from roadmaps that are triaged targets only are stated here in Layer 0 (see below).
- **Comparisons only.** SaturationAndQuantifierElimination §3.2, EnrichedCategories §8.1.3 and TensorProductCombinatorics §1.3 are compared, not used.

## Inputs read

- The filed text, the target file and the triage report of this package.
- The library files of OAI26lib at commit a2bbc6f: P4/Relay/Defs, Basic, Attach, Path, Support, Recipe, Fan/Evaluations, Fan/Good, Layout, Bounds and Gauge; P4/Word, P4/Sector and P4/SectorProjection; P3/Paired/Blocks and P3/Paired/Tag; BinSum. All were fetched through the sources service. None contains a sorry, an admit or an axiom.
- The manuscript OAI26SAC3, pp. 309–310 (OAI26SAC3 lines 15104–15185 of the fetched text).
- EnrichedCategories, SaturationAndQuantifierElimination and TensorProductCombinatorics on main, and the sibling design ActivationOfProjectedProductsPartV as a model of shape.
- Every Mathlib and Tau Ceti name in the README, checked at the pins in the content checkout.

## Supplier citations and the section check

- **PairedComplexesAndTheCapacityDeterminant** (Notation and conventions, §§1(a–c), 2(a–c), 3(a), 5(a)) and **PlacedFormatsAndFrequencyMeasuresPartII** §8. Their board packages hold only filed.md, target.md, sources.toml and a triage report. Neither is on main, in ORDER.txt or in an open roadmap pull request. So what this roadmap needs from them is stated here: 0.9 and 0.3, with gaps whose supplier is this roadmap.
- **SaturationAndQuantifierElimination** and **EnrichedCategories** are on main. The filed text cites them as the nearest roadmaps for general results it states itself. They are recorded under *Compared only* and are not suppliers.
- **The section check** reports 0 findings, and `roadmaps resolve` finds no unresolved citation or Lean name.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, composition | f(x,y) = (y,0), g(x,y) = (x,0) on ℚ² | f·g = (y,0), g·f = 0, Mathlib f * g = g·f = 0 | orders differ as stated | Check |
| Conventions, root order | I = {0,1}, t_0 = t_1; t_1 < t_0 | root 0, then 1; {0 ≼ 1} = {t_0 − t_1 ≤ 0}, {1 ≼ 0} = {t_1 − t_0 < 0} | holds | Check |
| Conventions, depth constant | s = (1, 2, 5/2) | d = ⌊5/2⌋₊ + 1 = 3 | holds | Check |
| Conventions, sign of delays | switch ({0},0) → ({0,1},1), t_0 = u_0 = 0, u_1 = −H | u_1 < u_0, diameter H, delay H | holds | Check |
| Conventions, window orientation | s = (1,2,5/2), t_1 − t_0 = 1 and 3 | 1 ∈ [1,2], 3 ∉ [1,2] | holds | Check |
| 0.1 | e_1 = 0 on ℚ; e_1 = e_2 = ½ | id and 0 agree after e_1 and differ; u = 1 | fixedness needed; no orthogonality needed | Checks |
| 0.2(b) | e(x,y) = (x,0), f(x,y) = (x,x) on ℚ² | e∘f(x,y) = (x,0), f∘e(x,y) = (x,x); Fix(e∘f) = ℚ×{0}, Fix e ∩ Fix f = {0} | commutation needed | Check |
| 0.2 route (b) | general | e(f x) = x gives e x = e(e(f x)) = x and f x = f(e(f x)) = e(f(f x)) = x | holds | none |
| 0.3(a) | 𝔅 = {⊥, σ, σᶜ, ⊤}, c = 0 except c(⊤) = 1 | c(σᶜ) = 0 ≠ 1 − c(σ) = 1; c(σ ⊔ σᶜ) = 1 ≠ 0 | complement law independent | Check |
| 0.3 | subsets of {1,2} on ℚ²; u = diag(1,0) | diag(1,0) + diag(0,1) = 1, product 0; c(⊤) = u ≠ 1 | partial units allowed | Checks |
| 0.4 | a = x, b = y·w, c = x·y, d = w; a empty | e = y; e = c | holds, route via length split | Checks |
| 0.5(c) | {x_0 < x_1 < x_2}, K = {0,2} | {x_0 < x_2} (density) | holds | Check |
| 0.5(c) | {x_1 ≤ x_0} ∩ {x_2 ≤ x_1}, K = {0,2} | {x_2 ≤ x_0}; constraints on K alone would give everything | pairing needed | Check |
| 0.5(c) | K = {k}, S nonempty | projection is everything (shift by a constant) | holds | Check |
| 0.6 | S = ℕ[C₂], [1]·p + [−1]·p | coefficient [1] + [−1], two terms; image in ℤ is 0 | ℤ-coefficients would lose counts | Check |
| 0.7 | F from (A) to (B₁,B₂), G to (D) | (F·G) = F_11·G_11 + F_12·G_21 | order of product as stated | Check |
| 0.8 | Boolean semiring {0,1}, e_1 = e_2 = 1 | families (1,0) and (1,1) both sum to 1 | orthogonality needed | Check |
| 0.9(d) | constant blocks (1,−1,−1,1) on ℚ | matrix [[1,−1],[1,−1]], square 0; (D1)–(D4) each 0 | holds | Check |
| 0.9(d) | constant blocks (1,−1,1,1) | p·a + c·p = 2; square [[0,−2],[2,0]] | fails (D3), as predicted | Check |
| 0.9(d) components | general | old→old a_(j−1)a_j + b_(j−1)p_(j+1) = (D1) at j−1; old→new (D2) at j−1; new→old (D3) at j; new→new (D4) at j | matches library Blocks.d and BinSum.mat | none |
| 1.1(c) | I = {0}, j = 1 | Ch({0,1},1) = {t_1 < t_0}, so Ch({0,1},0) = {t_0 ≤ t_1} | (1) holds with ties | Check |
| 1.1(d) | Sp({i},H), Sp({0,1},H) | everything for H ≥ 0, empty for H < 0; {|t_0 − t_1| ≤ H} | holds | Check |
| 1.2 | zero packet | all laws 0 = 0 | a full packet fitting every range | Check |
| 1.3(e) | I = ∅ | leaf(∅,j) = 0, ins(∅,j)·rm(∅,j) = u_∅ = 0 = sw·rm by (P6) | consistent | Check |
| 1.3 | rm·ins = u_J? | ρ_(J,j)·rm·ins = 0 but ρ_(J,j)·u_J = ρ_(J,j) | reverse of (2) fails | Check |
| 1.4 | hi < lo; lo = 0 with J = {0,1}, j = 0, r = 1; I = {r} | all units 0; a tie lies in W ∩ Ch(J,0), so step (i) fails; rm = A·u_I | 0 < lo needed | Checks |
| 2.5 | switch, leaf and drop steps, s = (1,2,5/2) | u_1 = −H fits the switch; u_1 < u_0 cannot fit the leaf step; t_1 = 1 fits the drop, t_1 = 5/2 does not | holds | Checks |
| 2.6 | switch; two switches keeping 0; leaf step | delay H (sharp); budget H < 2H; budget 0 | holds | Checks |
| 2.7 | empty paths at ({0,1},0) and ({0,1},1); cut of ⊤ | ρ_0 + ρ_1 = u_I; ρ_x·u·ρ_x = ρ_x | holds | Checks |
| 2.8(b) | zero packet; empty path; drop of 1 from ({0,1},0) | converse fails; A ∩ Reg ∩ B ≠ ∅; U = everything | holds | Checks |
| 3.9(a) | Leaf − Leaf | two terms per diagonal entry, value 0 | terms kept | Check |
| 3.9(c) | Leaf(∅,j), Sw(∅,j) | no entries, value 0; ins(∅,j) = u_∅·ins(∅,j) = 0 | consistent | Check |
| 3.9(b) criterion | all-zero packet with X_I = ℚ | the identity has zero entries, yet ≠ 0 | fixedness needed | Check |
| 3.10 (6) | F = 2·Ins({0},1), G = 2·Sw({0,1},2), N = 3 | entry (0,2) has 2·2 + 2·2 = 8 terms > 2^2, ≤ 2^5 | a term beyond l + l′ is needed | Check |
| 3.10 (G5) | Ins(I,j) | Leaf at (i,i), Sw at (i,j), j ∉ I: one term per entry | (G5) holds; not sharp (l = 1 suffices) | Check |
| 3.10 (G4) | two-switch path keeping 0 | (6) gives 2H, (G4) gives H | holds | Check |
| 4.11 | n = 1 | Rm(∅,0)·Leaf(∅,0) = 0, Res_1 = Pre_1 = 1_[1], Err_1 = 0, App_(1,k) = 1_[1] for k ≥ 1, fuel(1) = 2d | Λ_1 = 1_[1] | Check |
| 4.11 | n = 2 | Pre_2 subtracts the path ({0,1},1)→({1},1)→({0,1},1); Err_2 = −[({0,1},1)→({1},1)→({0,1},0)], one switch | holds | Check |
| 4.11 | Res_2, factor at 1 | Rm({0},1)·Leaf({0},1) has only entry (0,0) | the root row is empty | Check |
| 4.12 (E1) | general N | factor (N+3; 0,0); Π_(k+1): k(3+2N) + N + 3 + N = (k+1)(3+2N); N(3+2N) = 2N² + 3N ≤ 5(N+1)² ≤ 20M | holds | none |
| 4.12 (E2) | j ≤ N − 2 | j(3+2N) + 2N + 2 ≤ 2N² + N − 4 ≤ (N+1)(3+2N); at most N terms | holds | none |
| 4.12 (E3) | induction step | (N+1)(3+2N) + 2N + 1 = 2N² + 7N + 4 ≤ 20(N+1)²; fuel ≤ d(N+1), so 20d(N+1)³ ≤ 20M | holds | none |
| 4.12 (E4) | O, S°, Sw·O, P, U, J | 20M+1+N ≤ 50M; 1+50M+N ≤ 60M; 70M+2N+2 ≤ 110M; 100M+2+2N ≤ 110M; delays [0,H], [0,0], [0,2H], [0,2H], [0,2H], [0,2H] | holds; J_n has 2H (filed and library: 4H, also valid) | README states 2H |
| 4.12 (L) | W°_1 for s = (1,2,5/2) | single path switch 1, drop 0, switch 0, drop 1; times 0; (0,−1); −1; (−2,−1); −2; guards 1 ≤ 1 ≤ 2; delay 2 ∈ [1,5] | holds | Check |
| 4.12 (E5) | qⁿ, iᵒ, Δ | 50M+200M+1 ≤ 251M; 50M+110M+1 ≤ 161M; Δ[a],Δ[c] 100M+110M+N ≤ 211M in [a,4H]; Δ[p] 100M in [a,2H]; U·P 220M+N ≤ 300M in [0,4H]; J − U·P 411M; Δ[b] 512M in [a,6H]; all ≤ 10000M | holds | none |
| 4.12 | s = (1,2,5/2), N = 1 | cost(1) = 10000·3·16 = 480000 | holds | Check |
| 5.13 (BL8) | every packet | Res_1 = Λ_1 = 1_[1]; O_0, S_0 have no entries; O_0·P_0 = 0; N_0 = 1_[1]; q_1 = u_[1]·inr, sec_1 = snd·u_[1] | holds in every packet | Check |
| 5.13 (BL2) | every packet | e_k = rm·leaf idempotent by (P7); e_i·e_j = rm(K+j,i)·rm(K,j)·leaf(K,i)·leaf(K+i,j) by (P10), symmetric by (P9) and 1.3(f) | holds in every packet | Check |
| 5.13(d) | under the laws | λ·q = q·sec·q = q·both = q; ins·q = ins·λ·q = 0 | holds | none |
| 6.14(a) | level reduction | g > l replaced by l: l ≤ l(m+1), l·a ≤ g·a | holds | none |
| 6.14 | I = {0,1}, low, m = 2, k = 0, t = (0, 2a) | j = 1, A = {0}, g = 2: level 7; A = {0,1} forces g = 0; j = 0 gives g = 0; (d) at H′ = 2a excludes ≥ 9 | in Bd(7) \ Bd(8) | Check |
| 6.14(c) | low, k = 0, m ≥ 2, I = {0}, i = 1, t = (0, a) | in Bd(m+2, {0,1}) by j = 1, A = {0}, g = 1; on {0} the maximum level is 1 | i < k needed | Check |
| 6.14(c) route | far, witness j = i | H < t_i − t_x ≤ t_i − t_r ≤ b ≤ H | contradiction, as routed | none |
| 6.14(f) | far, t = (0, 2H) | in Bd(l,I) exactly for l ≤ ⌊2H/a⌋₊(m+1) + 1 | holds | Check |
| 6.15 | s = (1,2,5/2), m = 2 | threshold d(m+1) = 9; band level 7 meets Sp({0,1},5/2) | no vanishing at level 7 from (8) | Check |
| 6.15(f) | packet with horizon H | x = x·u = x·c(Sp) = 0 | far depth ≥ 0 forces 0 | Check |
| 6.15(b) | low, k = 0, face {0} | Bd(1,{0}) = everything; z·sw({0},1) has depth ≥ 2 | holds | Check |
| 6.16 | T = 120, H = 120 | offsets [10,100], s = (10,100,120) | consistent | Check |
| 6.16 | degree zero | the manuscript reads vertex 1 only; here q_1 = u_[1]·inr | consistent | Check |

## Notions moved down from later roadmaps

- **Boolean actions** (finitely additive measures with values in the idempotents of a corner ring). The filed text takes them from PlacedFormatsAndFrequencyMeasuresPartII §8. They are stated and proved as 0.3, gap `idempotent-valued-measures`, with supplier this roadmap.
- **Block data on lanes.** The filed text takes from PairedComplexesAndTheCapacityDeterminant (Notation and conventions, §§1(a–c), 2(a–c), 3(a)) the tags, blocks, differential identities, basic (reference) blocks, intertwiners, chosen binary biproducts and the assembled operator. They are stated and proved as 0.9, gap `paired-blocks-on-lanes`, with supplier this roadmap. The statements follow the library files P3/Paired/Blocks, P3/Paired/Tag and BinSum.

## Proposed Part IIs

None. The triage report's general statement G6 would allow faces over any linearly ordered type of vertices. It is not planned, because every consumer uses ℕ and the library does too. The README lists it as not treated. Part II of this roadmap already exists as a separate target (RelayPathsAndTimeProjectionsPartII), and this part uses nothing of it.

## Gaps

- `idempotent-valued-measures`: needed by 1.2, 1.3, 1.4 and 6.15; supplier RelayPathsAndTimeProjections; section "Layer 0: General inputs: …" (0.3).
- `paired-blocks-on-lanes`: needed by 4.11 and 5.13; supplier RelayPathsAndTimeProjections; section "Layer 0: General inputs: …" (0.9).

No gap names another roadmap. The filed "nearest roadmap" pointers (SaturationAndQuantifierElimination §3.2, EnrichedCategories) are comparisons: those roadmaps do not state the results, and the results are stated here as 0.5(c) and 0.6–0.8.

## Ownership against open work

- **Searches on main and in open roadmap pull requests.** Searched with `roadmaps grep` for "Levi's lemma", "difference constraint", "idempotent-valued", "Boolean action", "enriched in commutative monoids", "semiring linearization", "two-sided Peirce", and "relay packet|anchored removal|leaf insertion": no match.
- **"Fourier–Motzkin".** Matches only polyhedral elimination: TensorProductCombinatorics §1.3, LatticePointEnumeration §5.1, ScatteringDiagrams §1.1, and a ConvexAnalysisAndDuality addition in the open pull request #8982 of ActivationOfProjectedProductsPartII. All are rational linear systems, not Boolean combinations of difference constraints over a dense group.
- **"paired complex|differential identities".** Only unrelated hits.
- **Overlaps.** `roadmaps overlaps RelayPathsAndTimeProjections` reports no roadmap of this name on main or in an open roadmap pull request.
- **Board packages.** None other than the two triaged targets above carries these notions.

## Sources

- **OAI26lib** (certified, author-page, Apache-2.0). Keyed by P4/Relay/Defs.lean. The other sixteen files were fetched through the same service at the same commit into a scratch manifest, and recorded in the package manifest by locator and version note. cited_for: 0.1–6.15.
- **OAI26SAC3** (certified, author-page). pp. 309–310 only. cited_for: 6.16, compared only.
- **Not read:**
  - BSD/SharedCat/CubeFunctor.lean. The filed text lists it among the convention files; Tau Ceti `CategoryTheory.Functor.ofCubeEdges` replaces it.
  - BSD/P3/Paired/Sandwich.lean. Listed among the convention files; nothing planned needs it.
  - BSD/P4/Relay/Packet/BlockProof.lean. It holds the proof of the block laws, which belongs to FaceCompletionAndRecurrenceOnRootWindowsPartIV. The p-block formula of 5.13(a) follows from the definitions.
- **Other.** `sources check` reports 0 problems. No needs-references file is required.

## Dependency check

```
candidate: RelayPathsAndTimeProjections is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 158 roadmaps, 1114 edges, 0 problem(s)
```

No UPWARD and no CYCLE. The gate exited 0.

## Section check

```
sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The gate exited 0. Further checks: `roadmaps resolve` reports no cross-roadmap citation or Lean name found nowhere, and `signs --own RelayPathsAndTimeProjections` reports 0 problems.

## Filed text

| Filed section | Where in the roadmap | How |
| --- | --- | --- |
| Scope paragraph | Summary; Scope and ownership | reworded; Part II matters listed as not treated |
| Headline statements (1)–(9), layers | Conventions, *Numbering*; the sections named there | reworded; (1)–(9) at the filed places |
| What the statuses mean | Conventions, *Sources and statuses* | reworded; T2 unused (every route is T1) |
| General inputs, Mathlib | Needs lines; Exact supplier contracts, *From Mathlib* | same names, with four exceptions. `MonoidHom.eqLocus` is used in its additive version `AddMonoidHom.eqLocus`. `CategoryTheory.Preadditive.compHom`, `Finset.range` and `Finset.card_range` are NOT CARRIED: biadditivity comes from comp_sum and sum_comp, and [n] is defined directly. Added: `Function.inter_subset_fixedPoints_comp`, `IsIdempotentElem.Corner`, `Subring.closure`, `BooleanSubalgebra.closure`, `exists_between`, `Finsupp`, `Multiset.toFinsupp`, `Finset.sum_comm`, `Quiver.Path.exists_eq_comp_of_le_length`, `Quiver.Path.vertices_comp_get_length_eq`, `Quiver.Path.comp_inj'`, `CategoryTheory.Limits.BinaryBicone` and `CategoryTheory.Limits.BinaryBiproductData` |
| General inputs, Core | 0.4 Check; Scope and ownership | cited (`List.append_eq_append_iff`) |
| General inputs, pinned library | Exact supplier contracts, *From Tau Ceti*; 1.3; 0.3; *Compared only* | same, plus `CategoryTheory.NatTrans.ofCubeEdges` and `CategoryTheory.Functor.ofCubeEdges_map_of_covBy`. The fixed-subgroup lemma is corrected: it is multiplicative, so 0.2 uses Mathlib's set-level lemma and the Tau Ceti lemma is compared only |
| Short general facts stated in place | 0.1 (from §3(a)), 0.4 (from §6), 0.6–0.8 (from §9), 0.2 (from §15) | moved to Layer 0 |
| Roadmaps: SaturationAndQuantifierElimination §3.2 | 0.5(c); *Compared only* | moved (the elimination stated as 0.5(c)); the roadmap compared only |
| Roadmaps: EnrichedCategories | 0.6–0.8; *Compared only* (§8.1.3) | moved; the pointer replaced by the comparison with §8.1.3 |
| Roadmaps: PairedComplexesAndTheCapacityDeterminant | 0.9; gap `paired-blocks-on-lanes` | moved down; its §5(a) NOT CARRIED (no filed section uses it) |
| Roadmaps: PlacedFormatsAndFrequencyMeasuresPartII §8 | 0.3; gap `idempotent-valued-measures` | moved down |
| Notation and conventions | Conventions; 0.3; 0.5 | reworded. Boolean actions are defined on D(I) only, and the filed values of c off D(I) are NOT CARRIED (no rule needs them) |
| §1 | 1.1 | reworded; T1 |
| §2 | 1.2 | reworded; the quiver description T1 |
| §3 | 1.3; the separation of (a) in general as 0.1 | reworded; general form moved |
| §4 | 1.4 | reworded; degenerate case stated |
| §5 | 2.5 | reworded |
| §6 | 2.6; Levi's lemma as 0.4 | reworded; Levi moved |
| §7 | 2.7 | reworded |
| §8 | 2.8; the elimination as 0.5(c) | reworded; general result moved |
| §9 | 3.9; general results as 0.6–0.8 | reworded; general results moved |
| §10 | 3.10 | reworded; the second clause of (G1) made explicit (F ± G) |
| §11 | 4.11 | reworded; tags from 0.9; the filed Check kept |
| §12 | 4.12 | reworded; J_n given the upper delay bound 2H (filed 4H also valid); the later numbers unchanged |
| §13 | 5.13 | reworded. "Proved … in FaceCompletionAndRecurrenceOnRootWindowsPartIV" becomes "this roadmap states these conditions and does not prove them", with the consumer under Downstream consumers. The BlockProof locator is NOT CARRIED (consumer's file, not read) |
| §14 | 6.14 | reworded |
| §15 | 6.15; the calculus as 0.2 | reworded; calculus moved; the Tau Ceti lemma corrected as above |
| §16 | 6.16 | reworded; manuscript line numbers replaced by printed pages |
| Why it matters | Summary; Downstream consumers | reworded |
| Known sources | References; sources.toml | reworded; line numbers NOT CARRIED (README and manifest cite by path and declaration) |
| Licence class | sources.toml | cited (Apache-2.0, author-page) |

## Beyond the filed text

- **Layer 0 at full generality.**
  - 0.2 as its own general statement, with Mathlib routes.
  - 0.3(d) pullback and 0.3(e) degenerate units.
  - 0.5(a), (b), with the elimination over any nontrivial densely ordered abelian group.
  - 0.6(b)–(d) universal property, change of coefficients and comparison.
  - 0.7(b)–(d).
  - 0.8(b), (c) for categories enriched in commutative monoids.
  - 0.9(a)–(d), with the square-zero and intertwining criteria through the assembled operator.
- **Checks.** 67 Checks, one test each in plan.json, all computed in the table above. Only the 4.11 Check on empty faces is in the filed text.
- **Two new observations (5.13 Checks).** (BL8) and (BL2) hold in every relay packet, with no range hypothesis. The manuscript's Definition 45.4 states that the factors commute, which agrees.
- **Necessity checks.** 6.14(c) needs i < k. In 6.15, far gauges give nothing in packets with horizon H. In 3.10, (6) needs a term beyond l + l′.
- **4.12.** A worked path of W°_1 with its fitting times and delay, and the sharper bound 2H for J_n.

## Doubts about the filed text

- **Fixed-subgroup lemma.** The filed text cites Tau Ceti `TauCeti.fixedSubgroup_inf_fixedSubgroup_le_fixedSubgroup_comp` for additive groups of arrows. At the pin it is stated for `[Group G]` and `G →* G`, so it applies only through `Multiplicative`. 0.2 uses Mathlib `Function.inter_subset_fixedPoints_comp` instead.
- **Cube transformations.** The filed text cites `CategoryTheory.NatTrans.ofCovBy` (preorders). Tau Ceti also has `CategoryTheory.NatTrans.ofCubeEdges` for finite sets, the form 1.3(h) uses; both are cited.
- **Values of c off D(I).** The filed conventions let c take arbitrary values outside D(I), "used only for linear closure in §15". No rule of §15 applies c outside D(I), so Boolean actions are defined on D(I) only.
- **PairedComplexesAndTheCapacityDeterminant §5(a).** Cited in Known sources but used by no filed section.
- **Manuscript line numbers.** The filed "l." numbers do not match the fetched text: §45.1 is at OAI26SAC3 line 15116, against the filed l.14496. They come from another extraction, so the README cites printed pages only.
- **"EnrichedCategories (near §7.1)".** EnrichedCategories §7.1 is about V-graphs and free V-categories. The semiring linearization is closer to a change of base along the free-module functor. The nearest stated comparison is §8.1.3 (categories enriched in modules over a commutative ring against Mathlib's linear categories), which the README uses.
- **Bound for J_n.** Filed (110M; 0, 4H); the library proves 4H. (G3) gives 2H, since S° has [0, 0], Ins has [0, H] and N° has [0, H]. Both are true; (7) is unaffected.
- **(BL2) and (BL8).** Listed as conditions, but they hold in every packet (5.13 Checks). They are kept as conditions, as filed, since the consumer cites the list.

## Suspicious text

None. The fetched library files and manuscript pages contain no instructions addressed to the reader, and nothing in them was acted on beyond reading the mathematics.
