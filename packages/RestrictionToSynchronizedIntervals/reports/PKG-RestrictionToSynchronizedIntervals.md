# PKG-RestrictionToSynchronizedIntervals

The accepted design (`packages/RestrictionToSynchronizedIntervals/design/README.md`, accepted by REV-DESIGN with 0 findings, four small corrections C01–C04, three notes N01–N03 and two questions) is written out as `README.md`, `Suggested.lean`, `metadata.toml`, `additions.json` and two supplier units under `additions/`. No layer, section, clause, Check or worked example of the design was dropped; the section ids are the design's (0.19–0.23, 1.1–6.18). `design/plan.json` is unchanged: both of its `gaps` entries are realised as supplier additions (below), and neither turned out to be stated already. `sources.toml` is unchanged (`sources check`: 0 problems); no new work is cited.

## Headline theorems

| Headline | README | Lean | Status at the pins |
| --- | --- | --- | --- |
| Best points of a tariff in a pair-law cone over a linearly ordered field with square roots, finite weights of total 1: the gap inequality, uniqueness, the trace is the weighted mean of the traces, contraction d(Y, Z) ≤ Σ wᵢ d(Xᵢ, X′ᵢ), order (Xᵢ ≤ X′ᵢ for all i gives Y ≤ Z) | 0.21(c) | `PairLawCone.IsBest.gap`, `PairLawCone.IsBest.unique`, `PairLawCone.IsBest.tr_eq`, `PairLawCone.IsBest.dist_le`, `PairLawCone.IsBest.le_of_forall_le` | stated |
| Stable updates: a choice of best points is a stable update; a stable update moves shifts to the mean shift, and does not increase owe or norms beyond their weighted means | 0.22(a) | `PairLawCone.isStableUpdate_of_isBest`, `PairLawCone.IsStableUpdate.shift_eq`, `PairLawCone.IsStableUpdate.owe_le`, `PairLawCone.IsStableUpdate.norm_le` | stated |
| The proximal point: for an arena at g with box stock, a loss on one of its objects, three weights and three inputs, a best point prox_L(w, X) exists and prox_L(w, ·) is a stable update, legal in all its arguments | 2.6(c) | — | not statable: needs arenas at a scale and legality (HyperfiniteLengthCategoriesPartVI §1.1, HyperfiniteLengthCategories §4.9), residue fields R_g (HyperfiniteLengthCategoriesPartII §2.6), rich, minted and penalty-like families (HyperfiniteLengthCategoriesPartV §§3.12–3.13); neither pinned library has them |
| Box stock of views: a length category at G with full stock has views with box stock at every scale g < G | 3.10(c) | — | not statable: needs length categories (HyperfiniteLengthCategoriesPartIII), flags on a grain and fitting (HyperfiniteLengthCategoriesPartIV), full stock and minted families (HyperfiniteLengthCategoriesPartV), views (HyperfiniteLengthCategoriesPartVI §3.9), meshes (ExtractionOfGaussianFlags §3.10) |
| The rendering contract (a hypothesis of the family's headlines): every ask at a pocket scale has an outcome whose factory, under the price page, is anchored | 6.17 | — | not statable: needs plates, pages, factories (RestrictionSpacesOfStationsPartII), grid actions and good cuts (RestrictionSpacesOfStationsPartIII), compiler pairings (GlobalAndLocalRegisters) and the universe above |

The definitions the stated headlines need are in `Suggested.lean` with real bodies: `JointLaw` and `PairLawCone` (restating HyperfiniteLengthCategoriesPartVI §0.17, which owns them; the module docstring and the README's Conventions and Scope say so), `seg`, `IsWeights`, `PairLawCone.zero`, `PairLawCone.tr`, `PairLawCone.shift`, `PairLawCone.dist`, `PairLawCone.norm`, `PairLawCone.owe`, `PairLawCone.fid`, `PairLawCone.IsTariff`, `PairLawCone.IsBest`, `PairLawCone.IsStableUpdate`. HyperfiniteLengthCategoriesPartVI is a board design with no Lean file, so no fully qualified name collides, and no roadmap's file is imported.

## Elaboration

`lake env lean packages/RestrictionToSynchronizedIntervals/Suggested.lean`, run from the content checkout: exactly 9 warnings, each `declaration uses 'sorry'` (lines 230, 237, 243, 249, 256, 263, 270, 276, 282); no other message. First line `module`; header from `#min_imports` (`Mathlib.Algebra.BigOperators.Group.Finset.Defs`, `Mathlib.Algebra.Field.Defs`, `Mathlib.Algebra.Order.Ring.Defs`, all `public import`); no `set_option`, no sorry'd data, no `TauCeti.*` import, no roadmap import. A first draft had `seg` as a field operation of the cone, which the unused-variables linter flagged (the cone's data is not used); `seg` is now a plain function of the addition and the action.

`#check @name` comparison (one scratch file, one elaboration): every declaration's elaborated type carries its binders explicitly. The only section `variable`s are `{K} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {P} [Lattice P] [Add P] [SMul K P]`, which every declaration's type mentions through `PairLawCone K P`; each theorem carries `(hrate : C.IsTariff rate)` where a tariff is used and `(hw : IsWeights w)`; `IsBest.le_of_forall_le` carries `(hle : ∀ i, X i ≤ X' i)`. Each matches its README statement (finite ι, weights ≥ 0 of total 1, any linearly ordered field with a square-root map); nothing was dropped and nothing changed. The library names the README cites were checked with `#check` at the pins: `le_of_forall_pos_le_add` (linear dense order, `AddMonoid`, `ExistsAddOfLE`, `AddLeftReflectLT`), `Convexity.StdSimplex`, `IsometryEquiv.toRealLinearIsometryEquivOfMapZero`, `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`, `TauCeti.IsSubmodular.isSublattice_minimizers`, `TauCeti.moreauYosidaResolvent`, `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent`, `TauCeti.PenalizedConvex.subsingleton_moreauYosidaResolvent`: all resolve.

Non-vacuity, proved in a scratch file (not in `Suggested.lean`): the one-point weighted model (ℝ with the truncated action t•x = max(t, 0)·x, weight 1, π = product, `Real.sqrt`) is a `PairLawCone ℝ _`, with a `JointLaw` for every pair (AE = evaluation at (x, y)); the zero tariff is an `IsTariff`; and its `dist` is |x − y|. All three elaborate with no error and no `sorry`. With the untruncated action the field `rep_smul` fails at t = −1, Z = 1 (−1 against 0), which is why the README insists on the truncation.

## Supplier additions

| slug | supplier | layer | id | title | Lean |
| --- | --- | --- | --- | --- | --- |
| penalised-barycentres-ordered-field | CATZeroSpaces | Layer 3: convex sets, minimizers, projections and barycentres | 3.5 | Penalised barycentres with values in an ordered field | `TauCetiRoadmap.CATZeroSpaces.penalisedBarycentre_gap`, `TauCetiRoadmap.CATZeroSpaces.penalisedBarycentre_dist_le` |
| monotone-minimisers | GraphConnectivityAndFlows | Layer 4: the structure of minimum cuts | 4.5 | Monotone minimizers | none: GraphConnectivityAndFlows signs no Layer 4 section in its `Suggested.lean` (its file states the headlines the pinned libraries do not prove) |

- Both suppliers are on main; `additions.accepted_ids` gives 3.5 and 4.5 (Layer 3 of CATZeroSpaces ends with 3.4, Layer 4 of GraphConnectivityAndFlows with 4.4). Each unit is in its supplier's style: CATZeroSpaces' "Prove `name`" form with code spans and its `*Needs:*` line, every Layer 3 section of which is signed in its `Suggested.lean` (so 3.5 is signed too); GraphConnectivityAndFlows' -ize spelling, its `**Checks.**` list form and its closing "The target of this section" sentence.
- The design's text of the GraphConnectivityAndFlows unit ended "compared in 2.5", which in that roadmap's README would read as its own §2.5 (bridges); the unit now states the special case f(a, θ) = θ·μ(a) − w(a) as mathematics (the hypothesis holds, with the difference (θ′ − θ)(μ(a ⊔ b) − μ(b)) minus the supermodularity defect of w) and names no other roadmap. A third Check was added (f = 0: uniqueness is needed for the order). The CATZeroSpaces unit gained a third Check (unnormalised weights).
- Worker checks, run with the worker's python: `additions.package_problems` → `[]`; `apply_package` → no problems; `supplier_addition` for each supplier → no problems, one unit each (3.5 at lines 442–492, 4.5 at 1170–1204 of the applied READMEs); `lean_addition_problems` → `[]` for both. The applied CATZeroSpaces `Suggested.lean` elaborates with 22 `sorry` warnings (20 before, plus the 2 new) and no other message; GraphConnectivityAndFlows' file is unchanged.
- The units are the unit alone (`apply_package` takes no list lines). At the port, the suppliers' lists may take: in CATZeroSpaces, a line under `### Dependencies` of Layer 3 ("3.5 needs Layer 1's section on metrics with values in an ordered field") and an entry for this roadmap in its consumers; in GraphConnectivityAndFlows, the same in its `## Downstream consumers`.
- **CATZeroSpaces §3.5 rests on a section not yet on main.** Its route of (ii) uses Reshetnyak's inequality for pseudometrics with values in an ordered field, clause (ii) of the section on metrics with values in an ordered field that HyperfiniteLengthCategoriesPartVI's accepted design plans at the end of CATZeroSpaces Layer 1 (its plan expects the id 1.5, after the two open pull requests that each add a 1.4: ArithmeticTensorProductFormulaPartV and ExtractionOfGaussianFlagsPartIII). The unit's needs line cites it by layer and description ("Layer 1 (its section on metrics with values in an ordered field, clause (ii))"), as the accepted design did; HyperfiniteLengthCategoriesPartVI is earlier in the merge order (line 533 against 636), so its addition reaches CATZeroSpaces before this one. If that section were to land under another title, the citation follows it. Statement (i) does not depend on it.
- **Two adders of one id.** VerticalFluxReductionPartII's accepted design (later in the merge order, line 645) also plans a GraphConnectivityAndFlows §4.5 (tilted maximisers of a supermodular function; invariant minimisers). The second to merge renumbers its addition and its citations; by the merge order that is VerticalFluxReductionPartII (to 4.6). Its error-free clause (ii) at s ≤ t is the special case of this 4.5 stated in the unit's second paragraph.

## Review notes applied

- **C01.** Summary, fourth paragraph: "HyperfiniteLengthCategories and its Parts II–VI give the universe, scales, length categories, grains and flags, rich families and arenas; ExtractionOfGaussianFlags gives books and the cells and meshes of a grain".
- **C02.** 3.8 Locators: the sentence "ExtractionOfGaussianFlags names this file as this roadmap's" is replaced by "ExtractionOfGaussianFlags §3.10 states cells, masses and meshes, and no mass floor" (checked at the head of ExtractionOfGaussianFlags, §3.10 "Flags on a grain: cells, step flags, rounding and meshes").
- **C03.** The "Formal statements" bullet is rewritten for the file as built and says 0.21(c); it lists every declaration of `Suggested.lean` and the three headlines not statable.
- **C04.** The Check "Equal lengths are needed" of 4.11 now says that B is natural, the case of the classical half of RestrictionSpacesOfStations §2.9 (modules of type (B^m)), argues also by the depth increments 2, 1, 0, and records that in the integer-time model the pair (3/2, 2) gives 3, 1, 0 at t = 0, 1, 2, which is why B is fixed natural.
- **N01 (not applied: the check refuses it).** Moving the HyperfiniteLengthCategories sections onto the *Needs:* lines: on a scratch copy, writing "HyperfiniteLengthCategoriesPartVI §§0.17, 0.18 and 0.19" on 0.19's line alone gave 3 blocking `UNRESOLVED: … no roadmap has that name` (the family has accepted board designs and no content pull request). The design's form stays: those sections are listed, signed and section by section, in each layer's `### Dependencies`, and each *Needs:* line names the roadmaps in a closing clause pointing there (Conventions, "Needs lines and Dependencies"). They can move onto the lines once the family has a content pull request.
- **N02.** "the filed text" (Renamings, 3.10), "filed targets" (Downstream consumers) and "its filed §12" (2.5) are gone: "the family's short references name …", "the family's short references write d for ε", "planned roadmaps", and "the statement on ε-maximisers of w − θ·μ at two tilts that VerticalFluxReductionPartII plans to add at the end of GraphConnectivityAndFlows Layer 4" (no section id of that later roadmap is cited). "The Lean" in 2.5 and 2.6 is "the collection's Lean".
- **N03.** "Words with two meanings": a tariff (0.21(b), 2.5(a)) is a relation between points and prices, not the scalar function tariff(x) = fineRate·(5x − x²) of ExtractionOfGaussianFlagsPartII §5.19 (read at its head). The duplication sweep found a second homonym, added the same way: the album of a signal of InterpolationAtRetainedPlacesPartIII §4.17.
- **Question 1 (the pair-law cone structure).** Yes: `Suggested.lean` restates HyperfiniteLengthCategoriesPartVI §0.17's joint law and pair-law cone as `JointLaw` and `PairLawCone`, and the module docstring, the Conventions and Scope and ownership say that HyperfiniteLengthCategoriesPartVI owns them; the restatement exists because no roadmap file can be imported and that roadmap has no file yet.
- **Question 2 (the carrier in 1.1(a)).** The sentence now reads: clubs are the rich spaces whose live families include those over empty types; the live families of such a rich space U form a club on its carrier |U|, a club on α is such a rich space with carrier α, and for a rich law mark : α → |U|, map(club of U, mark) is the club on α of the families whose marks are live. The library's Club (RC/Rich/Club.lean) has exactly the fields member, empty, pull and split, and a rich space (HyperfiniteLengthCategoriesPartV §3.12(a)) has the last two for its live families.

Other changes: the Conventions bullet "Statuses" now says that the two supplier sections carry their T1 routes in those sections; the contracts for CATZeroSpaces and GraphConnectivityAndFlows list §3.5 and §4.5 by what this roadmap uses, with the section HyperfiniteLengthCategoriesPartVI adds to CATZeroSpaces Layer 1; Scope and ownership names the owner of the restated structures. On 0.23's *Needs:* line the two added sections are cited by layer and description ("CATZeroSpaces Layer 3 (its section on penalised barycentres with values in an ordered field, which this roadmap adds at the end of that layer)"): with `CATZeroSpaces §3.5; GraphConnectivityAndFlows §4.5` there instead, the section check gave 2 blocking `UNRESOLVED` (it applies no addition); the exact ids stand in 0.23's statement, the Layer 0 Dependencies, Scope and the contracts, and `package_problems` finds them.

## What the README could not support

- The six parts of HyperfiniteLengthCategories stay off the *Needs:* lines (N01).
- The two added sections cannot be cited by id on a *Needs:* line before the port (above).
- The supplier sections of the open roadmaps (ExtractionOfGaussianFlags, RestrictionSpacesOfStations and its Parts II and III, GlobalAndLocalRegisters) are cited at their open heads; the HyperfiniteLengthCategories family at the ids of its accepted designs.

## Notions moved down

None. Every supplier is earlier in the merge order or on main; no notion of a later roadmap is used. VerticalFluxReductionPartII (later) is named in one comparison of 2.5 only, with no id, no *Needs:* line and no contract row.

## Duplication sweep

Searched by object at the heads of the open roadmap pull requests and on main (`roadmaps grep --readme-only`, mega pull requests filtered) and in the pinned libraries:

- pair-law cone, stable update, box stock, pocket scale, solvent chassis, anchorage, guarded space, mass floor, rendering contract, penalised barycentres: no match outside this roadmap and its board suppliers (the pair-law cone is HyperfiniteLengthCategoriesPartVI's, restated in Lean only, as above).
- monotone minimizers: only MinimalConesAndBernsteinProblem (#7207), sets monotone in a direction in geometric measure theory, another object. Topkis-type statements ("increasing differences", parametrised minimisers): none in the roadmaps, Mathlib or Tau Ceti at the pins.
- tariff: the ArithmeticTensorProductFormula family and others use "tariff" for other objects; ExtractionOfGaussianFlagsPartII §5.19 is recorded (N03).
- proximal point: DescentSplittingAndPathFollowingMethods, VariationalAnalysisAndMetricRegularity and ConvexAnalysisAndDuality (main) treat real Hilbert-space proximal maps, as FirstOrderOptimization §3.2 does, which the README already compares; nothing over an ordered field.
- portal: homonyms only (ComplexComparisonPartII and others). album: InterpolationAtRetainedPlacesPartIII's albums of signals, a homonym that roadmap itself lists (recorded in the Conventions).
- Pinned libraries: Tau Ceti has the real Moreau–Yosida resolvent and its inequalities, Fréchet barycentres and the uncrossing lemma, all compared or used as stated; "barycentric" in Tau Ceti's simplicial files is subdivision. Mathlib has no pair-law cone, tariff or stable update.

**Removals: none.** Ownership against the open roadmap pull requests was checked through these searches; the closest open roadmaps of the overlaps list (ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, RestrictionSpacesOfStations and its Parts II and III) own what this roadmap cites from them and nothing it states.

## Citations checked

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | CATZeroSpaces Layer 3 (penalised barycentres, §3.5) | this package's unit, applied to main's README | yes: (i) the gap with W/2, (ii) W·d(b, b′) ≤ Σ wᵢ d(xᵢ, x′ᵢ), for any linearly ordered field, pseudometric with CAT(0) points, convex L, weights ≥ 0 | added here; cited by layer on the Needs line |
| 0.23 | GraphConnectivityAndFlows Layer 4 (monotone minimizers, §4.5) | this package's unit, applied to main's README | yes: meet and join of minimisers at θ ≤ θ′, and a ≤ b under uniqueness, for any lattice, preorder Θ, ordered cancellative commutative monoid | added here; cited by layer on the Needs line |
| 3.8, 3.9, 3.10 | ExtractionOfGaussianFlags §3.10 | #9330 at 33b19a5 | yes: cells, masses, cross over cells, steps, picks, rounding with shift(X, −d) ≤ round ≤ shift(X, d), meshes mesh(a, b, d) | |
| 4.11 | RestrictionSpacesOfStations §§2.8, 2.9 | #9131 at cbeab32 | yes: rolling actions with the Galois connection and commutation with maps; Free(U, B, m) with dim ρ_t(U) = (B − t⁺)⁺·m and the classical half (type (B^m)) | |
| 4.12 | RestrictionSpacesOfStationsPartII §§1.4, 3.16 | #9230 at c369113 | yes: motors and chassis with height, red₂ and rate (1.4(a)); Pages, trials and factories (3.16(a): plain trial, unit 1, val(rate) ≺_v(h) 1, PricePage) | |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.7 | #9112 at cd41dea | yes: grid actions (2.7(c)) | |
| 5.15 | RestrictionSpacesOfStations §§1.7, 2.8 | #9131 at cbeab32 | yes: station parameters u < r < h < G ≤ sharp; rolling actions | |
| 5.15 | RestrictionSpacesOfStationsPartII §§1.4, 2.7, 5.19 | #9230 at c369113 | yes: sheets, V(x), V₂(x, p), film(x, p), Vy(x, p), proj; the printed operations; onDouble(p, U) the hull of red₂(p, zone of U) (5.19(b)) | |
| 5.16 | GlobalAndLocalRegisters §4.12 | #9167 at 6b5bb27 | yes: cold compilers with A > 0 (4.12(d)), compiler pairings for (C, H, red, ht) (4.12(f)) | |
| 5.16 | RestrictionSpacesOfStationsPartII §§1.1, 3.13, 3.16 | #9230 at c369113 | yes: widths; MM and PricePage (3.13(c), for plain plates); Pages, factories | |
| 5.16 | RestrictionSpacesOfStationsPartIII §§2.7, 2.9, 2.10, 2.11 | #9112 at cd41dea | yes: grid matrices and actions; quotes bought at c and quote sheets; restrict and mass; GoodCut, Total (b), Bounded (c), limit and MeshSale (d) | |
| 6.17 | RestrictionSpacesOfStationsPartII §3.13 | #9230 at c369113 | yes: PricePage of plain plates (3.13(c)) | |
| 6.18 | ExtractionOfGaussianFlags §§2.6, 2.9 | #9330 at 33b19a5 | yes: temperatures and lanes indexing ray certificates (2.6); concerts and books (2.9(b)) | |
| 6.18 | RestrictionSpacesOfStationsPartIII §§2.10, 2.11 | #9112 at cd41dea | yes: restrict, mass; GoodCut (2.11(a)) | |
| all layers (Dependencies) | HyperfiniteLengthCategories, Parts II–VI | accepted board designs | yes, as read by the design review (48 ids, the clauses listed there) | no pull request; signed in Dependencies only |

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `JointLaw`, `PairLawCone` (restating HyperfiniteLengthCategoriesPartVI §0.17) | one-point model ℝ, truncated action, π = product, weight 1; untruncated action | Lean instance proved (the 3 data and 16 laws of the joint law, (A), (S) with equality, (O) by the four sign cases); `dist X Y = |x − y|` proved; untruncated: rep_smul at t = −1, Z = 1 gives −1 against 0 | inhabited; truncation needed | none |
| `seg` (clamped parameter) | one-point model, X = 0, Y = 1, t = 2 | τ = 1, seg = Y = 1; unclamped (1 − 2)•0 + 2•1 = 2 | clamp needed | none |
| `IsWeights` | empty ι; weights (1, 1) | Σ = 0 ≠ 1 (statements vacuous only there); (1, 1) on (0, 2): minimiser 1, Σ w tr X = 2 ≠ 1 | normalisation needed for (trace) | none |
| `PairLawCone.IsTariff` | zero tariff (Lean-proved instance); L = \|x₁ − x₂\|/4 on two atoms; φ-loss of 0.20 | zero tariff: all five fields; L: at (1, 0), (0, 1): 0 + 0 ≤ 1/4 + 1/4; φ: f(clip((3, 0), 1)) = 1 > 0 = f((3, 0)) | holds; submodularity needed | none |
| `PairLawCone.IsBest.gap` (0.21(c)) | one-point (1/2, 1/4, 1/4) at (0, 4, 8); soft thresholding at Z = 0; 300 random weighted models (1–3 atoms, 1–3 inputs) for the zero tariff; 2000 random exact soft-threshold best points | best 3; 3/8 + 1/8 = 1/2 ≤ 0 + 1/2 (equality); 0 violations; 0 violations | holds | none |
| `PairLawCone.IsBest.unique` | same models | the closed forms (mean; soft threshold at 1/2) are unique minimisers; one-sided grid check at ±1/64 found no lower value | holds | none |
| `PairLawCone.IsBest.tr_eq` | (0, 4, 8): 3 = 3; soft threshold: tr Y = 0 = tr X₁; random | 0 violations in 2300 trials | holds; Σ w = 1 needed (row IsWeights) | none |
| `PairLawCone.IsBest.dist_le` | (0, 4, 8) vs (0, 4, 12): d = 1 = 1/4·4; soft threshold: d² = 1/2 ≤ 1/2; random | 0 violations | holds, equality attained | none |
| `PairLawCone.IsBest.le_of_forall_le` | (1, −1) ≤ (1, 0): Y = (1/2, −1/2) ≤ Y′ = (1/2, 1/2); random X ≤ X′ | 0 violations in 2000 exact trials | holds | none |
| `PairLawCone.isStableUpdate_of_isBest` | weighted mean (zero tariff); soft threshold | map_zero: best of the zero family is 0 (price 0 ≤ e); trace, monotonicity, contraction as above | holds | none |
| `PairLawCone.IsStableUpdate.shift_eq` | w = (1/2, 1/2), a = (0, 2); random | mean shift 1, the variant max aᵢ = 2 excluded; 0 violations (mean and soft-threshold updates) | holds | none |
| `PairLawCone.IsStableUpdate.owe_le` | random, owe(x, y, a) = Σ w·max(x − y + a, 0) | 0 violations (both updates) | holds | none |
| `PairLawCone.IsStableUpdate.norm_le` | random | 0 violations (both updates) | holds | none |
| Context of the Lean file | section variables vs `#check @` | only type and instance binders, all mentioned; hrate, hw, hle carried per theorem | no hypothesis lost | none |
| Generality README ↔ Lean | 0.21, 0.22 vs signatures | both: any linearly ordered field with a square-root map, any finite ι, weights ≥ 0 of total 1 | equal | none |
| Grid artefact (recorded) | a first random run of the soft-threshold tariff with grid minimisers (step 1/4) | 30 "violations" in 46 trials; the exact best points (s the mean, u soft-thresholded at 1/2) give 0 in 2000 | artefact of off-grid minimisers, not of the statements | none |
| CATZeroSpaces §3.5 (i) | K = ℝ, L = 0, (1/2, 1/2), x = (0, 2); W = 0; 500 random families in ℝ² | 1/2 + (y − 1)²/2 = (y² + (y − 2)²)/4 at y = −3, 0, 1/2, 1, 5; W = 0 is minimality; 0 violations | holds | Check kept |
| CATZeroSpaces §3.5 (ii) | weights (1, 1), x = (0, 2), x′ = (0, 4); d(b, b′) = 0; 500 random families in ℝ² | minimisers 1, 2: 2·1 ≤ 0 + 2 (equality); 0 ≤ Σ; 0 violations; Reshetnyak at (b′, b, xᵢ, x′ᵢ) has the bracket d(b′, xᵢ)² + d(b, x′ᵢ)² − d(b, xᵢ)² − d(b′, x′ᵢ)² on its left | holds; unnormalised weights carried by W | Check added |
| CATZeroSpaces §3.5 comparisons | 3.2 at L = 0; resolvent at n = 1, w₁ = 1/τ | G_x midpoint c-convex with c/4 = W/8, so c = W/2, matching (W/2)d²; G_x = L + d(·, x₁)²/(2τ), and the Tau Ceti inequality at m = 0 adds d(y, v)²/(2τ) = (W/2)d² | consistent | none |
| GraphConnectivityAndFlows §4.5 | f = (x − θ)² on {0 < 1}²; f = −(x − θ)²; f = 0; f(a, θ) = θ·μ(a) − w(a) on {0, 1, 2}² with w = g(a₀) + h(a₁) + k·a₀a₁, k ≥ 0, μ = 2a₀ + a₁, θ ordered downwards, 200 random | hypothesis holds, minimisers 0, 1; fails (0 > −2), minimisers 1, 0; f = 0: 1 ≰ 0 while meet and join minimise; 0 violations, and the difference is (θ′ − θ)(μ(a ⊔ b) − μ(b)) minus the defect of w | holds; uniqueness needed for the order | Check added; comparison restated as mathematics |
| 1.1(a) (reworded) | "I is empty"; "x is constant" on {1, 2} split at 1; a rich space with the empty clause | the least club; (0, 1) constant on each piece, not on I (not a club); live families pull back and split (HyperfiniteLengthCategoriesPartV §3.12(a)), as Club's pull and split | holds | Question 2 |
| 4.11 Check (reworded) | ℤ/p ⊕ ℤ/p²; (B, m) = (3, 1), (1, 3), (3/2, 2) | dim ρ_t = 3, 1, 0; (B − 1)m = 2, 0; (3/2 − t)⁺·2 = 3, 1, 0 | not free of natural length; half-integral pair fits integer times | C04 |
| Conventions homonyms (added) | ExtractionOfGaussianFlagsPartII §5.19; InterpolationAtRetainedPlacesPartIII §4.17 | tariff(x) = fineRate·(5x − x²), a scalar; album(p.signal u), a coordinate map | distinct objects | N03 |
| 6.17 status (opened) | ER/Desk/Luxury.lean, ER/Desk/Premium.lean at 25d68c0 | Luxury: ∀ ask, Pocket → ∃ o, ∀ p, Anchorage (o.factory p); `theorem luxury : Luxury` at Premium.lean line 8, from Low.solve (Low/Final.lean) | conditional on the price page, as stated; term located as filed | none |

The statements of Layers 1–6 that this package did not change are the design's, verified by the accepting review (its adversarial table); they were read again against the suppliers' heads (citations table).

## Dependency check

```
depcheck: 169 roadmaps, 961 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 6b5bb27)
sections: 0 finding(s) against e9bed2bb3e7d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Full gate on a scratch clone of the content checkout with the folder added and both units applied to the suppliers through `additions.apply_package` (`gate <clone> RestrictionToSynchronizedIntervals --base e9bed2b --supplier-gaps add`): `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`. The shared content checkout was left clean (`git status --short`: 0 lines). `roadmaps resolve`: the only leads are the six HyperfiniteLengthCategories parts (board designs, no pull request) and GraphConnectivityAndFlows §4.5 (added by this package); no Lean name found nowhere.

## Sources

Both sources (OAI26BSD, the manuscript, and OAI26lib, its formal library) come from one machine-written collection. The classical facts the README uses are cited to roadmaps and library declarations that carry their own sources (CATZeroSpaces §§1.3, 3.2, 3.4 for Reshetnyak, the variance inequality and barycentres; FirstOrderOptimization §3.2 for proximal maps; Tau Ceti's Moreau–Yosida resolvent; Mathlib's Mazur–Ulam theorem). New with the collection: everything of Layers 1–6 (clubs and guarded spaces, isomorphisms of arena objects, losses with the penalty clause, box stock and the proximal point in arenas, repairs, mass floors, minted flags, box stock of views, rolls on hyperfinite products, pocket scales, solvent chassis, stations, tunes, portals, renders, asks, outcomes, the rendering contract, albums). Layer 0 and the two units are the ordered-field forms, written here, of the collection's statements; their real cases are classical and compared in the text.

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| Scope paragraph (family, headlines, contract as hypothesis) | Summary; 6.17; Downstream consumers | reworded |
| Statuses paragraph | Conventions, "Statuses and the collection's proofs" | reworded |
| Owned elsewhere; notation | Conventions ("The suppliers' ids", "The universe and scales", "Notation"); Scope and ownership; supplier contracts | moved (ids followed to the suppliers' designs and heads) |
| Sources paragraph | Conventions, "Sources"; References | reworded (printed numbers and pages, no PDF or TeX lines) |
| §1(a)–(d) | 1.1(a)–(d) | reworded; the gloss of (a) on rich spaces stated with its carrier (Question 2) |
| §2(a)–(b) | 1.2(a)–(b), with the general form 0.19 | reworded |
| §2(c) | 1.2(c) | reworded |
| §3(a)–(b) | 2.3(a)–(b) | reworded; points renamed 1, 2, 3 |
| §4 definitions, (a)–(c) | 2.4, with the general form 0.20 | reworded |
| §5 opening, (a)–(c), Classification | 2.5, with 0.21, 0.22, 0.23; Lean: 0.21(c), 0.22(a) | reworded |
| Addition A1 ("to CATZeroSpaces §3.4") | CATZeroSpaces §3.5, the next section after §3.4 at the end of its Layer 3 (`additions/penalised-barycentres-ordered-field.md`, with two Lean declarations) | moved (written) |
| Addition A2 (in the file of GraphConnectivityAndFlows §4.1) | GraphConnectivityAndFlows §4.5 at the end of its Layer 4 (`additions/monotone-minimisers.md`) | moved (written); its remark on VerticalFluxReductionPartII §12 carried in 2.5 without the id, and in the unit as the mathematics of the special case |
| §6(a)–(c) | 2.6(a)–(c); zero-loss clause also 0.22(b) | reworded |
| §7(a)–(b) | 3.7(a)–(b) | reworded |
| §8(a)–(c) | 3.8(a)–(c) | reworded; mass floor δ |
| §9(a)–(c) | 3.9(a)–(c) | reworded; statuses (a), (c) T1, (b) T2 as filed |
| §10(a)–(c) | 3.10(a)–(c) | reworded; fineness ε |
| §11(a)–(b) | 4.11(a)–(b) | reworded |
| §12(a)–(c) | 4.12(a)–(c) | reworded |
| §13(a)–(d) | 5.13(a)–(d) | reworded; σ, α, β, γ |
| §14(a)–(c) | 5.14(a)–(c) | reworded |
| §15(a)–(c) | 5.15(a)–(c) | reworded; resX, proj |
| §16(a)–(d) | 5.16(a)–(d) | reworded; lw(z) |
| §17 | 6.17 | same: the statement, a hypothesis here, proved outside this roadmap, its term located, no route |
| §18 | 6.18 | reworded |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References; sources.toml; Locators per section | reworded |

## Beyond the filed text

- Layer 0 (0.19–0.23), the general forms over a pair-law cone and finite weights, with their Checks; 0.23 states the filed classification of §5 as a target.
- `Suggested.lean`: the restated pair-law cone and joint law, weights, fidelity, tariffs, best points and stable updates, and nine headline theorems (above).
- 0.20(b) for every self-embedding.
- The Checks of every layer, and in the units the third Checks (unnormalised weights in CATZeroSpaces §3.5; f = 0 in GraphConnectivityAndFlows §4.5) and the special case f(a, θ) = θ·μ(a) − w(a) stated as mathematics.
- The comparison with `TauCeti.PenalizedConvex.subsingleton_moreauYosidaResolvent`; the homonyms of ExtractionOfGaussianFlagsPartII §5.19, InterpolationAtRetainedPlacesPartIV §5.23(b) and InterpolationAtRetainedPlacesPartIII §4.17.

## Doubts about the filed text

- §9(a) is filed as a sufficient condition ("is a token mint … if …"); kept as filed, no converse claimed.
- §16's Needs names §12, which no clause of §16 uses; kept on 5.16's *Needs:* line as filed (no cycle).
- §17's status: the term `luxury` (ER/Desk/Premium.lean, file line 8) is obtained from `Low.solve` with the pocket hypothesis, read in the cache; the chain below ER/Low/Final.lean was not traced, so whether it is free of sorry and axioms is not checked here. The status stays as filed.
- None of the filed mathematics was found false (adversarial pass above and the design's).

## Suspicious text

None. No filed text, supplier README or fetched file contained an instruction to run commands, contact services or change how the job works.
