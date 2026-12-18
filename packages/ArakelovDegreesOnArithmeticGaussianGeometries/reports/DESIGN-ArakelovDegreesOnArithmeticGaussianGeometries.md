# DESIGN-ArakelovDegreesOnArithmeticGaussianGeometries

Design of the roadmap ArakelovDegreesOnArithmeticGaussianGeometries, a new roadmap with no base. Deliverables:

- `packages/ArakelovDegreesOnArithmeticGaussianGeometries/design/README.md`;
- `packages/ArakelovDegreesOnArithmeticGaussianGeometries/design/plan.json`;
- `packages/ArakelovDegreesOnArithmeticGaussianGeometries/sources.toml`;
- this report.

## What the design covers

Seven layers, 24 targets and 61 tests (Checks). There are 3 gaps, all planned in this roadmap in sections of their own. Every target of the brief (T1–T7) is planned, and no target was merged into this one.

| Layer | Sections | Content |
| --- | --- | --- |
| 1 Image and join defects | 1.1–1.4 | restriction and the cocycle identity; matrices with left inverses over A (bijections of coordinates the main case) and join defects; transport identities of elimination maps; global forms on an arithmetic Gaussian geometry |
| 2 Arakelov degrees | 2.1–2.3 | definition (D1)–(D8); vanishing on Sub(∅), 0 and W^ι, additivity on products, bounds on step subspaces; two-sided estimate on every integer line |
| 3 Elimination chains | 3.1–3.5 | the relation with relabelling, shift, counters and constant-weight chains; unfolding into a flag; an entropy estimate for row allocations of [1 / v]; the chain bound; joining chains along a cut and through an injective image |
| 4 Domination | 4.1–4.3 | induction principle for generated families over ℚ; transports and domination with explicit constants; the domination bound and finiteness of gdef, i.e. (D1) in every geometry |
| 5 Separation over the integers | 5.1, 5.2 | additive function above a submonoid of V × ℝ; invariant form for locally finite groups |
| 6 Consistency | 6.1–6.4 | classes and the degree inequalities with a dictionary to (D2)–(D8); composites; certificates and the amplification lemma; consistency through the Grothendieck group |
| 7 Existence and convexity | 7.1–7.3 | existence on every geometry; one geometry with a degree, unconditionally; convexity and closedness |

(In the table, [1 / v] stands for the matrix [1 | v], written without a pipe so that the row keeps its columns.)

### Generality decisions G1–G7 of the brief, as designed

- **G1.**
  - T1(a)–(d) hold for every saturated realisation over a commutative ring (1.1, 1.2); only 1.4 needs 𝔄.
  - T1(c) is widened from bijections of coordinates to any F with a left inverse over A and any E with E′E = 1 (1.2(a)). The route is the cocycle identity twice, as the brief outlines.
  - **Change from the brief: T1(o), the kernel splitting, is not restated.** It is LatticeSystemsWithRealScalingAndPlaces §3.3(a) (rank–nullity for nested subspaces), stated in lattice systems; its route uses only axioms (ii)–(iv). Every use here is in a closed system, which is a lattice system (LatticeSystemsWithRealScalingAndPlaces §3.1). So the design cites it, under the build-on rule.
  - The measured-system form, which the brief places with ContinuousRankLatticesAndFiltrations §10.1, is needed by no target here. It is not planned; see "Proposed Part IIs".
- **G2.** 2.3 bounds deg(v·W) for every nonzero v ∈ ℤ^n, with the gcd. The filed cases (q, 1) and coprime pairs are Checks, as are unit vectors, rescaling and the width (n + z)·log 2.
- **G3.** Layer 5 imports nothing from the rest of the roadmap. Scope records the boundaries with GaussianModelsFromPlanarPricesPartII §3.2 and with Mathlib `riesz_extension` / `exists_extension_of_le_sublinear`. The direct maximal-submonoid route is kept.
- **G4.**
  - The induction principle is 4.1, stated for every generated family over ℚ whose generators contain W; the step family is the instance.
  - The relative-size bound for matrices with left inverses is not needed as a separate statement. In the routes it is absorbed by 1.2(a) and the elimination-map identities of 1.3.
  - **The remaining T2 parts are outlined to completion.**
    - Chain transport through bijections is 3.1(a): induction plus 1.4(a).
    - The joining lemmas are 3.5(a), (b), with complete routes through the cocycle identity, relabelling and counters.
    - The formula for X in terms of the flag (T3's T2 part) is 3.2, with both transport identities derived in 1.3 from LatticeSystemsWithRealScalingAndPlaces §3.3(a) and ArithmeticGaussianGeometries §2.1(d).
    - The amplification lemma (T6's T2 part) is 6.3. Its steps A1–A3, B and C are written out, with the certificate laws (i)–(vi).
- **G5.** 2.1 and 7.1 hold on every coordinate alphabet. 7.1 uses only the local finiteness of 𝒢 (EntropyProfilesAndGaussianModels §2.2(c)), and the arithmetic Gaussian geometries of ArithmeticGaussianGeometriesPartII §5.1 are alphabet-general. 7.2 is on the mixed alphabet.
- **G6.**
  - 7.2 is unconditional: GaussianModelsFromPlanarPricesPartII §11.3 (merge order 503) gives a binary model.
  - The identification with a binary seed model of EntropyProfilesAndGaussianModelsPartII §3.1 is stated in 7.2 as an explicit step, clause by clause.
  - The Lean carriers differ only in packaging. GaussianModelsFromPlanarPricesPartII's `IsBinaryModel` extends its `SatisfiesModelClauses`; EntropyProfilesAndGaussianModelsPartII's `Alphabet.IsSeedModel` has the same fields on the binary alphabet. In both, (prod) is the independence of the generated step families (ContinuousRankLatticesAndFiltrations §13.3).
  - ArithmeticGaussianGeometriesPartII §6.2(c) then gives the geometry. The fallback (the conditional form) is not needed.
- **G7.** (D1) stays a clause of 2.1, which says why. 7.3 adds convexity and closedness in the product topology.

## Numbering used by the consumers

The consumers cite the filed numbers §§1–7, whose correspondence with the brief is T1–T7. Filed → design:

| Filed | Design |
| --- | --- |
| §1 (o) kernel splitting | LatticeSystemsWithRealScalingAndPlaces §3.3(a), cited |
| §1 (a) restriction, (b) cocycle identity | 1.1(a), 1.1(b) |
| §1 (c) coordinates, (d) joins | 1.2(a), 1.2(b) |
| §1 (e) global forms | 1.4 (product formula: ArithmeticGaussianGeometriesPartII §5.3(a)) |
| (route of §3, new) elimination maps | 1.3 |
| §2 definition (D1)–(D8) | 2.1 |
| §2(a) | 2.2(a), (b) |
| §2(b) lines | 2.3 |
| §3 elimination chains, theorem | 3.1 (relation), 3.4 (theorem); route 3.2, 3.3 |
| (route of §4, new) joining chains | 3.5 |
| §4(a) domination | 4.2 |
| §4(b) consequences, (D1) | 4.3 |
| §4(c) induction principle | 4.1 |
| §5(a), §5(b) | 5.1, 5.2 |
| §6 data and theorem | 6.1 (classes, inequalities), 6.4 (theorem) |
| §6 amplification lemma | 6.3 (with composites 6.2) |
| §7(a), (b), (c) | 7.1, 7.2, 7.3 |

The table is in this report only, as in the family's earlier designs.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: e·S = P_e S | ι = κ = {1, 2}, e the transposition, S = W ⊕ 0 | P_e has entry 1 at (e(i), i); e·S = 0 ⊕ W; x ∈ S iff x ∘ e⁻¹ ∈ e·S | consistent | witness added |
| Conventions: flat, pr | (q, 1)·W and (0, 1)·W in Sub({1} ⊔ {2}) | flat 0, pr W; pr 0, flat W | consistent | witness added |
| Conventions: cost, max | [[2, 0], [1, −3]]; 1_ι; ι empty | cost log 6, max 3; cost card ι·log 2, max 1; rank S = 0 makes rank S·log max(g) vanish | the empty case needs a reading | sentence on the term rank(S)·log max(g) added |
| 1.1(a) restriction | t = t′; S = 0; t − t′ with entries in ker(A → K) | trivial; both 0; (R3) still gives r(S) ⊆ ker(t − t′) in T | holds | none |
| 1.1(b) cocycle | s = 0; t = 1; diag(1, ℓ), (1 0), W²; s = (q), t = (q′) | ldef(t, S) both sides; ldef(s, S) both sides; 0 + 1 = 0 + 1 with subadditivity strict 0 < 1; (v(q) + v(q′))·rank S both sides | holds | three Checks |
| 1.2(a) split maps | F = (ℓ), left inverse only over ℚ; transposition on diag(1, ℓ); E′ without own left inverse | ldef(ℓ, S) = rank S vs ldef(1, S) = 0; 1 = 1; route uses only E′E = 1 | hypothesis "over A" needed | widened from permutations; non-example Check |
| 1.2(b) joins | S ⊆ S′; W ⊕ 0 and (1, ℓ)·W at ℓ | 0; jdef = rel(o², o ⊕ ℓ·o) = 1 with S ∩ S′ = 0 | holds | Check |
| 1.3 elimination maps | κ empty; u = (q), S = W ⊕ 0; rank of M_u⁻¹(0) | 0 = 0; v(q) = v(q); rank(e(u)·W) = 1 | holds | Checks |
| 1.4 global forms | jdef(W ⊕ 0, (1, ℓ)·W); gdef((q, 1)ᵀ, W); gdef((q), W); gdef(pr, L_q) | log ℓ; 0; log abs(q); log abs(q) − 0 = log abs(q) | holds | Checks |
| 2.1 definition | zero family; c·rank; (D7) at g = (q), S = W; (D8) at W ⊕ W | zero fails (D8) at (5, 1)·W: 0 ≥ log(5/4) false; c = 0 forced by (D2), (D6) at W; slack log 2; slack 2·log 2 | definition excludes the trivial models | Checks |
| 2.2 first consequences | ι empty; W and 0; J empty | 2·deg S = deg S gives 0; h(1) = h(0) = 0 with (D2), (D6) give 0; empty product in Sub(∅) has degree 0 | holds | none |
| 2.3 lines | (q, 1); (0, 1); e_1 ∈ ℤ^n; n = 1, v = (q); v and 2v; abs(q) ≥ 5 | [−log abs q − 2 log 2, −log abs q + 2 log 2]; deg 0 ∈ [−log 2, 2 log 2]; 0 ∈ [−log 2, n log 2]; d = m = abs q, 0 ∈ [−log 2, log 2]; m/d and z unchanged; upper bound log(4/abs q) < 0 | holds | generalised; Checks |
| 2.3 route: gdef(pr, u·W) | u = (q, 1) | cocycle: log abs q + 0 = gdef(pr, u·W) + 0 | log m − log d | none |
| 3.1 chains | one coordinate; W ⊕ U eliminating 1 with (q); constant weights | X = 0, y = a_k·u − log(1 + c_k); X = (1 − u)·log abs q, y = a₁u + a₂ − log 2; rank drops add to rank S | holds | Checks |
| 3.2 unfolding | one coordinate; the two-coordinate chain | v = (1), T_1 = W reproduce 3.1; v = [[1, 0], [q, 1]] reproduces X and y | holds; n_j(v) ≥ 1 so no log 0 | Checks |
| 3.3 entropy estimate | v = (q), c = 0, λ − a = log abs q; v = (1 1), u = 0; a row with n_j = 0 | equality h(u) + (1 − u)·log abs q; E = log 2 = bound; u_j = 1 and the row contributes 0, needs c_j ≥ 1 | holds | hypothesis c_j + n_j(v) ≥ 1 added |
| 3.4 chain bound | one coordinate; W ⊕ U with (q) | a·u − log(1 + c) ≤ a·u + h(u); slack log 2 + h(u) at log abs q = a₁ − a₂ | holds | Checks |
| 3.5 joining | S₁ ⊕ S₂; g = (q) on W | gdef(pr) = 0, concatenation; direct construction X′ = log abs q, y′ = −log 2 | holds | Checks |
| 4.1 induction principle | P = "relabelled product of generators" | passes (i)–(iii), (v); fails at (1, 1)·W, since a product containing the diagonal is W² | (iv) is a real hypothesis | widened to generated families over ℚ; non-example Check |
| 4.2 domination | U by itself with weight 0; qW = W by (d) | identity transport forces B ≥ h(rank U), 0 for W; constant log abs q + log 2 > 0 | holds; (d) not sharp | explicit constant in (d); Checks |
| 4.3 finiteness | gdef(v, W); S = U | log gcd(v) < ∞; the bound is 3.4 with weights (0, b) | holds | Checks |
| 5.1 separation | ℤ, ℕ(1, 0) + ℕ(−1, −1); ℤ/2; ℕ(0, 1) on V = 0; (H2) fails on ℤ | f = c·n with c ∈ [0, 1], none largest; f = 0 works since 2(v, t) = (0, 2t); no f; no f | holds; both hypotheses needed | Checks |
| 5.2 invariant separation | trivial G; one basis element; ℤ/2 swap with 0 ≤ f_i ≤ 1 | 5.1 on the image monoid; solutions [x, −y], nonempty iff x + y ≤ 0; (0, 1) not invariant, (1/2, 1/2) invariant | holds | Checks |
| 6.1 classes, inequalities | [W ⊕ 0] vs [(1, 1)·W]; [S] + [W^∅]; (step) + (neg) of W | distinct classes of equal rank; [S]; (0, 0) | holds | Checks |
| 6.2 composites | (q, 1)ᵀ on W; (S, 2g, 2R) | value −log abs q − 2 log 2 = the (image) γ; gdef(2g, S) = gdef(g, S) + rank S·log 2 and log 2R = log 2 + log R | holds | Checks |
| 6.3 amplification | U with (q), κ₂ = ∅; W with (q, 1)ᵀ cut after row 1, T = 0; Cert(W^N, 0, s) | −log 2; −2·log 2, the log abs q cancelling; s ≤ 0 | holds; Step B excess L^k·H ≥ 0 recomputed | Checks |
| 6.4 consistency | (step) + (neg) of U; (cut) of W ⊕ W + (add); (image), (cut), (neg) along L_q | −h(u); −2·log 2; −4·log 2 | (K) holds on these | Checks |
| 7.1 existence | lines; values off the step family | inside the interval of 2.3; free | holds | Checks |
| 7.2 unconditional | binary model to seed model | same data and clauses at both heads, (prod) the same independence | identification stated | explicit step |
| 7.3 convexity | midpoint; zero; λ·deg for small λ | (D1)–(D8) linear; 0 fails (D8); λ·deg fails (D8) at L_5 once λ·deg(L_5) > −log(5/4) | convex, closed, not a cone | Checks |

The headline statements of the overview are those of 1.1(b), 2.3, 5.1 and 5.2, and 7.1–7.3, with the same hypotheses.

## Notions moved down

None. Every supplier is earlier in the merge order. Nothing was moved down from a later roadmap.

## Proposed Part IIs

- ArakelovDegreesOnArithmeticGaussianGeometriesPartII (board target #37111, filed §§8–14) is the planned continuation. Scope lists its subjects as outside this roadmap.
- A measured-system form of the kernel splitting belongs as a remark or addition to ContinuousRankLatticesAndFiltrations Layer 10. LatticeSystemsWithRealScalingAndPlaces §3.3(a) already states it for lattice systems with a route that works in every measured system. No target here needs it, so it is not planned.
- No other Part II is proposed.

## Gaps

All three are planned in this roadmap, in sections of their own, because each natural owner is still in a pull request (`supplier` = this roadmap in plan.json):

- `defect-calculus-of-saturated-realisations`, 1.1–1.3. They belong with ArithmeticGaussianGeometriesPartII Layer 3.
- `entropy-estimate-for-row-allocations`, 3.3. It belongs with EntropyProfilesAndGaussianModels Layer 8.
- `induction-principle-for-generated-families`, 4.1. It belongs with ContinuousRankLatticesAndFiltrations Layer 9.

Layer 5 has no other natural owner among the roadmaps: it is ordered abelian groups. It is this roadmap's own and needs no gap entry. The README lists the three sections under their suppliers in "Exact supplier contracts".

## Ownership against open work

- **Searches by object.** `roadmaps grep` on main and the 414 open heads found the following:
  - "Arakelov degree" occurs only in ArakelovGeometryAndAbelianHeights and its consumers (the classical degree, cited as a different object), plus mentions in the family's own scope lines;
  - "image defect" occurs only in ArithmeticGaussianGeometriesPartII;
  - "elimination chain", "join defect", "maximal submonoid" and additive bounds above submonoids occur nowhere.
  - `riesz_extension` / `exists_extension_of_le_sublinear` appear in MultivariateMomentProblemsAndPositivstellensatze, ArithmeticTensorPricesPartII (a means lemma, different), GaussianModelsFromPlanarPricesPartII (sandwich theorem, different) and VariationalAnalysisAndMetricRegularity. None states 5.1 or 5.2.
- **Board packages.** The board package index lists no package under review. The family packages on the board were read where cited: ArithmeticGaussianGeometries' design, and its package README from branch chris-x24/FIX-PKG-ArithmeticGaussianGeometries_r2, whose headings equal the design's.
- **Supplier heads.** The heads read were those of the open roadmap pull requests:
  - ArithmeticGaussianGeometriesPartII #7255 at ebe5873;
  - EntropyProfilesAndGaussianModels #7099 at e54258b;
  - EntropyProfilesAndGaussianModelsPartII #7129 at 7cc4237;
  - GaussianModelsFromPlanarPricesPartII #7258 at 7e633d1, a draft;
  - LatticeSystemsWithRealScalingAndPlaces #7030 at 48696c9;
  - ContinuousRankLatticesAndFiltrations #6941 at 6bd1b31.
- **Overlaps.** `roadmaps overlaps` on each of these six reports no other open pull request changing them, no id that an open pull request drops, and no id defined only by an open revision.
- **Names in Suggested.lean.** No declaration name is fixed yet. The proposed names in plan.json are in the namespace of arithmetic Gaussian geometries and avoid every AAC26 identifier, among them `ArakelovDegree`, `localImageDefectENNReal`, `globalImageDefect`, `projLeftMatrix`, `flat`, `rationalImage` and `closedSub`.

## Merge order and suppliers

The gate places this roadmap right after ArithmeticGaussianGeometriesPartII (507), its last supplier. Every supplier is earlier in the merge order, and none is on main.

| Supplier | Status |
| --- | --- |
| ArithmeticGaussianGeometriesPartII | order 507, open PR #7255 |
| ArithmeticGaussianGeometries | order 506, accepted board design, package on a board branch, no PR |
| EntropyProfilesAndGaussianModelsPartII | order 504, #7129 |
| GaussianModelsFromPlanarPricesPartII | order 503, draft #7258 |
| EntropyProfilesAndGaussianModels | order 501, #7099 |
| LatticeSystemsWithRealScalingAndPlaces | order 7, #7030 |
| ContinuousRankLatticesAndFiltrations | order 6, #6941 |

All must merge before this roadmap. `roadmaps resolve` lists "ArithmeticGaussianGeometries §2.1: no roadmap on main or in an open pull request" for this reason. The section exists in the board design and package with that number, and the citation is valid. ArakelovGeometryAndAbelianHeights (on main) is named only in Conventions and Scope, as a different object.

## Sources

- AAC26 only. It is the same key and work as the triage and the family. The 31 files named at the sections were read in the worker's sources cache at commit 91ea0fd, and none contains `sorry`. The extraction line equals the file line + 4.
- Locators in the README are file names, not lines. The manifest gives a folder-level locator. Its `cited_for` lists all 24 sections, and its version note records the roadmap's own generalisations.
- No text was unreadable, and no `needs-references.toml` was written.
- Classical facts are cited from Mathlib only: Bézout for finite families, Jensen for η, Bernoulli's inequality, Zorn's lemma, and Grothendieck groups.

## Checks run

- `design.validate_plan`: `[]`. `design_summary`: "7 layers, 24 targets, 61 tests, 3 gaps (3 for suppliers)".
- Full gate on a scratch copy, with a placeholder Suggested.lean and metadata: every check is 0 except `depcheck: NOT IN ORDER` (a design-stage roadmap) and `git=1` (the scratch copy is not a repository). This includes latex, tex, residue, round-labels, readme-ids-missing, statement-hygiene and private-paths.
- Citation reading with the content repository's `gen_umbrella.Tree.refs` on a scratch tree of this README and the supplier READMEs at the heads: 247 references, 0 unresolved. Every *Needs:* line reads exactly the own ids written before its first semicolon. A Check-only dependency is written "in a Check".
- `roadmaps resolve`: one lead, ArithmeticGaussianGeometries §2.1, explained above. No own Lean names are backticked in the README.
- `gates.manifest_text_problems` on sources.toml: `[]`.
- Mathlib names checked at the pin 9a422c5b in the source tree:
  - `Real.binEntropy`, `Real.binEntropy_nonneg`, `Real.binEntropy_le_log_two`;
  - `Real.negMulLog`, `Real.concaveOn_negMulLog`, `ConcaveOn.le_map_sum`;
  - `zorn_le_nonempty₀`;
  - `Algebra.GrothendieckAddGroup` (to_additive of `Algebra.GrothendieckGroup`) and `AddSubmonoid.LocalizationMap.eq_iff_exists` (to_additive of the `Submonoid` form);
  - `Finset.gcd`, `Finset.gcd_eq_sum_mul`, `one_add_mul_le_pow`;
  - `ENNReal.tsum_add`, `ENNReal.tsum_eq_iSup_sum`;
  - `Finsupp.mapDomain`, `Finsupp.linearCombination`;
  - `Matrix.fromRows`, `Matrix.fromCols`, `Fintype.induction_empty_option`;
  - `riesz_extension`, `exists_extension_of_le_sublinear`.

  The Tau Ceti pin is f98bd9c3; no Tau Ceti declaration is cited.

### Dependency check

    candidate: ArakelovDegreesOnArithmeticGaussianGeometries is not in the merge order yet; checked as if placed after ArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)
    depcheck: 44 roadmaps, 157 edges, 0 problem(s)

No UPWARD and no CYCLE line.

## Untrusted text

Nothing in the supplier READMEs, Lean files or source extractions read for this design contained instructions. Nothing was quoted as suspicious.
