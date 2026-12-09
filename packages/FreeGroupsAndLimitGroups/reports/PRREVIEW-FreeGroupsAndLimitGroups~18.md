# Review of FreeGroupsAndLimitGroups (pull request #2205 at 3165910)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `785b93e`, and a read of the title and description against this head. The four changed passages (§§4.1, 4.2, 6.1 and 11.5) are correct: the seven proposed names that roadmaps on `main` cite are back in their sections, and the arbitrary-rank sentence of §11.5 is supported by the reduction of §11.4c and agrees with §11.6. No finding remains, so the folder is accepted. There are two small corrections, both to the description (no stated order with three further open pull requests whose heads conflict with this one; three Tau Ceti pull requests called open are merged), and two format notes carried from the previous review, none blocking. Two questions of licence are left for the human reviewers.

## C01 — The description states an order with #2221 only, while at least three other open pull requests conflict with this head in this folder

A maintainer who merges by the description does not learn that three more pull requests must be rebased. Merging this head with each open head gives a content conflict in `TauCetiRoadmap/FreeGroupsAndLimitGroups/README.md` for #4172 and #4628 (each changes 6 lines of the README against `main`) and in `TauCetiRoadmap/FreeGroupsAndLimitGroups/Suggested.lean` for #4770 (the pin bump; it changes 3 lines of the file this pull request rewrites). `main` itself has not changed the folder since the merge base `02729e8`, so the conflicts are between the heads. #4186, #4189, #4349, #4355, #4396 and #4629 are reported to conflict in the README in the same way; those six were not opened here.

Text that would be right, after the paragraph "Order with #2221": one sentence such as "#4172, #4628 and the other tree-wide citation and sectioning pull requests also change a few lines of this README, and #4770 changes `Suggested.lean`; whichever merges second is rebased, and this pull request's text is kept for the passages it rewrites" (or the opposite order, if that is intended).

## C02 — The description calls three Tau Ceti pull requests open; all three are merged

Corrections 1, 2, 3 and 4 read "Tau Ceti PR #38211 (open)", "as Tau Ceti PR #38211 does", "Tau Ceti PR #38249 (open)" and "Tau Ceti PR #38230 (open)". Each of the three is closed as merged in `TauCetiProject/TauCeti`. Their declarations are not at this roadmap's pin `2fd255d` (`solutionEquivRemovePair` occurs nowhere in the pinned library), so the README needs no change. Text that would be right: "(merged; later than the pin `2fd255d`)" in the three places.

## N01 — `comm` is declared in `Suggested.lean` and not named in the README

Carried from the previous review: the source commutator `[x, y] = x⁻¹ y⁻¹ x y` is used throughout the README, but the Lean name `comm` appears nowhere in it; one mention in the Conventions would match the two files.

## N02 — A doubled phrase in the source line of §2.10

Carried from the previous review: "finitely generated subgroups of free groups have finitely generated intersections, finitely generated." (line 496); the last two words are left over.

## Previous findings

The previous review, of `785b93e`, had no finding (no R-numbered point); its small corrections and format notes are accounted for here.

- C01 — repaired: §4.1 "Define `GraphOfGroups.Hom`, the morphisms of graphs of groups listed below"; §4.2 defines `GraphOfGroups.π₁`, `GraphOfGroups.π₁Equiv`, `GraphOfGroups.vertexHom`; §6.1 names `SurfaceGroup.peripheral`, `SurfaceGroup.lift`, `SurfaceGroup.abelianization`. Each matches a bullet of its section.
- C02 — repaired: the shared-centralizer sentence is gone; "four `Nonempty (A ≃* B)` statements"; `coordGroup_iso_iff_wordMap_iso` is in the stated list ("13 theorems"); the rewritten overview and the moved sections are announced.
- C03 — repaired: §11.5, "Over a nonabelian free group of arbitrary rank the same conclusion follows by the finite-rank reduction of §11.4c; it is the one-level case of §11.6."
- N01 — not repaired: written again above as N01.
- N02 — not repaired: written again above as N02.
- The question on the order with the other conflicting pull requests is now C01: three of the nine conflicts were confirmed at the heads.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §11.5, arbitrary-rank sentence (changed) | `F=F(a_i, i∈ℕ)`, `S=[x₁,y₁][x₂,y₂]`, `T: z=x₁y₁a₇`, `W: [z,a₉]≠1`; `F₀=⟨a₁,a₂,a₇,a₉⟩` | Retraction `F→F₀` keeps `T`; lift `z=x₁y₁a₇` in `(F₀)_{R(S)}`; `F_{R(S)}=(F₀)_{R(S)}∗F(rest)`, a free factor, so `[z,a₉]≠1` survives. | True; §11.4c paragraph 2 supplies each step | none |
| §11.5 against §11.6 (one-level case) | NTQ system with `n=1`, `G₂=F`; empty tower | §11.6 with one regular level over arbitrary `F`: same hypothesis and conclusion as the new sentence; a finite system is one equation by §7.9. | Consistent | none |
| §11.5 against Lean `hasCompleteLift_*` | `r=2`; `r=0,1` | Lean: `F(Fin r)`, `2 ≤ r`; README main statement: finite rank, nonabelian. `r≤1` excluded on both sides. | Same generality; the arbitrary-rank form is prose only | none |
| §4.2 `vertexHom`, `π₁Equiv` (changed sentence) | one vertex, no edges; loop `ℤ`, `α=id`, `ω=×2` | `A_v →* π₁` is the identity, `π₁=G`. Loop: `π₁(𝔸,T)=⟨a,t∣ta²t⁻¹=a⟩`, `e↦t`. | Names match the bullets they point at | none |
| §6.1 `SurfaceGroup.abelianization` (changed sentence) | `S⁺(1,0)`, `S⁻(1,0)`, `S⁻(2,0)`, `S⁺(0,3)` | `ℤ²`; `ℤ/2`; `ℤ×ℤ/2`; `χ=−1`, free abelian of rank `1−χ=2`. | Bullet true in each case | none |
| §4.1 `GraphOfGroups.Hom` (changed sentence) | identity morphism; amalgam segment | Graph identity, identity homomorphisms, trivial twisting elements; composition associative as the bullet states. | Name matches the "Morphisms" bullet | none |
| §11.4c (sampled; cited by the change) | Claim 9 bound; Theorem 9 | IFT Claim 9, p. 120: `L ≥ Kr₀ + κ(Π)4K`, `r₀ ≥ 2`; README: `L≥Kr₀+4Kκ_max`. Theorem 9 at p. 67. | Locators and bound agree | none |

The rows for every untouched statement stand as in the previous review, of `785b93e`.

- Source locators checked against the text: 3 (IFT Theorem 9, p. 67, IFT line 3133; Claim 9, p. 120, IFT line 5868; Proposition 8, p. 121, IFT line 5886).
- Library at the pin: `solutionEquivRemovePair` searched in the pinned Tau Ceti, absent; no declaration changed.
- Cross-roadmap citations resolved: the seven names against the citing passages of GraphsOfSpaces, MappingClassGroupsAndCanonicalRepresentations and SurfaceGroupCharacterVarieties on `main`; `OrientableSurfaceGroup` and `isFreeGroup_orientable` are cited by MappingClassGroupsAndCanonicalRepresentations as the description says.
- Description against the base: 4 `Nonempty` isomorphism statements in the base Lean file; ClassifyingSpaces 5 mentions at the base, 0 at the head; "Target 2.1" 0 at the base, 4 at the head; 13 theorems at the head; module docstring names §§7.8, 7.11, 10.2, 10.7 and 11.6 as not statable, as described.
- Conflicts: merges of this head with #2221, #4172, #4628 (README) and #4770 (`Suggested.lean`) each give a content conflict; `main` has no commit in the folder since `02729e8`.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder.
- Elaboration of `Suggested.lean`: exit 0, 13 warnings, each "declaration uses `sorry`"; the file is unchanged since `785b93e`, so the one-tactic probe and the signature comparison of that review stand.

Overlap check: read GraphsOfSpaces, RandomGraphs, SequentCalculusAndCutElimination (on main) and GraphConnectivityAndFlows; SurfaceTopology is not cited. Graphs of groups and Bass–Serre trees: owned here (Layer 4), cited by GraphsOfSpaces; multigraph walks and forests: GraphConnectivityAndFlows, cited here; the first-order language of groups: owned here (§3.1), cited by RandomGraphs. Nothing has two owners. No id is dropped in either direction.

Source independence: changed passages only; 4 passages compared with 1 source (IFT §7.4 and Theorem 9), none shared; largest share IFT, 59 of 293 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7, 10 and 11 state Makanin's decidability theorems (1982, 1984), Merzljakov's theorem, finite Makanin–Razborov diagrams (Kharlampovich–Myasnikov 2005; Sela 2001) and the implicit function theorem of Kharlampovich–Myasnikov (2005), the prerequisites of their solution of Tarski's problem (2006); README references and IFT §§1–2.

## Not verifiable

- The conflicts reported for #4186, #4189, #4349, #4355, #4396 and #4629: their heads were not opened in this review.
- ALG, VAR-I, VAR-II, SUBGROUPS, MRS-REGULAR, TREES, HATCHER, SURFACES, MAK, MAK82, SELA-I, KM06, CHISWELL, INFINITE-WORDS: not read, as in the previous review; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- Licence: the reference [DIESTEL] links a copy of Diestel's *Graph Theory* on another mathematician's university page (`README.md`, References; the same link is on `main`). Whether to link the author's own free edition instead is yours to decide.
- Licence: ALG, VAR-I, VAR-II, SUBGROUPS and MRS-REGULAR are linked as author copies on a `web.stevens.edu` path that the sources service did not classify as an author's page; their texts were not read in this review.
