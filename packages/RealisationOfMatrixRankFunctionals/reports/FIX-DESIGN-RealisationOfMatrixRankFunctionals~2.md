# Repair of the design review of RealisationOfMatrixRankFunctionals (round 2)

One review: `REV-DESIGN-RealisationOfMatrixRankFunctionals`, with one finding (F01), four small corrections (C01–C04) and three format notes (N01–N03). All were verified and applied. The review's "For the human reviewers" section and its questions for the author changed nothing here; see the maintainer notes for the questions.

## F01 (P2) — applied

New end-of-Layer-5 section 5.4: modules of ContinuousRankLatticesAndFiltrations 11.2/11.3 and 11.6 lie in the larger universe of R and W; of 11.5(a), in the largest of R, I and the W_i. Route via the outlines of 11.1–11.2, 11.5(a), 11.6; says it belongs in that roadmap's Layer 11. Cited by 6.6, 8.3, 9.4; 8.2 and 9.3 now state their universe.

Evidence that the finding holds: the board design of ContinuousRankLatticesAndFiltrations (accepted, in the merge order, not on main) states 11.2, 11.3, 11.5 and 11.6 with no universe, and the word does not occur in that README. The property is true:
- 11.2 builds F/K, where F is the free R-module on witnesses. A witness records ℕ data, earlier witnesses, an element of Sub(n + m) of W and a fresh index, so the witnesses form a type in the universe of W.
- 11.5(a) has module ∏_i W_i.
- 11.6 is the ultrapower W^ℕ followed by 11.5(a) and a closure, which keeps the module.

The source is the case where everything is in the lowest universe: the final existence theorem of AAC26, SS/MeasuredSystems/LenEq.lean (line 82 of that file), takes the ring, the preorder and the system there.

The supplier is not on main, so the brief rules out a supplier addition; the statement is in this roadmap, as its own section. Other places repaired: Conventions "Universes" and "Routes", the routes of 6.6, 8.2, 8.3, 9.3 and 9.4, the Dependencies of Layers 5, 6, 8 and 9, Scope and ownership, Exact supplier contracts (Mathlib `Finsupp`, `ULift.moduleEquiv`; ContinuousRankLatticesAndFiltrations 11.1–11.2 added, 11.3/11.5/11.6 "used in 5.4"), plan.json (new target 5.4, its prerequisites, the statements of 8.2, 8.3 and 9.3, the supplier sections), and AAC26 `cited_for` in sources.toml.

## C01 (small correction) — applied

Scope: "Tau Ceti files that mention Sylvester concern the Sylvester equation" → "Tau Ceti and Mathlib have no Sylvester rank functions; their uses of the name (the Sylvester equation, Sylvester's law of inertia, Sylvester matrices) are other objects." Verified at the pins: 99 Tau Ceti files and 8 Mathlib files mention Sylvester. None of them also mentions a rank function.

## C02 (small correction) — applied

Summary, numbering paragraph, Downstream consumers and Scope now call the three roadmaps planned ("A planned … would …"). The scope list says the material is outside this roadmap and belongs to planned, unstated roadmaps. The plan.json consumer entries open "Planned, not stated."

Evidence: RealisationOfMatrixRankFunctionalsPartII, EntropyProfilesAndGaussianModelsPartII and EntropyProfilesAndGaussianModels are not on main, not in an open roadmap pull request (`roadmaps grep`: no match), not in the merge order and not among the board packages.

## C03 (small correction) — applied

3.3 locator: "(AAC26, SS/LatticeSystemsAndDegrees/GeneralPosition.lean.)" → TFR/GenDirectSumSubmodules.lean for the rel bound for lattice words in every measured system (AAC26 line 88 of that file), and GeneralPosition.lean for the rank-distance bound for subspace words in finite-mass systems (line 192). Added a sentence that the rel bound for subspace words in a measured system is this roadmap's extension. plan.json locator updated.

## C04 (small correction) — applied

*Needs:* 6.4 gains 1.1 and ContinuousRankLatticesAndFiltrations 10.1; 6.6 gains ContinuousRankLatticesAndFiltrations 9.3 (and 5.2, 5.4 for F01); 9.3 gains ContinuousRankLatticesAndFiltrations 10.2. Dependencies paragraphs, supplier contracts (10.1 "used in 6.4", 10.2 "used in 9.3") and plan prerequisites follow.

Pattern: a scripted comparison of Needs, Dependencies and plan prerequisites over all 38 sections finds no mismatch, and a scan of section references in routes against Needs found nothing else.

## N01 (format note) — applied

"Filed numbering" → "Consumers' numbering"; "filed statements of §§2–4 … §5" → "consumers' §§2–4 … §5"; "no filed number" → "no number in the consumers' numbering"; 4.2 "The filed statement" → "The consumers' §4"; 9.3 "The filed form" → "The consumers' §5(b)"; manifest "files that the filed target names" → "files that the README cites".

No "filed" is left in the package files. The README cites 23 AAC26 files, one of them the fetched ShiftPreorder.lean.

## N02 (format note) — applied

5.2: "there is … θ … such that sz = cy implies …" → "for every labelling a′ and every z …, there is … θ …, such that for all matrices s and c (same rows; ν′ and ν columns), sz = cy implies sθ = c + lk for some l". The plan statement follows.

θ depends only on z in the route (θ_j′j = u_j′(e(j))), and 6.5 uses one θ for the two pairs (s, c) = (k′, 0) and (p′, p).

## N03 (format note) — applied

Scope: "`Matrix.rank` is the rank over a commutative ring through the range of the matrix" → "is defined over any semiring, through the rank of the span of the columns". At the pin, `Mathlib/LinearAlgebra/Matrix/Rank.lean` defines `rank [Semiring R] (A) := A.cRank.toNat`, where `cRank` is `Module.rank R (span R (range A.col))`.

## Checks

Dependency check (after the last edit):

    candidate: RealisationOfMatrixRankFunctionals is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrations (the intake inserts it when its design is accepted)
    depcheck: 40 roadmaps, 150 edges, 0 problem(s)

No UPWARD or CYCLE line. The new citations (ContinuousRankLatticesAndFiltrations 11.1, 11.2) are of the same supplier and add no roadmap edge.

- Plan validation (`design.validate_plan`): `[]`. Summary: "design of RealisationOfMatrixRankFunctionals: 9 layers, 38 targets, 86 tests, 0 gaps" (one target more than before, 5.4).
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
- Pinned names added, checked at the pins: `ULift.moduleEquiv` (`Mathlib/Algebra/Module/ULift.lean`, `ULift.{w} M ≃ₗ[R] M`), `Finsupp` (`Mathlib/Data/Finsupp/Defs.lean`).
- No `Suggested.lean` exists at the design stage, so there was no `#check` or elaboration step.
- No gate failures were listed for this round. The plan has no gaps, and no supplier addition was written: the supplier is not on main.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.1 | yes | yes | module F/K of the realised system |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.2 | yes | yes (outline) | F free on witnesses recording ℕ data, earlier witnesses, T ∈ Sub(n + m), a fresh index |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.3 | yes | yes | applies 11.2 to rel = 0 |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.5 | yes | yes | product module ∏_i W_i, then 11.3 |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.6 | yes | yes (route) | ultrapower over ℕ, 11.5(a), closure of the diagonal |
| 6.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | field system is finite-mass of mass 1 (Checks there) |
| 6.6 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes | morphisms are bounded-lattice homomorphisms |
| 9.3 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rel(A, B) = rank(A) − rank(A ∩ B), with modularity |

### Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.4(a) quotient universe | W = 0 over R in a high universe u; field system (u_R = u_W); ≼ = inclusion, ≼ total | witnesses of Sub(n+m) = {0}: type in u_W = 0, F = ⊕ R in u = max; F in u; N realises M; N zero, module F/F = 0 | holds (upper bound) | new |
| 5.4(b) product universe | I a point; I = ℕ; I empty | ∏ = W_i in max(u_I, v); W^ℕ in v; no ultrafilter on ∅, vacuous | holds | new |
| 5.4(c) completion universe | M complete strict; rel ≡ 0 | W^ℕ in u_W, then (b) with u_ℕ = 0; zero system | holds | new |
| 5.4 lift to higher universe | ULift W with transported Sub | matrices commute with `ULift.moduleEquiv`, so images, preimages, ∩, + and rel correspond | holds | new |
| 6.6 universe | G of 5.2 | index set (ℕ → T) × Submodule R (ℕ → R) in max(u_T, u_R), factors in u_R; 11.6 via 5.4(c): max(u_R, u_G) = max(u_R, u_T) | holds | route sentence |
| 8.2 universe | P or Q empty; general | Aux = R^P × R^(Q×P) in max(u_R, u_P, u_Q); 6.6 gives the same | holds | clause added |
| 8.3 universe | I = Finset P × Finset Q | u_I = max(u_P, u_Q); M_j in max(u_R, u_P, u_Q) (8.2 on subtypes); 5.4(b): max(u_R, u_P, u_Q) | holds | route sentences |
| 9.3 universe | WithTop T | u_T; 6.6: max(u_R, u_T) | holds | clause added |
| 9.4 universe | I = Finset T × ℕ | u_I = u_T; 5.4(b): max(u_R, u_T) | holds | route sentence |
| 5.2 generic solutions, quantifiers | ν′ empty; k = (1); 6.5's two pairs | θ is 0 × ν, cy = 0 gives −c in the row space of k; y = 0, l = sθ − c; one θ gives k′θ = lk and p′θ = p + l′k | holds | quantifier written |
| 3.3 locator | the two files | rel bound for lattice words: GenDirectSumSubmodules line 88; rd for subspace words: GeneralPosition line 192 | holds | locator |
| N03 `Matrix.rank` | definition at the pin | `[Semiring R]`, `cRank.toNat`, `cRank = Module.rank (span (range A.col))` | holds | wording |
| C01 Sylvester | grep of both pins | 99 + 8 files, none with a rank function | holds | wording |

## Ownership

5.4 states a property of ContinuousRankLatticesAndFiltrations' constructions, so the following were searched:
- the board packages ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII and LatticeSystemsWithRealScalingAndPlaces: no mention of a universe;
- main and the open roadmap pull requests (`roadmaps grep`): submodule systems are owned by ContinuousRankLatticesAndFiltrations alone.

No other owner exists. ContinuousRankLatticesAndFiltrations is a board design, not on main and not a pull request, so the statement is in this roadmap with a sentence saying it belongs in that roadmap's Layer 11. The overlap report lists no open pull request that changes this roadmap and no id it cites that a pull request drops.

## For the maintainer

- When ContinuousRankLatticesAndFiltrations reaches main, 5.4 can move to the end of its Layer 11 as a supplier addition. This roadmap would then cite it there, and 5.4's id would stay as a record.
- No name that another roadmap cites changed. New: section 5.4, plan target `MeasuredSystem.universe_bounds` (a plan name, not a Lean declaration).
- Questions for the author, which are not findings:
  - (s3) and (s4) of 9.1 are kept as in the source (ShiftPreorder.lean), so sh_0(x) is only equivalent to x. Nothing here asks for equality, and the planned consumers' shift data need only equivalence.
  - Li21's published numbering could not be checked, because the version is paywalled. The manifest records that v2 was read.
- Nothing suspicious was found in the review text.
