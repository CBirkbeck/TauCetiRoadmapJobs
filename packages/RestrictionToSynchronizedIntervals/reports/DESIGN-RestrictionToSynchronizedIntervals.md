# Design report: DESIGN-RestrictionToSynchronizedIntervals

## What the design covers

The design is `packages/RestrictionToSynchronizedIntervals/design/README.md` (748 lines) with `design/plan.json` (7 layers, 23 targets, 38 tests, 2 gaps for suppliers; `validate_plan` returns `[]`). It is Part I of the eight-part family filed as board issues #42327–#42334, and it carries every filed section §1–§18 at the id k.N (k its layer, N the filed number), as triage C1 recommends:

| Layer | Sections | Subject |
| --- | --- | --- |
| 0 | 0.19–0.23 | best points in pair-law cones over an ordered field (triage G1): segments, Pythagoras, embeddings; cone losses; fidelity, tariffs, best points; stable updates and the two-point barycentre; best points of a cone loss as penalised barycentres and monotone minimisers |
| 1 | 1.1–1.2 | clubs, guards, guarded spaces (filed §1); embeddings and isomorphisms of arena objects (§2) |
| 2 | 2.3–2.6 | three-point weights (§3); losses (§4); tariffs, best points, stable updates (§5); box stock and the proximal point (§6) |
| 3 | 3.7–3.10 | full stock and repairs (§7); cut bounds from a mass floor (§8); minted tuples and flags (§9); box stock of views (§10) |
| 4 | 4.11–4.12 | rolls and free bars on products (§11); pocket scales, solvent chassis, anchorages, stations (§12) |
| 5 | 5.13–5.16 | tunes and portals (§13); product, sub- and quotient portals (§14); scopes, kit parts, renders (§15); asks and outcomes (§16) |
| 6 | 6.17–6.18 | the rendering contract (§17); albums (§18) |

Layer 0 exists because HyperfiniteLengthCategoriesPartVI's accepted design adopted pair-law cones over an ordered field (its Layer 0, §§0.17–0.20), which triage G1 made the condition for stating the non-legal clauses of filed §§2(a)–(b), 4(b)–(c), 5 and the two-point clause of §6(c) for every pair-law cone and every finite family of weights. The arena sections 1.2(a)–(b), 2.4(b)–(c), 2.5 and the zero-loss clause of 2.6(c) are stated as filed and said to follow from Layer 0 with K = R_g, ι = Pin and the weights res(w.p) (2.3(a)).

The layers keep the filed order, which the dependencies force: 4.12(c) needs 2.6(a), 3.7(a) and 3.10(c); 3.10(c) needs 2.6 and 3.9; 2.6 needs 2.3–2.5 and 1.1–1.2; 5.15–5.16 need 5.13–5.14 and 4.12; 6.17 needs 4.12 and 5.16. Layer names are the mathematics of their sections.

## Suppliers and citation forms

- **HyperfiniteLengthCategories and Parts II–VI**: accepted board designs (`packages/HyperfiniteLengthCategories*/design/README.md`), in ORDER.txt, no content pull request. Cited at the ids of their layers (the family's §N = section k.N there, per HyperfiniteLengthCategoriesPartVI's Conventions), signed per section in each layer's `### Dependencies`, and named on the *Needs:* lines by the pointer clause "the sections of … that the Dependencies of this layer list for this section" (the form of ExtractionOfGaussianFlags and GlobalAndLocalRegistersPartV, which passes the section gate). The mapping of every filed HLC reference was checked against the designs: e.g. HLC-I §13(b) → HyperfiniteLengthCategories §4.13(b); HLC-II §§1, 2, 6, 14(d) → §§1.1, 1.2, 2.6, 5.14(d); HLC-III §§1, 4, 8–17 → §§1.1, 2.4, 2.8, 3.9–3.14, 4.15–4.17; HLC-IV §§1–2, 4(a), 5(c),(e), 6(a), 7, 12 → §§1.1, 1.2, 1.4(a), 2.5(c),(e), 2.6(a), 2.7, 4.12; HLC-V §§1(c), 5, 7(a), 8(b), 11–14, 16 → §§1.1(c), 2.5, 2.7(a), 2.8(b), 3.11–3.14, 4.16; HLC-VI §§1–3, 5–7, 9 → §§1.1–1.3, 2.5–2.7, 3.9.
- **ExtractionOfGaussianFlags** (content PR #9330), **RestrictionSpacesOfStations** (#9131), **RestrictionSpacesOfStationsPartII** (#9230), **RestrictionSpacesOfStationsPartIII** (#9112), **GlobalAndLocalRegisters** (#9167): signed on the *Needs:* lines at their own ids, read at those heads: RSS-I §§7, 8, 9 → 1.7, 2.8, 2.9; RSS-II §§1, 4, 7, 13, 16, 19(b) → 1.1, 1.4, 2.7, 3.13, 3.16, 5.19(b); RSS-III §§7, 9, 10, 11 → 2.7, 2.9, 2.10, 2.11; EGF §§6, 9(b), 10 → 2.6, 2.9(b), 3.10; GLR-I §12(d), (f) → 4.12(d), (f). Clause letters were read at the heads (e.g. RSS-II §5.19(b) is onDouble; RSS-III §2.11(a)–(d) are GoodCut, Total, Bounded, MeshSale; GLR §4.12(f) is the compiler pairing).
- **CATZeroSpaces**, **GraphConnectivityAndFlows**, **FirstOrderOptimization**: on main (content 30486de). The two planned additions are cited on *Needs:* lines and in Dependencies in the layer form "CATZeroSpaces Layer 3 (its section on …)", "GraphConnectivityAndFlows Layer 4 (its section on …)"; the exact ids §3.5 and §4.5 are used in statements, comparisons, Scope and the contracts.
- **Libraries** at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c), each read in its file: `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean:56), `TauCeti.IsSubmodular.isMinOn_sup_inf` (:117, needs `[AddLeftReflectLE K] [AddRightReflectLE K]`, which an ordered cancellative commutative monoid has), `TauCeti.IsSubmodular.isSublattice_minimizers` (:133), `TauCeti.moreauYosidaResolvent` (MoreauYosida/Basic.lean:133, values in `EReal`, step `ℝ≥0`), `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` (MoreauYosida/Convex.lean:187), `TauCeti.PenalizedConvex.subsingleton_moreauYosidaResolvent` (:242); Mathlib `Convexity.StdSimplex` (Geometry/Convex/ConvexSpace/Defs.lean:60, finitely supported weights ≥ 0 of total 1; the older `stdSimplex` is deprecated since 2026-08-29), `le_of_forall_pos_le_add` (the `to_additive` form of `le_of_forall_one_lt_le_mul`, Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean:77), `IsometryEquiv.toRealLinearIsometryEquivOfMapZero` (Analysis/Normed/Affine/MazurUlam.lean:107).

## Planned additions (gaps)

Both are the filer's additions (A1, A2), carried as filed, planned as sections the package adds to roadmaps on main, and needed by 0.23:

1. **`penalised-barycentres-ordered-field`** → CATZeroSpaces, "Layer 3: convex sets, minimizers, projections and barycentres", as §3.5 (Layer 3 ends at §3.4 on main; no board package plans another section there: the planned CATZeroSpaces additions are in Layers 1, 5 and 6). Its route uses clause (ii) of CATZeroSpaces Layer 1's section on metrics with values in an ordered field, which HyperfiniteLengthCategoriesPartVI's plan adds (gap `ordered-field-reshetnyak-quadrilateral`), earlier in the same roadmap, so no cycle.
2. **`monotone-minimisers`** → GraphConnectivityAndFlows, "Layer 4: the structure of minimum cuts", as §4.5 (Layer 4 ends at §4.4). Its route is `TauCeti.IsSubmodular.isMinOn_sup_inf` on L × {0 < 1}. VerticalFluxReductionPartII's triage (C11, board `packages/VerticalFluxReductionPartII/target.md`) plans an addition on ε-maximisers of w − θ·μ at the same section and says that the design delivering first writes the shared clauses; VerticalFluxReductionPartII has no design yet, so this design writes the exact, parametrised statement, and its comparison (filed) is kept in the Comparison of 2.5 and, without the roadmap's name, in the contract text.

Both entries are general (every ordered field, pseudometric with CAT(0) points and convex penalty; every lattice, preordered parameter set and ordered cancellative commutative monoid) and belong to their suppliers' subjects (CATZeroSpaces Layer 3 is minimizers and barycentres; GraphConnectivityAndFlows §4.1 owns submodularity on lattices, as MatroidOptimization's Scope records).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.19(a) segment characterisation | one-point model, X = 0, Y = 2, t = 1/2; t = 0; D = 0 | CAT(0) bound (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = t(1 − t)D²·0 = 0; Z = −1 has d(X, Z) = 1 ≤ 1, d(Y, Z) = 3 > 1 | true; both bounds needed | Check added |
| 0.19(a) Pythagoras, chain | weights (1, 2), X = (1, 0), Y = (0, 3); chain 0 ≤ 1 ≤ 2 and unordered (0, 2, 1) | 18 + 1 = 19 = 1 + 18; 1 + 1 ≤ 4; 4 + 1 = 5 > 1 | true; order needed for the chain | Checks added |
| 0.19(b) embeddings | reflection along n = (1, 1, −2) on three atoms, weights 1; shift(·, 1); x ↦ (x, x) into weights (1/2, 1/2); right inverse | R(0, 0, 1) = (2/3, 2/3, −1/3), R(e₃ ⊔ 0) ≠ R e₃ ⊔ R 0; norm(f 0)² = m; m = 1 both sides; r c(a) = c(a) by injectivity | true; monotone and constants needed; not onto allowed | Checks added; generality: any two pair-law cones over the same K |
| 0.20 cone losses (a) | |x₁ − x₂| on two atoms; φ(x₁ − x₂) with φ = 1 on 0 < |u| ≤ 1; a < 0 in clip | submodular at (1, 0), (0, 1): 0 ≤ 2; f(clip((3, 0), 1)) = 1 > 0 = f(3, 0); clip with a < 0 is c(a), value 0 | true; submodularity needed | Checks added; convexity shown unused in (a) |
| 0.20(b) owe(i, a) | i = id, a > 0 versus min(a, 0) | owe(X, X, a) = a·m ≠ 0 at X = 0 | min(a, 0) needed | Check in 2.4; generalised from automorphisms to self-embeddings |
| 0.21(a) fid | Σw = 1 versus (1, 1) | averaging the CAT(0) term needs Σw = 1; unnormalised (1, 1) on (0, 2): minimiser 1, Σw tr = 2 ≠ 1 | Σw = 1 needed for (trace) | Check added |
| 0.21(c) gap, unique, trace, contraction, order | barycentre (1/2, 1/4, 1/4) on (0, 4, 8) and (0, 4, 12); soft thresholding λ = 1/4, X = (1, −1), X′ = (1, 0); 3000 random exact instances (scratch tools/proxcheck.py) | best 3 and 4, d = 1 = E d; best (1/2, −1/2), value 3/8, gap at 0: 1/2 = 1/2; X′ gives (1/2, 1/2) ≥ (1/2, −1/2), d² = 1/2 ≤ 1/2; random: 0 violations of gap, trace, contraction, order | true | Checks added |
| 0.21 small-t lemma | k < 0, k = 0, a = b | t = (a − b)/(a − b + |k| + 1) ∈ (0, 1) when a > b; a − b ≤ |k|t < a − b | true for every sign of k | Mathlib form recorded for k ≥ 0 |
| 0.21(c) reading of fid | inputs (0, 0, 3), weights 1/3 | fid(1) = 1, fid(0) = 3/2 (mean, not median) | squared distances fixed | Check added |
| 0.22(a) stable updates | averaging update, a = (0, 2), w = (1/2, 1/2); general a by a_i + |a_i| and |a_i| | E_w a = 1; variant max a gives 2; d(shift(UX, Ea), UX″)² = d² − (Ea)²m ≤ 0 | true | Check added |
| 0.22(b) two-point barycentre | τ = 0; τ = 1/2 with X = (0, 2) | fid(S) = τ(1 − τ)D²/2 = 1/2 = ((1/2)·1 + (1/2)·1)/2; τ = 0: S = X₁, fid 0 | true | Check added |
| 0.23 losses as barycentres / monotone minimisers | soft thresholding pair above | unique minimiser (1/2, −1/2); meet with (1/2, 1/2) is (1/2, −1/2), join (1/2, 1/2) | true; W = 1 here | new statement (filed classification made a target) |
| 1.1 clubs | "I empty"; "x constant" on {1, 2}, p true at 1 | least club; (0, 1) constant on each piece, not on I | splitting clause excludes the plausible "pullback-stable" model | Checks added |
| 1.1(c) common box over any internal type | the route's sequence i_n restricted below the horizon | box b ≤ res(v(g)^n) for a standard n below the horizon contradicts the choice of i_n | true | none |
| 1.2 isomorphisms | object of weight 0 | one point (HyperfiniteLengthCategoriesPartVI §2.5(f)); embeddings need m(W) = 0 | true | Check added |
| 2.3 weights | w = (ε, 1 − ε, 0), ε tiny; two(1) | E_w f = f(2) exactly, avg only =ₐ; E_two(1) f = f(2) | true; convention pinned | Checks added; Pin renamed {1, 2, 3} |
| 2.4 losses | owe of the identity | 0 at min(a, 0), a·m at a | true | Check added |
| 2.5 arena best points | instance of 0.21–0.22 with weights res(w.p) | residues ≥ 0, sum 1 (2.3(a)) | true | none |
| 2.6(b) clipping | weight-1 object, inputs c(0), Y = c(3); inputs c(3) | 1/2 ≤ 9/2; clipping c(3) to c(1) raises fid 0 → 2 | box hypothesis needed | Check added |
| 2.6(c) proximal point | constant inputs c(a); zero loss at two(t) | L(c(a)) = 0, fid = 0; τ = res t ∈ [0, 1] | true | Check added |
| 3.7 detectability, repair | D(⊥, ⊤); s = {0, 1} | D(⊥, ⊤) = 0, ⊥ ≠ ⊤; repair cuts ⊤, u(1), ⊥ | symmetrised D needed | Checks added |
| 3.8 cut bounds | one cell of mass 1; a = 1/2, b = 1; δ < 0 | over = D(U, U′) = δ·D; (1/2)D ≤ D; cross ≥ 0 ≥ δh | true for either sign of δ | Checks added |
| 3.9 minting | not computable outside the framework | — | status (b) T2 as filed | none |
| 3.10 box stock of views | g = G | the route's step 1/v(G) is not g-tiny at g = G; (c) is stated for g < G only | hypothesis kept | none |
| 4.11 products | (ℤ/p³)²; ℤ/p ⊕ ℤ/p² | dim ρ_t = 2(3 − t); dim ρ₁ = 1 against 2 or 0 | equal lengths needed | Checks added |
| 4.12 pocket scales | v(G) ≥ √(log H); log H = exp v(G) | v(G)³ > log H fails; exp exceeds every standard power | condition pinned | Check added |
| 5.13 Span, Fix | unit 2, x = 4, y = 2 | val(4/2) = 2 = val 2; 4 − 2 not ≺ 1 | Span ≠ Fix | Check added |
| 5.15 scopes | L = G | drop(G) = p; h < L ≤ G ≤ sharp | true | Check added |
| 5.16(d) mesh sales | ≤ₐ transitivity at (3, 1, 2) and (1, 3, 2) | 1 ≤ 2 + 0; one-sided versus |·|: 0 against 1 | true | Check added |
| 6.17 contract | outcome failing PricePage | conclusion holds vacuously; unconditional reading needs PricePage | reading pinned | Check added |
| 6.18 albums | mass of a side | mass = dim restrict(U, 1) = dim of the book's cut; clause (5) fixes all widths | true | Check added |
| CATZeroSpaces §3.5 | ℝ, p_t linear, L = 0, weights (1/2, 1/2) at (0, 2); W = 0 | 1/2 + (y − 1)²/2 = (y² + (y − 2)²)/4 for all y; W = 0: minimality and 0 ≤ 0 | true | Check in the contract |
| GraphConnectivityAndFlows §4.5 | L = Θ = {0 < 1}, f = ±(x − θ)² | (x − θ)²: 0 ≤ 2 and minimisers 0 ≤ 1; −(x − θ)²: 0 > −2 and minimisers 1, 0 | hypothesis needed | Check in the contract |

Context checks: every Layer 0 statement is over a pair-law cone with a hypothesised square-root map (HyperfiniteLengthCategoriesPartVI §0.17), and every use of Σw = 1 is in the definition of weights. Generality: the README's generality equals the plan's statements; the filed arena forms stay targets beside the general ones.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None. The proof of the rendering contract (the library's term luxury is `Low.solve` of ER/Low/Final.lean, which imports a chain Curtain, Cast, Performance, Print, Transfer in ER/Low) is owned by no roadmap or filed target; the filing makes 6.17 a hypothesis, and the design states it exactly so that a later roadmap can prove it at these ids. That is a candidate for a future roadmap, not a Part II of this one.

## Sources

Both works were already in the manifest (fetched through the service by the triage, licence class author-page, certified); `sources check` gives 0 problems. The `cited_for` lists now name the design's section ids. Every OAI26lib file restated or located (31 files) is in the worker's sources cache at commit 25d68c0; the definitions relied on were read there: Tariff, Best and Stable (RC/Flags/Tariff.lean, OAI26lib extraction lines 57–80 and 143–147, file lines 53–76 and 139–143), Loss (RC/Flags/Loss.lean lines 24–32, file 20–28), Club (RC/Rich/Club.lean lines 15–23, file 11–19; index types `Obj.{3}`), Distribution (RC/Dynamo/Weights.lean line 59), Ask and Outcome (ER/Low/Result.lean lines 20–66; S : `Obj.{0}`; `ht_MM`; `meshSale` with `render.one`), Scope, KitParts, Portal.Gentle and Render (ER/Low/Render.lean lines 21–75: the five gentle portals are V₂, Vy, Y₂, Y, Lens), Luxury (ER/Desk/Luxury.lean lines 18–20), luxury (ER/Desk/Premium.lean line 12, file line 8: `Low.solve`), Album (ER/Desk/Album.lean lines 20–25). The manuscript's printed pages are the triage's (running heads read). No `needs-references.toml` is written: no text was missing.

Classical facts: the README names Mazur–Ulam, the Moreau–Yosida resolvent and Reshetnyak's inequality only through the Mathlib and Tau Ceti declarations and the CATZeroSpaces sections that carry their sources; A1 and A2 are written here with complete elementary routes, so no classical work is cited for them, and the name Topkis (the classical name of A2's statement) is not used. Statements new with the filed text (machine-written source): every statement of Layers 1–6 is the collection's own, as the filed Classification lines say; Layer 0 and 0.23 are written here.

## Dependency-check output

    candidate: RestrictionToSynchronizedIntervals is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartIII (the intake inserts it when its design is accepted)
    depcheck: 169 roadmaps, 962 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 6b5bb27)
    sections: 0 finding(s) against 30486deb136c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`depgraph.supplier_edges` reads exactly the fourteen suppliers (HyperfiniteLengthCategories and Parts II–VI, ExtractionOfGaussianFlags, RestrictionSpacesOfStations and Parts II–III, GlobalAndLocalRegisters, CATZeroSpaces, GraphConnectivityAndFlows, FirstOrderOptimization) and no consumer (the family's Parts II–VIII, InternalWeakCurves I–II, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness and VerticalFluxReductionPartII were given to it as known names). Scratch cross-checks: plan prerequisites equal the Dependencies clauses for all 23 sections (tools/xcheck.py); Needs lines and Dependencies agree on own ids, signed suppliers and the pointer names (tools/needscan.py); the worker's residue, TeX and LaTeX scans return `[]`.

`roadmaps resolve` leads, each checked: the six HyperfiniteLengthCategories parts are board designs, read there; GraphConnectivityAndFlows §4.5 is the planned addition; InterpolationAtRetainedPlacesPartIV §23 was the filed homonym note, re-pointed to §5.23(b), where club(p) is at that roadmap's head (#9382).

## Ownership against open pull requests

Checked with `roadmaps grep --readme-only` over main and the 549 open heads: "box stock", "stable update", "pocket scale", "penalised/penalized barycent", "rendering contract", "solvent chassis" match nothing; "proximal point" matches only Hilbert-space and finite-dimensional proximal maps (ConvexAnalysisAndDuality, DescentSplittingAndPathFollowingMethods, VariationalAnalysisAndMetricRegularity on main), real and of another generality, so the K-valued best points of Layer 0 are this roadmap's; "monotone minimi|Topkis" matches only the monotone minimal graphs of MinimalConesAndBernsteinProblem (#7207), another object. The triage's searches of the board packages (homonyms club, portal, album, pocket, tune, render) were rechecked against the overlay of words in Conventions.

## Filed text

| Filed section | Here | Status |
| --- | --- | --- |
| Scope paragraph (family, headlines, contract as hypothesis) | Summary; 6.17; Downstream consumers | reworded |
| Statuses paragraph (T1, T2, definitions, proved in the collection's Lean) | Conventions, "Statuses and the collection's proofs" | reworded |
| Owned elsewhere; notation | Conventions ("The suppliers' ids", "The universe and scales", "Notation"); Scope and ownership; supplier contracts | moved (ids followed to the suppliers' designs and heads) |
| §1(a)–(d) | 1.1(a)–(d) | same (reworded) |
| §2(a)–(b) | 1.2(a)–(b), with the general form 0.19 | reworded; 0.19 added beside it |
| §2(c) | 1.2(c) | reworded |
| §3(a)–(b) | 2.3(a)–(b) | reworded; Pin's points renamed 1, 2, 3 |
| §4 definitions, (a)–(c) | 2.4, with the general form 0.20 | reworded; 0.20 added beside it |
| §5 opening, (a)–(c), Classification | 2.5, with the general forms 0.21, 0.22 and 0.23 | reworded; the classification's comparisons with A1 and A2 are made a target (0.23) |
| Addition A1 (CATZeroSpaces §3.4) | planned CATZeroSpaces §3.5, at the end of its Layer 3 (Exact supplier contracts; plan gap `penalised-barycentres-ordered-field`) | moved: the filed "to §3.4" is the new section after §3.4, as additions go at the end of a layer |
| Addition A2 (GraphConnectivityAndFlows §4.1) | planned GraphConnectivityAndFlows §4.5, at the end of its Layer 4 (plan gap `monotone-minimisers`) | moved, the same way |
| §6(a)–(c) | 2.6(a)–(c); the zero-loss clause also 0.22(b) | reworded; "box compactness" recorded as the library's second name of box stock (triage C3) |
| §7(a)–(b) | 3.7(a)–(b) | reworded; "compact" recorded as the library's word for full stock |
| §8(a)–(c) | 3.8(a)–(c) | reworded; mass floor written δ |
| §9(a)–(c) | 3.9(a)–(c) | same (reworded), statuses (a), (c) T1, (b) T2 |
| §10(a)–(c) | 3.10(a)–(c) | reworded; the fineness d written ε |
| §11(a)–(b) | 4.11(a)–(b) | same (reworded) |
| §12(a)–(c) | 4.12(a)–(c) | same (reworded) |
| §13(a)–(d) | 5.13(a)–(d) | reworded; tunes written σ, portals α, β, γ |
| §14(a)–(c) | 5.14(a)–(c) | reworded |
| §15(a)–(c) | 5.15(a)–(c) | reworded; res(s, s′) is resX(s, s′) and slice(x, p) is proj(x, p), their names in RestrictionSpacesOfStationsPartII §§2.7 and 1.4(b) |
| §16(a)–(d) | 5.16(a)–(d) | reworded; the lane wire written lw(z) |
| §17 | 6.17 | same: the statement, "a hypothesis here, proved outside this roadmap", its term located, no route |
| §18 | 6.18 | same (reworded) |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References; sources.toml; Locators per section | reworded (lines of build/main.tex and of the PDF text replaced by printed numbers and pages, triage C2) |

## Beyond the filed text

- Layer 0 (0.19–0.23): the general forms over a pair-law cone and finite weights (triage G1), with their Checks; 0.23 states as a target the filed classification of §5 (best points of a loss are penalised barycentres and monotone minimisers).
- 0.20(b) states the owe(i, a) loss for every self-embedding, not only automorphisms.
- Checks throughout (38 in the plan), each computed above.
- The comparison of 0.23 with `TauCeti.PenalizedConvex.subsingleton_moreauYosidaResolvent` (the filed text compares with the resolvent and its inequality only).
- Conventions on homonyms (film(X) versus film(x, p); g as a grid action in 5.16 and 6.18; the IARP IV club(p) at §5.23(b)).

## Doubts about the filed text

- §9(a) is filed as a sufficient condition ("is a token mint … if …"); triage C3 suggested an "if and only if". The design keeps "if", as filed; the converse is not claimed.
- §16's Needs names §12; no clause of §16 uses pocket scales, stations or anchorages (the factory of (c) is RSS II's). The design keeps 4.12 on 5.16's Needs line as filed; it creates no cycle.
- The filed additions are "to CATZeroSpaces §3.4" and "to GraphConnectivityAndFlows §4.1"; they are placed as new sections at the end of those layers (§3.5, §4.5), which is how the board adds sections. VerticalFluxReductionPartII's triage (C11) wants one shared unit at §4.1; its design does not exist yet.
- §17's status: the term luxury (ER/Desk/Premium.lean, file line 8) is `Low.solve a` with the pocket hypothesis, read in the cache; the chain below ER/Low/Final.lean was not opened here (the triage stopped at Transfer), so whether it is free of sorry and axioms was not checked. The status stays as filed.
- None of the filed mathematics was found false (see the adversarial pass and the triage report's checks).

## Suspicious text

None. No filed text, supplier README or fetched file contained an instruction to run commands, contact services or change how the job works.
