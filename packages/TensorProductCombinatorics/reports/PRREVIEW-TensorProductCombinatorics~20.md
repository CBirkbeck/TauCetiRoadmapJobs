# Review of TensorProductCombinatorics (pull request #4352 at 36aec1b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 59 lines of this folder that changed since `22651bd`. All of them arrived by merging `main`: two supplier citations in the README now name a layer by its heading ("GroebnerGeometry Layer 2", "ConvexityToric Layer 3") and the generated progress and status files were regenerated; the pull request's own change to the folder is still the pure rename of "moment map" to "momentum map", and the title and description agree with the head. Accepted with no finding; two small corrections, both on text the pull request did not write and both already repaired by another open pull request, and no format note. The choice of terminology remains for a human.

## C01 — Untouched text: the last clause of the first Check of 7.2 gives the factor for the generator convention iH as 2π, where the computation gives 1/(2π)

In `TauCetiRoadmap/TensorProductCombinatorics/README.md`, the first Check of §7.2 (lines 1738–1742) ends "the generator convention iH in place of −2πiH would scale the image by 2π and flip it". With the Fubini–Study form of area 1 and `ι_ξ ω = dμ_ξ`, the generator −2πiH for H = diag(1,0) has period 1 and Hamiltonian range 1; iH is −1/(2π) times it, so its image is flipped and has length 1/(2π). The pull request did not write the clause and it does not block.

The open pull request "Close 11 declared supplier gaps of the representation theory and Lie theory roadmaps" already corrects this clause to "1/(2π)", and its head conflicts with this one in exactly this Check (it edits the clause, the rename edits the next two lines). The description's stated order covers it (the other pull requests go first, this one merges `main` and reapplies the rename), so nothing is asked here except, at that merge, to keep the corrected factor and rename "moment value" in the two lines below it.

## C02 — Five supplier gaps are inherited from main

The README still asks suppliers for five statements it had on `main`: skew Littlewood–Richardson tableaux, standard-tableau evacuation and the stable symmetric-function ring (SchurWeyl), and the diagonal overgroups and their restrictions (ClassicalGroups). The pull request neither wrote nor touched them, and they do not block. The same open pull request named in C01 replaces all five by citations of supplier sections (none of the five tokens remains in this README at its head), so no repair is asked of this rename.

## Previous findings

- none: the previous report, of `22651bd`, had no finding (R01, …). Its small correction C01 is not repaired (the clause is unchanged: "would scale the image by 2π and flip it") and is written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 7.2 (its *Needs:* line changed): `⟨μ([z]),H⟩ = Re⟨z,dρ(H)z⟩/⟨z,z⟩` | GL₂, λ=(1,0), H=diag(h₁,h₂), z=(1,0), (0,1), (1,1)/√2 | (h₁\|z₁\|²+h₂\|z₂\|²)/\|z\|²: h₁, h₂, (h₁+h₂)/2; μ = zz*/\|z\|²: diag(1,0), diag(0,1), diagonal (½,½) | holds | none |
| 7.2 Check 1, last clause: convention iH | iH = −(1/(2π))·(−2πiH), H=diag(1,0) | period-1 circle on area 1: range 1; for iH: length 1/(2π), flipped; text says 2π | factor inverted | C01 (untouched text) |
| 1.5 (its *Needs:* line changed): unimodular hypothesis, negative control [2] | matrix [2], right-hand side b = 0,1,2,3; empty system r = m = 0 | solutions of 2x = b, x ≥ 0: 1, 0, 1, 0 (parity, no polynomial); empty system: 1 point, polynomial 1 | holds as stated | none |
| "GroebnerGeometry Layer 2" = former "G2"; "ConvexityToric Layer 3" = former "T3" | the cited READMEs at this head | GroebnerGeometry: heading "Layer 2: semigroup presentations, normalization and degree", its label table maps G2 to Layer 2; ConvexityToric: "T1–T5 denote these same five layers" | same layers | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `22651bd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | GroebnerGeometry Layer 2 | yes, "Layer 2: semigroup presentations, normalization and degree" | yes: §2.1 exponent map and its image monoid; its consumer list names this roadmap's §1.5 for the exponent monoid and generated lattice | citation reworded on main; the label G2 used elsewhere in the README names the same layer |
| 7.2 | ConvexityToric Layer 3 | yes, "Layer 3: Convexity and matrix examples" | yes: §3.1 nonabelian convexity in a closed positive Weyl chamber and the orbit-projected map | reworded on main; T3 elsewhere in the README is the same layer |
| 7.2 | HamiltonianReduction R1, R2 | yes, "R1: smooth actions, momentum maps and equivariance", "R2: coadjoint orbits and the Kirillov–Kostant–Souriau form" | yes | unchanged since the previous review |
| 7.2 | ComplexKahlerGeometry K7 | yes, "Layer 7: projective, torus, Riemann-surface and Hopf examples (K7)" | yes: Fubini–Study normalisation with integral 1 on a line | unchanged |
| 7.2 | LieGroups Layer 8 | yes, "Layer 8: Borel–Weil, flag manifolds, and Bruhat" | yes | unchanged |
| 7.2 | ClassicalGroups Layer 3 | yes, "Layer 3: maximal torus, weights, and the highest-weight classification" | yes | unchanged |

- Change since `22651bd`: 59 lines, none written by this pull request: 4 in the README (two citations reworded on main) and 55 in the generated PROGRESS.md and STATUS.md. The folder's difference from `main` at this head is still 36 lines (20 insertions, 16 deletions), each a "moment" → "momentum" replacement or one of the two kept anchor lines; no Lean declaration changed.
- Pull request text against the head: title; the 13 roadmaps listed beside the SymplecticGeometry family equal the folders changed; kept anchors of 7.2 and 7.3 present; "Only comments change in the Suggested.lean files" (one word of this module docstring); ConvexityToric Layer 2 title "Morse–Bott and momentum map topology" present; stated order against conflicting pull requests. None contradicted.
- Source locators checked: 0 new (no changed passage carries a source locator; none of the seeded sample falls in a changed passage).
- Library declarations opened: 0 (no Lean statement changed).
- Cross-roadmap citations resolved at this head: 6 (the table above).
- Record: 9 layers at the merge base, 9 at the head; none removed, retitled or added.
- Dependency check: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 22 `sorry` warnings, no error, no other warning. Changes outside the folder against `main`: only the other roadmap folders this pull request owns and the SymplecticGeometry index files.

Overlap check: read ClassicalGroups, SchubertGeometry, KacMoody; nothing shared (the rename and the two reworded citations move no object). One open pull request conflicts with this head in this README, in the first Check of 7.2 (C01); the description states the order.

Source independence: changed passages only; the 4 changed README lines are two citations of other roadmaps and carry no source wording, so 0 passages compared in this round (an earlier review compared 6 passages with 1 source, KTW II §8, none shared); largest share of mentions Henriques–Kamnitzer, about 24 of roughly 90; contents not compared, since the change adds, removes and reorders no layer.

Research link: The roadmap builds the hive, honeycomb and puzzle models behind the saturation theorem (Knutson–Tao 1999), the facets of the Horn cone and Fulton's multiplicity-one conjecture (Knutson–Tao–Woodward 2004) and the octahedron-recurrence commutor (Henriques–Kamnitzer 2006); from the README's summary and references, and KTW II §8 as read.

## Not verifiable

- none

Automatic checks set aside as false positives: the two `<a id=…>` lines before the headings of 7.2 and 7.3 were reported as leftover markup, but they are the old anchors of the two reworded headings, kept so that links to the former headings still land.

## Source issues

- none

## For the human reviewers

- Terminology: the pull request replaces "moment map" by "momentum map" tree-wide while the Lean names (`IsMomentMap` and others) and the cited source (KTW II §8, "moment map") keep the old word; whether the project adopts the new term is a human decision.
