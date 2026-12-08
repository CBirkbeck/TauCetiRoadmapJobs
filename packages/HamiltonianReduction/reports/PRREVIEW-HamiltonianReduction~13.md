# Review of HamiltonianReduction (pull request #4352 at 2279c5e)
Folder: `TauCetiRoadmap/SymplecticGeometry/HamiltonianReduction/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 176 changed lines since `109d9bc`. The change to this folder is a pure rename of the prose term "moment map" to "momentum map" (and "moment-map" to "momentum map") in `README.md`, plus four kept-anchor lines before the four renamed headings; a word-level comparison of the two READMEs shows no other difference, no statement, hypothesis, locator, layer id, Lean identifier or supplier citation changes, and `Suggested.lean` is untouched. Accepted with no finding and no small correction; one format note, not blocking. Whether the project adopts "momentum map" while the library's declarations keep `MomentMap` is left to the human reviewers.

## N01 — After the rename the words "moment map" occur nowhere in the prose, while the cited sources and every library name use them

Cannas da Silva (Definition 22.1), Meinrenken (§7) and Bates–Lerman say "moment map", and the Tau Ceti declarations the README names are `IsMomentMap`, `momentCocycle`, `momentDefect`. A reader who comes from those texts or searches the README for the term finds only identifiers. One clause in Conventions 1 (line 75) would connect them, for example "A momentum map (also called a moment map; Tau Ceti's `SmoothTwoForm.IsMomentMap`) satisfies …". Offered, not required.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Whole diff of `README.md` (92 insertions, 84 deletions) | word-level diff base → head | 76 × moment→momentum, 7 × moment-map→momentum map, 2 × Moment→Momentum, 1 × (moment→(momentum, 4 anchor lines added; nothing else | pure rename | none |
| Conventions 1: momentum map equation `d⟨μ, ξ⟩ = ι_(ξ_M) ω`, Meinrenken's sign (changed lines 75–78) | circle on ℂ, `ξ_M = x∂_y − y∂_x`, `ω = dx ∧ dy` | `ι_(ξ_M) ω = −x dx − y dy = d(−½\|z\|²)`; Meinrenken §7 has `d⟨Φ,ξ⟩ = −ι(ξ_M)ω` with generator `−ξ_M` (`Meinrenken2024` line 2971) | agree | none |
| R1 Examples: circle on ℂ, `μ = −½\|z\|²` (changed line 379) | same computation; stabilizers | `μ(z) = −½\|z\|²` + constant; stabilizer of 0 is S¹, of z ≠ 0 trivial | true | none |
| R1.6 lifted rotations, `⟨μ(q,p), ξ⟩ = p(ξ q)`, n = 3 angular momentum (changed lines 320–322) | `ξ q = ξ × q` | `p · (ξ × q) = ξ · (q × p)` | true; "angular momentum" was not altered by the rename | none |
| R3.0b Checks: shifting, `SO(3)` on `T*ℝ³`, circle on `ℂⁿ` (changed line 1428) | c ≠ 0; `c = −½` | dims 6+2 = 8, 8−3 = 5, 5−3 = 2 = dim Z − dim G_c = 3−1; `μ⁻¹(−½)` unit sphere; `μ⁻¹(½) = ∅` since μ ≤ 0 | true | none |
| R3 opening: group-level momentum map = Cannas da Silva Definition 22.1, pp. 133–134 (changed line 1306) | read at locator | definition starts on printed p. 133, both conditions (`dμ^X = ι_(X#) ω`, Ad*-equivariance) on p. 134 (`CannasDaSilva2001` lines 5357–5374) | locator correct | none |
| Headline: regular reduction dimension `dim M − dim G − dim G_c` (changed line 14 cites it) | `SO(3)` on `T*ℝ³`; abelian G | 6−3−1 = 2; abelian: dim M − 2 dim G (ℂⁿ, S¹: 2n−2 = dim ℂP^(n−1)) | true | none |
| `exists_mem_normalizer_Ad_eq`, `isConnected_stabilizer_coadjointRepresentation` (unchanged) | elaborated types read against README §R2.4–R2.5 | binders `[T2Space G] [CompactSpace G]` (and `[ConnectedSpace G]` for the second) present | unchanged, no lost binder | none |
| Layer record: 7 layers at merge base vs head | ids R1, R1a, R2, R2a, R3, R4, R5 | all 7 ids present; R1 title changes one word, subject unchanged; old anchors kept on R1, R1.3, R2.2, R5.1 | record kept | none |

- Source locators checked against the text: 2 (Cannas da Silva Definition 22.1 pp. 133–134; Meinrenken's momentum map equation in §7).
- Sampled targets: "This roadmap owns", "Already in the library", "Owned elsewhere and consumed here", "Not claimed" read at head; the diff changes three words in them and no claim. The seven "Already in the library" declarations exist at the Tau Ceti pin (`Geometry/Manifold/RegularValue/Level.lean`, `Geometry/Manifold/Instances/Quotient.lean`, `LinearAlgebra/RootSystem/FundamentalDomain.lean`).
- Library declarations opened at the pin: `SmoothTwoForm.IsMomentMap`, `IsEquivariantMomentMap`, `momentCocycle`, `momentDefect`, `translationMomentMap`, `linearMomentMap`, `cotangentMomentMap`, `IsMomentMap.ker_differential`, `IsMomentMap.differential_surjective_iff` (`Geometry/Symplectic/Hamiltonian/MomentMap.lean`, `…/EquivariantMomentMap/Basic.lean`, `Geometry/Symplectic/Cotangent/MomentMap.lean`): every identifier and file path the README names is unchanged by the rename and exists.
- Cross-roadmap citations: no roadmap on main or in this pull request links to the four old heading anchors or quotes the four old heading titles; the family index's lines on this roadmap were renamed consistently.
- Dependency check: `depcheck: 45 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: two `sorry` warnings only. One-tactic probe not rerun: the file is unchanged against the merge base.
- Pull request text: title and description agree with this folder's change (rename only, Lean identifiers and paths unchanged, anchors kept, lines not rewrapped, 42 lines containing the term now exceed 100 columns); the stated order against the open pull requests that conflict (in GeometricQuantization and GaugeQuiltFieldTheory, not in this folder) is given in the description.
- Overlap check: read ConvexityToric, SymplecticGeometry (family index), GeometricQuantization; nothing shared (the change moves no ownership; ConvexityToric and GeometricQuantization cite HamiltonianReduction R1–R3 by id as before).
- Downstream use: not re-run (review of a change; no statement altered).

Source independence: changed passages only; 2 passages compared with 2 sources (CannasDaSilva2001, Meinrenken2024), none shared, the change being a one-word substitution; largest share Meinrenken2024, 11 of 52 source mentions; contents not compared (no layer added, removed or reordered).

Research link: Marsden–Weinstein–Meyer reduction, the Marle–Guillemin–Sternberg normal form, Banyaga's flux sequence (1978), Bott's Morse theory of orbits (1956), Bates–Lerman singular reduction (1997) and Huebschmann's local models of flat-connection moduli (1995–96) over Atiyah–Bott's surface gauge theory; rests on the README's sources and References.

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for HTML anchor tags flagged the four `<a id="…"></a>` lines; each stands directly before a heading whose words this change alters and keeps that heading's old link anchor, which is what a renamed heading is asked to do, whether or not another roadmap links to it today.

## Source issues

- none

## For the human reviewers

- **Terminology.** The prose now says "momentum map" throughout while the Tau Ceti declarations stay `IsMomentMap`, `momentCocycle`, `CotangentBundle.momentMap`; the README's cited sources (Cannas da Silva, Meinrenken, Bates–Lerman) say "moment map", Ortega–Ratiu "momentum map". Which term the project uses is yours to decide.
