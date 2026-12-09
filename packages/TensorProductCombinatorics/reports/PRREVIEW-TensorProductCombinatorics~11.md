# Review of TensorProductCombinatorics (pull request #4352 at 22651bd)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `2279c5e` (the new head only merges `main`), so this round read the pull request's title and description against the folder's change and reran the checks. The title and description agree with the head: the change to this roadmap is the pure rename of "moment map" to "momentum map" they describe, with both reworded headings keeping their old anchors and no layer, item, id or Lean declaration removed. Accepted with no finding; one small correction, carried from the previous review and on text the pull request did not write, and no format note. The choice of terminology remains for a human.

## C01 — Untouched text: the last clause of the first Check of 7.2 gives the factor for the generator convention iH as 2π, where the computation gives 1/(2π)

In `TauCetiRoadmap/TensorProductCombinatorics/README.md`, the first Check of §7.2 (lines 1738–1742) ends "the generator convention iH in place of −2πiH would scale the image by 2π and flip it". A reader who uses the Check to tell the two conventions apart gets the wrong size. With the Fubini–Study form of total area 1 and `ι_ξ ω = dμ_ξ`, the generator −2πiH for H = diag(1,0) rotates ℂP¹ with period 1, so its Hamiltonian has range equal to the area, 1, as the Check says. The generator iH is −1/(2π) times that generator, so its Hamiltonian is −1/(2π) times the first: the image is flipped and has length 1/(2π), not 2π. (The stated factor is right only read the other way round: the expectation `Re⟨z,dρ(H)z⟩/⟨z,z⟩` is −2π times the momentum map of the generator iH.) The pull request did not write this clause and it does not block; for a separate change it would read "would scale the image by 1/(2π) and flip it", or say which map is compared with which.

## Previous findings

- none: the previous report, of `2279c5e`, had no finding (R01, …). Its small correction C01 is not repaired (the clause is unchanged: "would scale the image by 2π and flip it") and is written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 7.2: `⟨μ([z]),H⟩ = Re⟨z,dρ(H)z⟩/⟨z,z⟩` (cited by the renamed sentences) | GL₂, λ=(1,0), H=diag(h₁,h₂), z=(1,0), (0,1), (1,1)/√2 | (h₁\|z₁\|²+h₂\|z₂\|²)/\|z\|²: h₁, h₂, (h₁+h₂)/2; μ = zz*/\|z\|² = diag(1,0), diag(0,1), rank one with diagonal (½,½) | holds | none |
| 7.2 Check 1, last clause: convention iH | iH = −(1/(2π))·(−2πiH), H=diag(1,0) | period-1 circle on area 1: Hamiltonian range 1; for iH: −(1/(2π))·(first), length 1/(2π), flipped; text says 2π | factor inverted | C01 (untouched text) |
| Old heading anchors of 7.2 and 7.3 | slug of each former heading | `72-flag-orbits-moment-maps-and-the-segre-comparison`, `73-the-invariant-to-moment-zero-bridge`: equal to the two kept anchor lines | holds | none |

The rows of the previous review, of `2279c5e`, for the untouched statements stand as written there.

- Change since `2279c5e`: 0 lines in the folder (the head merges `main`); the folder's change against `main` is 36 lines (20 insertions, 16 deletions), every one a "moment" → "momentum" replacement or one of the two anchor lines with its blank line.
- Pull request text against the head, sentence by sentence: the title; the list of 13 roadmaps beside the SymplecticGeometry family (it equals the folders the change touches; no completed roadmap is changed); the kept anchors; "Only comments change in the Suggested.lean files" (this folder: one word of the module docstring; the two other changed Lean files: docstrings and section comments only); the cited title of ConvexityToric Layer 2, "Morse–Bott and momentum map topology", present at this head; Lean identifiers unchanged (0 declarations removed, added or restated); the stated order relative to the conflicting open pull requests (they go first, this one merges `main` and reapplies). None contradicted, no change of the folder left unstated.
- Source locators checked: 0 new (no changed passage since `2279c5e`; none of the seeded sample falls in a changed passage of this round).
- Library declarations opened: 0 (no Lean statement changed).
- Cross-roadmap citations resolved at this head: HamiltonianReduction R1 ("smooth actions, momentum maps and equivariance"), R1.3, R2 and R2.2 under their ids; ConvexityToric T3; HamiltonianReduction's consumer line for this roadmap. No roadmap in the tree links to either old anchor.
- Record: 9 layers at the merge base, 9 at the head; none removed, retitled or added; ids 7.2 and 7.3 keep their subjects.
- Dependency check: `depcheck: 34 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 22 `sorry` warnings, no error, no other warning. Changes outside the folder: all in the other roadmap folders this pull request owns and the SymplecticGeometry index files; none elsewhere. The other open pull requests that conflict with this one do so in GaugeQuiltFieldTheory and GeometricQuantization only, not in this folder, and the description states the order.

Overlap check: read ClassicalGroups, SchubertGeometry, KacMoody; nothing shared (the rename moves no object).

Source independence: changed passages only; none changed since `2279c5e`, so 0 passages compared in this round (the previous review compared 6 passages with 1 source, KTW II §8, none shared); largest share of mentions Henriques–Kamnitzer, about 24 of roughly 90; contents not compared, since the change adds, removes and reorders no layer.

Research link: The roadmap builds the hive, honeycomb and puzzle models behind the saturation theorem (Knutson–Tao 1999), the facets of the Horn cone and Fulton's multiplicity-one conjecture (Knutson–Tao–Woodward 2004) and the octahedron-recurrence commutor (Henriques–Kamnitzer 2006); from the README's summary and references, and KTW II §8 as read.

## Not verifiable

- none

Automatic checks set aside as false positives: the two `<a id=…>` lines before the headings of 7.2 and 7.3 were reported as leftover markup, but they are the old anchors of the two reworded headings, kept so that links to the former headings still land; and the files changed in other roadmap folders were reported as changes outside this roadmap, but they are the same rename in the other roadmaps this pull request covers, each reviewed on its own.

## Source issues

- none

## For the human reviewers

- Terminology: the pull request replaces "moment map" by "momentum map" tree-wide while the Lean names (`IsMomentMap` and others) and the cited source (KTW II §8, "moment map") keep the old word; whether the project adopts the new term is a human decision.
