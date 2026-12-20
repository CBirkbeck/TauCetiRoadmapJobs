# Review of EquivariantGlNLinkHomology (pull request #7172 at d6e3754)
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `e2a5444`, together with the pull request's title and description. The change rewrites the reason of the triply graded homology item of "Outside this roadmap, with the reason", as the previous review's small correction asked; the new clause was checked against SoergelBimodules' Layer 6 and its "Outside the roadmap" list at this head, against Lewark's Theorems 1–3 as read in the previous round, and against the roadmaps on main that state matrix factorizations. Accepted with no findings, one small correction and one format note, neither blocking: the clause does not say that StablePeriodicCurved owns the ungraded matrix factorizations, and the Downstream consumers list still lacks SoergelBimodules. The title and description agree with the head. Nothing is left for a human to decide.

## C01 — "No roadmap owns graded matrix factorizations" is true only with the stress on "graded", and the item does not say which roadmap owns the ungraded theory

A reader who searches the repository for an owner of matrix factorizations finds one, and cannot tell from the item (README lines 971–975) why it does not serve. StablePeriodicCurved, on main, has "Layer 7: matrix factorizations": for a commutative ring `S` and `w ∈ S`, finite projective pairs `P₀ → P₁ → P₀` with both composites `w`, their `ℤ/2`-graded Hom complexes, tensor products with summed potentials, cones and the triangulated homotopy category `HMF(S, w)` (its §7.1). Nothing in that layer carries an internal `ℤ`-grading with a homogeneous potential, which is what the Khovanov–Rozansky complexes and their `q`- and `a`-gradings need, so the clause is true as written; the same wording stands in SoergelBimodules' "Outside the roadmap" item, which this one points to.

The smallest repair names the boundary, for example: "…since StablePeriodicCurved Layer 7 owns matrix factorizations of an ungraded potential only, and no roadmap owns internally graded ones; Lewark's results, …".

## N01 — Downstream consumers does not list SoergelBimodules, which this pull request makes a consumer of §1.5

Carried from the previous review. SoergelBimodules cites §1.5 (Gaussian elimination) in its Layers 3, 4 and 6 and under "From the EquivariantGlNLinkHomology roadmap", while the Downstream consumers list (from README line 1004) names only EquivariantKhovanovHomology and GlNLinkHomologyFunctoriality among its first entries and has no entry for SoergelBimodules. One bullet would complete the record, for example: "The SoergelBimodules roadmap consumes §1.5 (Gaussian elimination) for the homotopy equivalences of its Layers 3, 4 and 6."

## Previous findings

The previous review, of `e2a5444`, had no findings (no R01). Its two other remarks:

- C01 (the reason covered only the Soergel-bimodule construction) — repaired: "the Khovanov–Rozansky matrix factorization definition and Rasmussen's spectral sequences … are outside that roadmap as well (its Scope and ownership) … Lewark's results, which are proved with [them], are not targets here." The repair prompts this report's C01.
- N01 (Downstream consumers lacks SoergelBimodules) — not repaired: the list is unchanged; raised again above as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Changed clause: triply graded homology from Soergel bimodules is SoergelBimodules Layer 6 | its heading at this head; unknot as closure of `1 ∈ B_1` (its §§6.1, 6.2) | "Layer 6: triply graded link homology (SB6)"; `HH⁰ = k[x]`: `1/(1−q²)`; `HH¹`: `q⁻²a/(1−q²)`; sum `(1+q⁻²a)/(1−q²)` | Layer 6 exists and computes `HHH` | none |
| Changed clause: KR definition and Rasmussen's sequences "outside that roadmap as well (its Scope and ownership)" | SoergelBimodules "Outside the roadmap", item on matrix factorizations | lists matrix factorizations, the KR definition, its comparison with Layer 6 (Krasner), Rasmussen's sequences to `sl(N)`; reason: graded matrix factorizations unowned | pointer and reason agree with the cited text | none |
| Changed clause: "no roadmap owns graded matrix factorizations" | search of main and the open heads; StablePeriodicCurved §7.1; test potential `w = x^{N+1}` on `k[x]`, `deg x = 2` | StablePeriodicCurved: pairs with `d₁d₀ = d₀d₁ = w` over any `(S, w)`, `ℤ/2`-graded Homs, no internal grading; KR needs `w` homogeneous of degree `2N+2` and graded maps | true for graded; ungraded theory has an owner the item omits | C01 |
| Changed clause: Lewark's results "proved with Khovanov–Rozansky's matrix factorization complexes and Rasmussen's spectral sequences" | Lewark Theorems 1–3 (pp. 1–3), as read in the previous round | Thm 2 filters KR's `C_N(D)`; Thm 3 from Thm 2, Rasmussen's and Lee–Gornik sequences; Thm 1 from pretzel computations via Thm 3 | supported | none |
| No supply edge to the new roadmap | this README names SoergelBimodules only at line 970; SoergelBimodules cites §1.5 here | depcheck: 52 roadmaps, 182 edges, 0 problems | no cycle, no upward edge | none |

Rows for untouched statements stand as in the previous review, of `e2a5444`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Outside this roadmap, triply graded item (lines 968–975) | SoergelBimodules Layer 6 | yes, at this head | yes: `HHH` of braids, invariance, Euler characteristic, normalization | ownership pointer, not a *Needs:* item |
| same | SoergelBimodules "Scope and ownership" | yes, at this head ("Outside the roadmap", matrix factorizations item) | yes: excludes the KR definition and Rasmussen's sequences, for want of an owner of graded matrix factorizations | ownership pointer |

- Change set since `e2a5444`: one item's reason rewritten (5 lines added, 1 removed); no heading, layer, item, Check or Lean declaration added, removed or renumbered; `Suggested.lean` unchanged.
- Cross-roadmap citations resolved: 2 (SoergelBimodules Layer 6 and its Scope and ownership, at this head); 1 further roadmap opened on main for the ownership claim (StablePeriodicCurved Layer 7).
- Source locators: none new in the diff; Lewark's Theorems 1–3 were read in the previous round and the clause was compared with those notes.
- Dependency check: `depcheck: 52 roadmaps, 182 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: rerun, every count zero except the outside-folder one (set aside below); the bare `import Mathlib` note is not a remark.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 48, 80) and nothing else.
- Pull request text: the title names the new SoergelBimodules roadmap; the description's sentence on this folder ("It also adjusts the triply graded homology bullet in the EquivariantGlNLinkHomology roadmap's "Outside" list to point here") states that this roadmap is revised, in one item, and matches the head; no heading, declaration or supplier of this folder is added or removed, so nothing is left unstated. No remark.
- Seeded sample and downstream-use check: the sampled sections lie in untouched text and the change alters no target; not reopened.

Overlap check: read GlNLinkHomologyFunctoriality, EquivariantKhovanovHomology, AnnularKhovanovHomology (open), Foams, TwoKacMoodyAlgebras and StablePeriodicCurved (main); nothing shared. Triply graded homology from Soergel bimodules: SoergelBimodules Layer 6; ungraded matrix factorizations: StablePeriodicCurved Layer 7; neither is stated here. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only. 1 passage compared (the rewritten clause) with 1 source (Lewark, arXiv:1310.3100v3) and with SoergelBimodules' scope text; none shared beyond the standard names. Largest share of locators unchanged (Ehrig–Tubbenhauer–Wedrich); no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 5–7 state the deformation and filtration results of Gornik (2004), Lobb (2009), Wu (2009), Rose–Wedrich (2016) and Lewark–Lobb (2016, 2019), which feed the `sl(N)` slice-genus bounds and slice-torus invariants (Lewark 2014); Layers 1–3 are the complexes of Ehrig–Tubbenhauer–Wedrich (2018). Rests on the README and its sources.

Scope: mainstream mathematics — headline targets carried by Ehrig–Tubbenhauer–Wedrich, Proc. London Math. Soc. 117 (2018); Rose–Wedrich, Geom. Topol. 20 (2016); Lewark–Lobb, Proc. London Math. Soc. 112 (2016), venues read from the arXiv journal references; no cited author is the pull request's author; the change adds no target or source.

## Not verifiable

- Khovanov–Rozansky, *Matrix factorizations and link homology II* (Geom. Topol. 12, 2008) and Rasmussen's paper on the spectral sequences: not opened; the changed clause gives no locator in either and names them only to place them outside the roadmap.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review other than supplier additions, run by hand on this folder alone, reports the three files of the SoergelBimodules folder (README, Lean file, metadata); that folder is this pull request's own new roadmap with a review of its own, and the worker's run, which counts it so, passed.

## Source issues

- none

## For the human reviewers

- none
