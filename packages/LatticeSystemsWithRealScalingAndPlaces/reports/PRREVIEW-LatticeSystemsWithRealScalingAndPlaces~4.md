# Review of LatticeSystemsWithRealScalingAndPlaces (pull request #7030 at 2a3a659)
**Verdict:** accepted

**Summary.** Possibly out of scope: the finite-length headline (6.1, 6.2, 12.5) has no source at all, so no maintainers' decision on scope covers it. Accepted: this is an incremental re-review of the 50 lines changed since `f68dd28`; the new statement of the reduction to mass 1 (`IsClosedSystem.exists_reduction`) says what README 9.1 says, survives the degenerate cases computed below, and the file elaborates with `sorry` as its only warning. The pull request's title and description agree with this head. There is one format note, carried from the previous review, and no small correction; the scope and two further points are left to the human reviewers.

## N01 — The *Needs:* line of 5.4 still does not list 3.2.

The purity step of 5.4(a) uses the directed distributive law in L(ι), which needs L(ι) to be a real-valued lattice (3.2(c)); the line reads "4.3, 4.4, 5.1–5.3; ContinuousRankLatticesAndFiltrations 1.2, 1.3", and the layer's Dependencies say "5.4 uses 4.3, 4.4 and 5.1–5.3". Add 3.2 to both.

## Previous findings

- none: the review of `f68dd28` had no finding (R). Its other remarks, for the record:
- C01 — repaired: the description now reads "Squared Busemann limits and the Hadamard space of L² filtrations, also stated in ContinuousRankLatticesAndFiltrationsPartII, are owned here", which is what Scope and ownership says.
- C02 — repaired: "everything else named in the README is a consumer or a neighbouring roadmap, not a prerequisite."
- C03 — repaired: the opening paragraph now ends with the list written out ("lattice systems and closed systems over a commutative ring, the reduction …, and places, the pairing b and local heights").
- C04 — repaired: `IsClosedSystem.exists_reduction` states 9.1 in full (image, rank, ⊤, 0, ∩, +, ⊕, images and preimages); the Conventions, 9.1 and the module docstring name it. No new problem found in it.
- N01 — not repaired: written again above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.1 `IsClosedSystem.exists_reduction`, mass and rank | system of 6.1 with E = K, one coordinate; two coordinates; empty ι | Sub_M(1) = chain [0, 1], rel′(⊤, ⊥) = rel(o, scale_1 o) = 1; lr(o²) = 2 = card ι · mass; o^∅ = ⊤ = ⊥, rank 0 | agrees | none |
| 9.1, images and preimages | t = 0; t = 1 | e(0) = scale_1(o^κ) = 0 + scale_1(o^κ); e(⊤) = o^ι = ⊤ ∩ o^ι; e X + scale_1(o^ι) = e X; e Y ∩ o^ι = e Y | agrees | none |
| 9.1, the system M is measured | axiom (iv) through e | rel(t·eA + eE, eE) = rel(eA, t⁻¹eE) = rel(eA, t⁻¹eE ∩ o^ι), since eA ⊆ o^ι and rel(A, B) = rel(A, A ∩ B) | agrees | none |
| 9.1, wrong models | W′ = 0; e constant; mass 2; e defined off Sub_M | rel′(⊤, ⊥) = 0 ≠ 1; image clause fails; rel′(X, ⊥) = lr(e X) forces rel′(⊤, ⊥) = lr(o) = 1; clauses quantify over D′ only | excluded | none |
| 9.1, Lean against README | each clause of 9.1 | embedding, image, rank, ⊤, 0, ∩, +, ⊕, tX′, t⁻¹Y: all ten present; `[Fintype ι] [Finite κ]` as in 10.1; W′ in the universe of W | agrees | none |
| 5.4 `IsClosedSystem.exists_saturation` (N01) | route of (a) | directed distributivity is taken in L(ι), a real-valued lattice by 3.2(c) | statement unaffected | N01 |

The rows of the previous review, of `f68dd28`, stand for every statement the change does not touch.

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes, at the head of its open pull request | yes | measured, complete, strict; a finite-mass system is complete and strict with rel(W, 0) < ∞ in one coordinate, mass rank(W) |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes, at the head of its open pull request | yes | rank(W^ι) = card(ι)·mass |
| 9.1 | ContinuousRankLatticesAndFiltrations 12.3 | yes, at the head of its open pull request | yes | sub-quotient A/B of a strict complete system, mass rel(A, B), images tS + B^ι′ and preimages t⁻¹S′ ∩ A^ι |

- Changed passages read: 3 (the Conventions sentence on formal statements, the Lean line of 9.1, the module docstring) and 1 new declaration with its docstring.
- Library and supplier definitions opened for the new statement: `IsStrictCompleteSystem`, `IsMeasuredSystem`, `IsSubmoduleSystem`, `IsClosedSystem`, `closedLocalRank`, `coordPower`, `coordSum`, `matrixAct` in the roadmap's Lean file; ContinuousRankLatticesAndFiltrations 10.1, 10.2, 12.3 at head 6bd1b31.
- Cross-roadmap citations resolved: 3, none missing.
- Elaboration: exit 0, `sorry` the only warning, 17 of them (16 before, one new); `#check @IsClosedSystem.exists_reduction` shows every binder of the README statement, and the file has no `variable` line.
- One-tactic probe on the new theorem (`rfl`, `simp`, `infer_instance`, `trivial`, `tauto`, `aesop`): does not close.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 38 roadmaps, 124 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the folder.
- Title and description read against the head and the folder's change (a new roadmap, 72 headings, 56 declarations): every sentence of the prose and of the summary block agrees with the README; nothing a reader must know is left out.
- Seeded sample: none of its fifteen sections is among the changed passages; their rows stand as in the previous review.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals and CATZeroSpaces as the previous review did; the change adds no object. Shared, unchanged: squared Busemann limits (12.1 here, 3.1 of Part II) and the Hadamard property of L² filtrations (2.2 with 2.4 here, 7.2(a) of Part II); owner this roadmap, earlier in the merge order.

Source independence: changed passages only: 2 passages (the Lean line of 9.1 and the docstring of the new theorem) compared with 1 source, AAC26, as the previous review read its FMS/Lift.lean, none shared (the source is Lean code without prose, and the new declaration's name is not one of its names by the README's statement); largest share AAC26, all locators; arrangement not compared again, since the change adds, removes and reorders no layer.

Research link: none found in refereed literature. The README ties the targets to AAC26 (Alpöge, Anonymous and Claude, readable edition Sutherland, 2026, unrefereed) and to planned roadmaps of the same family; the Hadamard-space layer rests on CATZeroSpaces. This rests on the README.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for one headline. Field: order theory, CAT(0) geometry, modules over a commutative ring: mathematics. Decision 1 (the Alpöge–Anonymous–Claude proofs) meets the tests for what AAC26 carries: shift lattices, lattice and closed systems, places, local heights. The finite-length headline (6.1, 6.2, 12.5) is marked "No source" in the README, as are 2.4 and 4.5; no refereed source states it. AAC26's authors do not match the pull request's author.

## Not verifiable

- The new docstring and statement of 9.1 against AAC26 FMS/Lift.lean: that file is not in the sources cache this round; the previous review read it (the reduction over ℤ) and found 9.1 in agreement.
- The description's account of how the package was produced (the number of review rounds): outside what the head shows.

## Source issues

- none

## For the human reviewers

- Scope: the headline on real filtrations of a finite-length module (README 6.1, 6.2, 12.5) and sections 2.4, 4.5 are marked "No source"; the other headlines are located only in AAC26, which the maintainers' decision 1 covers. A maintainer has ruled the pull request in scope.
- Licence: `IsLatticeSystem`, `IsClosedSystem`, `IsPureSubspace`, `IsShiftLattice`, `IsSquareIntegrablePoint` follow AAC26's `LatticeSystem`, `ClosedSubmoduleSystem`, `IsPure`, `ShiftLattice`, `L2Point` field by field (LSD/LatticeSystem.lean, LSD/ClosedSubmoduleSystem.lean, SS/MeasuredSystems/RealValuedLattice.lean, CG/L2Point.lean); the manifest records Apache-2.0.
- Coordination: ContinuousRankLatticesAndFiltrationsPartII (open, same author, later in the merge order) states 12.1 and the Hadamard property of L² filtrations as its own 3.1 and 7.2(a). One of the two pull requests has to cite the other before both merge.
