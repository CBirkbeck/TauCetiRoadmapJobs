# Review of ReductiveGroups (pull request #7144 at 7d53af8)
**Verdict:** accepted

**Summary.** An incremental re-review of the 59 lines changed since `397e5be`: two sentences of the README (the *Needs* line of §7.6 and the Layer 7 Dependencies now name Layer 7C's rank-one root maps and root groups), the rest being files `main` brought in. The earlier small correction is repaired, and the new citation is true and creates no cycle. Accepted, with no findings, one small correction (two citations of SmoothBundlesConnections in text this pull request does not touch) and one format note carried over, neither blocking. Nothing is left for a human to decide.

## C01 — Two *Needs* lines of Layer 3A list SmoothBundlesConnections sections after a bare opener

The lines read "SmoothBundlesConnections B1.0, B1.1 and B1.4" (line 2246) and "SmoothBundlesConnections B1.0, B1.1, B1.4" (line 2347). The tools that build the merge order from these lines keep the first id and are not sure of the others, which they drop if this roadmap ever has a section numbered `B1.1` or `B1.4`; the supplier edge would then be lost silently. Today no section of ReductiveGroups has such a number and SmoothBundlesConnections has `### B1.0`, `### B1.1` and `### B1.4` on `main`, so nothing is lost now. Both lines are as on `main` and outside this pull request's change; "SmoothBundlesConnections §§B1.0, B1.1 and B1.4" in each would settle it, here or in a later revision.

## N01 — The sentence added to the supplier contracts (line 750) says "a Hopf algebra over a commutative ring"; the three declarations take a commutative Hopf algebra (`[CommRing H] [HopfAlgebra R H]`), so "a commutative Hopf algebra over a commutative ring" would match the pin.

## Previous findings

The previous report, at `397e5be`, had no finding, one small correction and one format note.

- C01 — repaired: the *Needs* line of §7.6 now has "Layer 7C's rank-one root maps and root groups", and the Layer 7 Dependencies "§7.6 uses §§7.2–7.3, Layers 2 and 4, Layer 7C's rank-one root maps and root groups, and Tau Ceti's Lie algebras of dynamic subgroups".
- N01 — not repaired: line 750 still reads "for a Hopf algebra over a commutative ring whose augmentation cotangent module is finite and projective"; N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.6 *Needs*: Layer 7C supplies `v_α`, `U_{±α} ≅ 𝔾_a`, tangent maps | Layer 7C's opening, second paragraph | states "simply connected SL₂ map" as central isogeny, root groups "parameterizations by Ga, their torus weights and their tangent maps" | the cited layer states what the route of items 1–2 uses | none |
| No cycle through the new edge §7.6 → Layer 7C | Layer 7C Dependencies; *Needs* of 7C.1–7C.6 | opening root maps: Layers 2–5, §§7.1–7.2; 7C.2–7C.5: add 5P, 3A; 7C.6: §§7.1–7.3; none cites §7.6 | acyclic | none |
| Layer 7C rank-one identity used by the route (Check at `a = b = 1`) | `SL₂` | `x_α(1)x_{−α}(1) = [[2,1],[1,1]]`; `[[1,0],[1/2,1]]·[[2,1],[0,1/2]] = [[2,1],[1,1]]` | equal | none |
| §7.6.2 `[𝔤_α, 𝔤_{−α}] = k·dα^∨(1)` via `v_α` (the statement the changed line supports) | `SL₂`, `v_α = id`; char 2 | `[E₁₂, E₂₁] = diag(1,−1) = dα^∨(1)`; char 2: `diag(1,1) ≠ 0`, `dα = 0 = 2` | holds | none |
| Layer 7 Dependencies sentence | §7.6 *Needs* | §§7.2–7.3, Layers 2 and 4, Layer 7C, pinned Lie algebras of dynamic subgroups: each on the *Needs* line | true | none |

The rows for the untouched statements stand as in the previous review, of `397e5be`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.6 | no other roadmap; ReductiveGroups Layer 7C (rank-one root maps and root groups) | yes, the layer's opening construction | yes | own layer; the construction has no section id, so the layer is the citation, as in §7.5 |
| §7.6 | ReductiveGroups §§7.2, 7.3, Layers 2 and 4 | yes | yes | unchanged since `397e5be` |
| §7.6 | Tau Ceti `BialgHom.lieSubalgebra_{parabolic,unipotent,levi}DefiningHopfIdeal_toSubmodule`; Mathlib `LieAlgebra.IsSemisimple`, `LieSubalgebra.IsCartanSubalgebra` | yes | yes | unchanged |

- Changed passages: two README lines (3421 and 3498). `PROGRESS.md`, `STATUS.md` and `metadata.toml` (`core = true`) differ from `397e5be` only through the merge of `main`; against `main` the folder's change is the README alone, 74 insertions and 3 deletions, each deleted line reappearing with a sentence appended.
- Seeded sample: of its targets only §7.6 touches the changed text; no source locator is added or changed, so none was reopened. Milne's Theorem 21.11 stands as checked at `397e5be`.
- Record: no heading or layer of the README at the merge base is removed or retitled; `Suggested.lean` is unchanged by the pull request.
- Fingerprints: 143 units of this folder change fingerprint, all recorded and read as editorial; the three old lines only gain a sentence naming §7.6 or the pinned declarations, and no existing statement, hypothesis or *Needs* item changes, so editorial is right.
- Dependency check: `depcheck: 55 roadmaps, 194 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 18206f1ca23f`. The check of citation signs reports the two lines of C01 and nothing in the changed text.
- Elaboration of `TauCetiRoadmap/ReductiveGroups/Suggested.lean` with `lake env lean`: exit 0, fifteen `sorry` warnings and nothing else. The worker's automatic checks all passed. No change outside the three roadmap folders of the pull request and its fingerprint record.
- Pull request text: the description already says the route uses "the rank-one root maps and root groups of its Layer 7C" and describes §7.6, its place and its three list lines as this head has them; nothing in it is contradicted.

Overlap check: read GroupSchemesOverABase, ChevalleyGroups, FiniteReductiveGroups, CohomologyOfGroupSchemesAndCurrentAlgebras; nothing shared with §7.6, as at `397e5be` (the change adds no object). The heads of #3027, #4629 and #6682 still conflict with this one in this README; the description states the rule (whichever merges second is rebased onto the first).

Source independence: changed passages only; 2 passages compared (the two added clauses) with milne and the roadmap's own Layer 7C, none shared; largest share milne; contents not compared, since no layer is added, removed or reordered.

Research link: §7.6 supplies the Lie-algebra input of ArithmeticLocallySymmetricSpaces ALS.4.5, Kostant's theorem (Kostant 1961) on `𝔫`-cohomology, which Harder–Raghuram (2015) use for Eisenstein cohomology of `GL_N`. This rests on the README's downstream-consumer sentence and on ALS.4.5's statement and references at this head.

Scope: mainstream mathematics — the added §7.6 is textbook structure theory: J. S. Milne, *Algebraic Groups*, Cambridge Studies in Advanced Mathematics 170, Cambridge University Press 2017, Theorem 21.11, Corollary 21.92 (venue read from the copy's front matter); no cited work is the pull request author's.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
