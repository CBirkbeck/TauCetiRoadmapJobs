# Review of AdelicAlgebraicGroups (pull request #3027 at 96d16ca)

**Verdict:** accepted

**Summary.** An incremental re-review of the 52 lines changed since `382c87f`. In the README the change is the repair of the one small correction of the previous review: the four places that named Mathlib's lattices for 1.5a now name `Submodule.IsFullLattice`, the notion that requires the lattice to span, which is what the prose defines and what *lattice-stabilizers* (a) needs. The other changed lines are the generated `PROGRESS.md` and `STATUS.md`, which this head takes from `main` unchanged. The verdict is accepted: no finding, no small correction and no format note; one line is left for the human reviewers, recording that a decision was applied.

## Previous findings

- C01 (the previous report raised no finding; its one small correction) — repaired: "a finitely generated `𝒪_F`-submodule spanning `V` (Mathlib `Submodule.IsFullLattice`)" in 1.5a, and the same name in its *Needs* line, the Layer 1 Dependencies and the Mathlib contract; no occurrence of `Submodule.IsLattice` remains.

## Verified sound

| Statement | Instances tried | Values on each side | Result; change |
|---|---|---|---|
| 1.5a *lattice-stabilizers* (a), with the lattice notion now named | `GL₂(F_v)` on `F_v²`: `M_v = 𝒪_v²` (spanning); `M_v = 𝒪_v e_1` (not spanning); `M_v = 0` | spanning: stabilizer `GL₂(𝒪_v)`, compact open; `𝒪_v e_1`: stabilizer `{[[u,b],[0,d]]}` with `b ∈ F_v`, `d ∈ F_v^×`, noncompact; `0`: all of `GL₂(F_v)` | `IsFullLattice` has `span_eq_top` and excludes the last two; `IsLattice` admits both (`IsLattice.of_fg`); the named declaration now agrees with the prose; none |
| 1.5a Check (`U = g GL₂(ℤ̂) g^{−1}`, `g = diag(p,1)` at `p`) | `[[a,b],[c,d]] ∈ GL₂(ℤ_p)` | `g[[a,b],[c,d]]g^{−1} = [[a,pb],[c/p,d]]`: maps `pℤ_p ⊕ ℤ_p` to itself, sends `e_1` to `(a, c/p) ∉ ℤ_p²` when `c` is a unit | Check true and unaffected: both `pℤ_p ⊕ ℤ_p` and `ℤ_p²` are full lattices; none |

The rows of the previous review for the untouched statements stand as in the previous review, of `382c87f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 Dependencies (changed line) | ReductiveGroups, layers 1 and 7 | yes | yes | Layer 1 "representations = comodules" (faithful finite-dimensional representations, used by §1.1 and §1.4) and Layer 7 "structure theory" (used by §1.5 and §1.6); the changed words are the Mathlib name only |

- Changed passages: four README lines (the opening paragraph of 1.5a, the *Needs* line of *lattice-stabilizers*, the Layer 1 Dependencies, the Mathlib contract paragraph), each differing from `382c87f` in the one declaration name. `Suggested.lean` is unchanged since `382c87f` and identical to `main`'s; the pins are unchanged.
- Library declarations opened at the pin: 3. `Submodule.IsFullLattice` (`Mathlib/Algebra/Module/Lattice/Full.lean`) extends `Submodule.IsLattice` by `span_eq_top : span A (M : Set V) = ⊤`; `Submodule.IsLattice` (`Mathlib/Algebra/Module/Lattice/Basic.lean`) has the fields `fg` and `linearIndepOn`, and its module docstring says a lattice is not required to be full; `Submodule.IsLattice.of_fg` in the same file.
- `PROGRESS.md` and `STATUS.md` are generated and equal to `main`'s: against `origin/main` the folder's change is `README.md` alone (648 insertions, 38 deletions, as at `382c87f` apart from the four names). No file outside the roadmap folders the pull request owns is changed.
- Seeded sample: 1.5a falls in the changed passage and is in the table (its locators, [Borel] §2.1 and §8.7, were read at `382c87f` and the cited sentence is unchanged); the other sampled sections are untouched by the change and stand as in the previous review.
- Record: against the merge base no layer, heading or item is removed or retitled; six headings are added, as at `382c87f`.
- Dependency check: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed. Elaboration of `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` exits 0 with 19 warnings, all ``declaration uses `sorry` ``.
- Title and description against this head: the description's account of this folder ("stabilizers of lattices, §1.5a; … ") is what the head adds; the change since `382c87f` alters nothing it describes.

Overlap check: read OrbitMeasuresOnAdelicGroups, ReductiveGroupsPartII and GlobalFields, as at `382c87f`; the change touches no owned object, and the owners stand as in the previous review (AdelicAlgebraicGroups owns §§1.5a, 2.6, 3.4a, 4.2a, 4.5a, of which OrbitMeasuresOnAdelicGroups and HermitianFormsAndLattices state corollaries; analytic charts are ReductiveGroupsPartII RG2.0; nothing shared with GlobalFields). No id this README cites is dropped by an open pull request and this pull request drops none. One other open pull request (the one closing the supplier gaps of the automorphic roadmaps) changes this README: merged at the common base the two heads conflict in one place, the end of Layer 2, where this head appends §2.6 and that one §§2.8–2.9; the ids do not clash, both additions are kept, and that pull request's description states the order (this one is rebased on it).

Source independence: changed passages only: 1 passage (the opening paragraph of 1.5a) compared with 1 source (Borel §2.1), none shared, the change being a library name; largest share of the source citations in the lines this pull request adds Oesterlé, 17 of 32, as in the previous review; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: 2.6, 3.4a and 4.1a are the Tamagawa measures and numbers of Weil (1961), Ono (1963) and Oesterlé (1984), with `τ(G_m) = 1` from Tate (1950); 4.2a is the Kneser–Platonov strong approximation theorem as in Rapinchuk (2014); 4.5a is the mass of Gross (1999). Rests on the README's citations and on Oesterlé and Rapinchuk as read.

## Not verifiable

- [Weil], [Tate], [Ono], [Kneser], [Platonov–Rapinchuk], [Platonov–Rapinchuk–Rapinchuk] and [Gross], cited by sections the change does not touch: no text held, as in the previous review.
- The counts the description gives for the whole pull request were not recounted.

## Source issues

- none

## For the human reviewers

- The decision that published theorems live in the general roadmaps was applied: OrbitMeasuresOnAdelicGroups and HermitianFormsAndLattices keep their targets as corollaries of §§1.5a, 2.6, 3.4a, 4.2a, 4.5a here, which state them.
