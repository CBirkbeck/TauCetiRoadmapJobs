# Review of AdelicAlgebraicGroups (pull request #6701 at 74160cd)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `11b3c3e` (0 lines), so this round checks the pull request's title and description against the head. Accepted: the description now gives this roadmap two sections (§1.5a, lattice stabilizers; §4.2a, strong approximation for any finite set of places) and says how its README differs from #3027's, and both statements agree with the head; the title's count of 45 sections in eight roadmaps is right. No finding and no small correction; one format note carried over from the previous review, not blocking. Nothing is left for a human to decide.

## N01 — Clause (a) of *lattice-stabilizers* points forward to §4.3 for a fact its Route does not use

In §1.5a, line 1052, the parenthesis "that a compact subgroup of `GL_n(ℚ_p)` preserves a full `ℤ_p`-lattice is *Stable lattices for compact p-adic matrix groups*, §4.3" stands inside the statement of (a), while the Route of (a) uses only the closed embedding and `GL(M_v)`, and the *Needs* line does not list §4.3. A word such as "conversely" or "not used here" would tell an implementer that §1.5a does not wait for §4.3.

## Previous findings

The previous report, of `11b3c3e`, had no finding (no R-numbered remark). Its two other remarks:

- C01 (the description gave this roadmap six sections) — repaired: the description reads "**AdelicAlgebraicGroups (2).** Lattice stabilizers and strong approximation for any finite set of places." and "of #3027's six sections it has §§1.5a and 4.2a, and not §§2.6, 3.4a, 4.1a and 4.5a".
- N01 (the pointer to §4.3 in §1.5a (a)) — not repaired: line 1052 is unchanged; written again above as a format note.

## Verified sound

The pull request's text against this head:

- Title, "45 sections in eight roadmaps": 22 + 14 + 2 + 2 + 2 + 1 + 1 + 1 = 45 over DeligneLusztigTheory, ReductiveGroups, AdelicAlgebraicGroups, ClassicalGroups, EtaleCohomologyFoundations, CharacterSumsOverFiniteFields, EtaleDualityAndPerverseSheaves, FiniteGroupInvariants; ten folders change with GeometryOfNumbersAndQuadraticArithmetic and ReductiveGroupsPartII, as "the ten roadmaps" says.
- "AdelicAlgebraicGroups (2)": the change against `main` (merge base `ecfde0d`, 102 insertions, 13 deletions, README only) adds exactly the headings "### 1.5a Lattice stabilizers" (line 1039) and "### 4.2a Strong approximation for an arbitrary finite set of places" (line 4384); no heading, layer or Lean declaration is removed; no supplier roadmap is added or dropped (the only new supplier line is Mathlib's `Submodule.IsFullLattice`, and ReductiveGroupsPartII RG2.4 is cited on `main` already).
- "of #3027's six sections it has §§1.5a and 4.2a, and not §§2.6, 3.4a, 4.1a and 4.5a": #3027's README at its head has the six headings 1.5a, 2.6, 3.4a, 4.1a, 4.2a, 4.5a; this head has the first and the fifth only.
- "The text of the 15 files": the change against `main` has 15 files. "The five `Suggested.lean` files that change or are new": DeligneLusztigTheory (new), EtaleDualityAndPerverseSheaves, FiniteGroupInvariants, ReductiveGroups, ReductiveGroupsPartII. This folder's `Suggested.lean` is not among them, as the head shows.
- The restatement of ReductiveGroupsPartII's `modularCharacter_eq_one` (Borel σ-algebra as instance binders), which the description states, keeps the name `Decomposition.modularCharacter_eq_one` that §1.5 cites (`Suggested.lean` line 330 of that roadmap at this head).
- The shared-folder line for this roadmap (in the generated merge-order block) names #4856, #7167, #3027 and #5417; those are the four open pull requests that change this folder; only #3027 conflicts, and the description states the rule for it.

| statement | instances tried | values computed | result |
|---|---|---|---|
| §4.2a *strong-approximation-any-places* (the description's "strong approximation for any finite set of places") | `SL₂/ℚ`, `S = {p}`; `S = ∅` | `diag(pⁿ,p⁻ⁿ)` unbounded, so `G_S` noncompact; `ℤ[1/p]` dense in `ℝ × ∏_{ℓ≠p} ℤ_ℓ`, elementary matrices give `SL₂(ℤ[1/p])` dense in `SL₂(ℝ) × ∏_{ℓ≠p} SL₂(ℤ_ℓ)`; `G_∅ = 1`, `G(F)` discrete | holds; the README's "nonempty, `G_S` noncompact" is the exact hypothesis; the description's shorter phrase names the section, not the statement |
| §1.5 unimodularity (cites the restated RG2.4 theorem) | `GL₂`; Borel of `SL₂` | `det Ad = 1` on `𝔤𝔩₂`; `det Ad(diag(t,t⁻¹)) = t²` on `Lie B`, not unimodular | conclusion `μ.IsMulRightInvariant` for Haar `μ` matches §1.5's use; reductive hypothesis needed |

The rows for the other statements stand as in the previous review, of `11b3c3e`: no statement of the folder changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | ReductiveGroupsPartII, RG2.4 (`Decomposition.modularCharacter_eq_one`) | yes, `Suggested.lean` line 330 at this head | yes | nonarchimedean unimodularity; restated in this pull request with the same name and meaning |
| 1.5 | RepresentationTheory/LieGroups, layer 9 | yes, "Layer 9: the Cartan, Iwasawa, and KAK decompositions" | yes | archimedean case |
| 1.5a | Mathlib `Submodule.IsFullLattice` | yes, `Mathlib/Algebra/Module/Lattice/Full.lean` | yes | |
| 1.5a | Tau Ceti `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective` | yes, `TauCeti/Topology/Algebra/PointTopology/Functoriality.lean` | yes | needs `[T1Space R]` |
| 4.2a | §4.2, §1.2, §0.3, §1.3 of this roadmap | yes | yes | no other roadmap cited |

- Source locators checked against the text: 0 new (no passage changed; the seven of the previous review stand). The seeded sample has no target in a changed passage.
- Library declarations opened at the pins: 2 (`Submodule.IsFullLattice`, `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective`).
- Cross-roadmap citations resolved: 2 (the table above). The files changed outside the folder since `11b3c3e` (DeligneLusztigTheory, EtaleDualityAndPerverseSheaves, FiniteGroupInvariants, GeometryOfNumbersAndQuadraticArithmetic) are the pull request's own folders; this README cites none of the changed sections (its one citation among them, GeometryOfNumbersAndQuadraticArithmetic §3.3, is not in that change).
- Record: against the merge base no layer or heading is removed, retitled or renumbered; two headings added.
- Outside the folder: only the pull request's own nine other folders change (the path-excluded diffstat is empty).
- Automatic checks: all passed. Dependency check: `depcheck: 41 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` exits 0 with 19 `declaration uses sorry` warnings and nothing else; the file is unchanged from `main`, so no `#check` comparison was needed.
- Other open pull requests on this folder: #3027 conflicts in this README (it carries the same two sections and four more), with the rule stated in the description; #4856, #5417 and #7167 merge cleanly.

Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared. As in the previous review, this roadmap owns the general statements of §§1.5a and 4.2a, and the neighbouring roadmaps state special cases as consumers.

Source independence: changed passages only: no passage of the folder changed since `11b3c3e`, so 0 passages compared in this round; the previous review's comparison (5 changed passages with 3 sources, none shared; largest share [Borel] and [Oesterlé], 2 each of the 6 locators in the change) stands. Arrangement not compared: no layer is added, removed or reordered.

Research link: reduction theory and approximation for adelic groups after Borel (1963), Kneser (1965) and Platonov (1969), as surveyed by Rapinchuk (2012); the README's downstream consumers use them for automorphic forms, locally symmetric spaces and Shimura varieties. Rests on the README's sources and [Rapinchuk] §2.

Scope: mainstream mathematics — the two added targets are stated in Borel, Publ. Math. IHÉS 16 (1963), read from Numdam; and in Kneser, J. reine angew. Math. 218 (1965), with Platonov, venues as given in the bibliography of Rapinchuk's survey (arXiv:1207.4425), which I read. No cited work is by the pull request's author.

## Not verifiable

- [Platonov–Rapinchuk], §7.4 (§4.2a, the archimedean places outside `S`): no legal copy available; [Rapinchuk], p. 12, points to that section for the theorem's history.
- [Kneser] (1965) and [Platonov] (§4.2a): no legal copy available; [Rapinchuk], Theorem 2.3, attributes the theorem to them.

## Source issues

- none

## For the human reviewers

- none
