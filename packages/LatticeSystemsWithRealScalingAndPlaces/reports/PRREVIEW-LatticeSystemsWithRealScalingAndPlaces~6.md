# Review of LatticeSystemsWithRealScalingAndPlaces (pull request #7030 at 48696c9)
**Verdict:** accepted

**Summary.** Possibly out of scope: the finite-length headline (6.1, 6.2, 12.5) has no source, so the maintainers' decision on the Alpöge–Anonymous–Claude proofs does not cover it. Accepted: this incremental re-review of the four lines changed since `6b5aa90` finds the two rewritten sentences of Downstream consumers true against EntropyProfilesAndGaussianModelsPartII as it stands, and the title and description agree with this head. There is no finding and no small correction; one format note is carried from the earlier reviews and does not block. The scope, the closeness of the Lean structures to the source's, and the two theorems shared with ContinuousRankLatticesAndFiltrationsPartII are left to the human reviewers.

## N01 — The *Needs:* line of 5.4 does not list 3.2.

The purity step of 5.4(a) takes the directed distributive law in L(ι), which needs L(ι) to be a real-valued lattice, that is 3.2(c); the line (583) reads "4.3, 4.4, 5.1–5.3; ContinuousRankLatticesAndFiltrations §§1.2, 1.3" and the layer's Dependencies (line 598) say "5.4 uses 4.3, 4.4 and 5.1–5.3". Add 3.2 to both.

## Previous findings

- none: the review of `6b5aa90` had no finding (R). Its two other remarks, for the record:
- C01 — repaired: "The consumers named here are later roadmaps; nothing here rests on them", and the second bullet now reads "uses … (9.1–9.3) …, (10.1), and 4.5 and 6.1 for a Check". The description's summary no longer calls that roadmap planned.
- N01 — not repaired: line 583 is unchanged; written again above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Downstream consumers, second bullet (changed): what EntropyProfilesAndGaussianModelsPartII uses | its 23 citations of this roadmap at its open head `7cc4237` | cited: 3.1–3.3, 4.1–4.5, 5.1, 5.3, 6.1, 9.1–9.3(b), 10.1; 4.5 and 6.1 marked "used by the Check only"; none outside the bullet's list | agrees | none |
| 9.1, 9.2 as that roadmap uses them (mass 1, rank ρ(S) = lr(S)) | 6.1 with E = K², one coordinate: S = ℓ on (−∞, 0]; ℓ on (−∞, −1/2]; o | rel(S, scale_1 o) = (1/2)·∫ over (−1, 0] of 1 = 1/2; (1/2)·(1/2) = 1/4; rel(o, scale_1 o) = (1/2)·2·1 = 1 | agrees with the Checks of 9.2 and the mass of 9.1 | none |
| 4.5 with 6.1 as that roadmap's Check uses them | R = E = ℚ read over ℤ; integer q ≠ 0 on o/scale_1(o) | ℚ-subspaces are ℤ-submodules, matrices act through ℤ → ℚ; q bijective on ℚ, so the trivial scalar condition holds | agrees with the Check of 4.5 | none |

The rows for the untouched statements stand as in the previous review, of `6b5aa90`.

Supplier citations of the changed sections: the change is in Downstream consumers, which carries no *Needs:* line and cites no supplier; the table of the previous review stands.

- The change: 2 lines replaced by 2 in `TauCetiRoadmap/LatticeSystemsWithRealScalingAndPlaces/README.md` (lines 1244 and 1247); no section, target, source or Lean declaration added or removed; nothing changed outside the folder.
- Cross-roadmap citations resolved for the changed text: 23 citations of this roadmap in EntropyProfilesAndGaussianModelsPartII, each against the section headings of this head (3.1–3.3, 4.1–4.5, 5.1, 5.3, 6.1, 9.1–9.3, 10.1 all exist). RealisationOfMatrixRankFunctionalsPartII is in the merge order after this roadmap and has no open pull request or folder on main, so "would" and "planned" in the first bullet and in Scope and ownership remain right.
- Title and description against the head and the folder's change (a new roadmap; 72 headings and 56 declarations added, none removed; one supplier still open): no sentence contradicted, no change left unstated. "EntropyProfilesAndGaussianModelsPartII rests on its systems and reduction to mass 1, the planned RealisationOfMatrixRankFunctionalsPartII on its systems" matches lines 1246–1247; "rays of any speed in pseudometric spaces" matches 12.1; the Lean imports no roadmap module.
- Elaboration: exit 0, `sorry` the only warning, 17 of them. The Lean file did not change.
- Dependency check: `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`, no UPWARD or CYCLE line. The automatic checks all passed.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals, EntropyProfilesAndGaussianModelsPartII and CATZeroSpaces (the change touches only what the fourth uses). Shared, as before: squared Busemann limits of constant-speed rays (12.1 here, 3.1 of Part II) and the Hadamard property of L² filtrations (2.2 with 2.4 here, 7.2(a) of Part II); owner this roadmap. Nothing shared with the other four.

Source independence: changed passages only: 2 sentences compared with 1 source (AAC26, Lean code without prose), none shared; they describe another roadmap and cite no source; largest share AAC26, all locators; the arrangement was not compared again, the change adding, removing and reordering no layer.

Research link: none found in refereed literature. The README ties the targets to AAC26 (Alpöge, Anonymous and Claude, readable edition Sutherland, 2026, unrefereed); EntropyProfilesAndGaussianModelsPartII, an open roadmap, uses 9.1–9.3 and 10.1; the Hadamard layer rests on CATZeroSpaces (Sturm, Bruhat–Tits). This rests on the README and that roadmap's text.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for one headline. Field: order theory, CAT(0) geometry, modules over a commutative ring: mathematics. Decision 1 (the Alpöge–Anonymous–Claude proofs) meets the tests for what AAC26, an unrefereed GitHub repository, carries: shift lattices, lattice and closed systems, the reduction, places, local heights (files read). The finite-length headline (6.1, 6.2, 12.5) and 2.4, 4.5 are marked "No source"; no refereed source states them. AAC26's authors do not match the pull request's author.

## Not verifiable

- The description's account of how the package was produced (the number of review and red-team rounds): outside what the head shows.
- Whether RealisationOfMatrixRankFunctionalsPartII exists as a package on the board: only the merge order, main and the open pull requests were searched; the README makes no claim that depends on it.
- The items the previous review listed (10.1 over a commutative ring beyond the source's ℤ, refereed literature for the headline notions, AAC26 having no finite-length system) are untouched by this change and stand as there.

## Source issues

- none

## For the human reviewers

- Scope: the headline on real filtrations of a finite-length module (README 6.1, 6.2, 12.5) and sections 2.4, 4.5 are marked "No source"; every other headline is located only in AAC26, which the maintainers' decision 1 covers. A maintainer has ruled the pull request in scope.
- Licence: `IsLatticeSystem`, `IsClosedSystem`, `IsPureSubspace` state the fields of AAC26's `LatticeSystem`, `ClosedSubmoduleSystem`, `IsPure` in the same order under other names (LSD/LatticeSystem.lean lines 19–44, LSD/ClosedSubmoduleSystem.lean lines 19–44); the manifest records Apache-2.0.
- Coordination: ContinuousRankLatticesAndFiltrationsPartII (open, same author, later in the merge order) still states 12.1 and the Hadamard property of L² filtrations as its 3.1 and 7.2(a), with routes of its own, while naming this roadmap as their owner.
