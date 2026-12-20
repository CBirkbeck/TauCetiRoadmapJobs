# Review of AnnularKhovanovHomology (pull request #3778 at ee40d5b)

**Verdict:** accepted

**Summary.** Accepted: the only change since the previous review is the paragraph of §5.7 that justifies the annular evaluation over every field of characteristic zero, by descending the web isomorphisms of Queffelec–Rose from `ℂ` to `ℚ`; the argument is correct, its locators are right, and it answers the question the previous review left open. No finding remains. There are two small corrections (one of wording in the new paragraph, one in the description, carried over) and one format note carried over, none blocking; one fact about preprint sources is left to the human reviewers.

## C01 — "invert no scalar" and "explicit isomorphisms" say more than the two sources show, and the paragraph does not need them

In the new paragraph of §5.7 (line 1056): "Those proofs are over `ℂ` but invert no scalar: they use only explicit isomorphisms `X ≅ Y` in `NFoam`". Queffelec–Rose obtain their isomorphisms (5.6) and (5.7) by asserting that the categorical analogue of the decategorified relation holds (after (5.5), and "It follows that the categorical analog of this equation holds as well" before (5.7)); they write down no foams, so whether a scalar is inverted inside them cannot be read off, and a reader who looks for the explicit maps finds none. The descent that follows uses only that the isomorphisms exist over `ℂ`, so nothing stated depends on the phrase. Text that would be right: "Those proofs are over `ℂ`, but use the coefficients only through the existence of isomorphisms `X ≅ Y` in `NFoam` between direct sums of shifted webs (…)".

## C02 — The description names as open pull requests three suppliers that are on main

Carried over; the description is unchanged. Its second paragraph says "EquivariantGlNLinkHomology (open PR 3924 …), the TwoKacMoodyAlgebras roadmap (open PR 4043 …), KnottedSurfaceMovies (open PR 3921 …)". All three folders are on the main branch, and the description's own task list ticks them. Name these three as roadmaps on main, and keep "open PR" for GlNLinkHomologyFunctoriality (3771), LocalizationOfDGCategories (3788) and KhovanovArcAlgebras (3776) only. The description otherwise agrees with this head: the new paragraph changes no statement it describes.

## N01 — The route of §2.2 uses the fundamental group of a cylinder complement with its ends glued, and the `*Needs:*` line names no gluing theorem

Carried over unchanged: that `F_m` injects into the group of the closure's complement with quotient `ℤ` is a van Kampen (or covering) statement for the glued cylinder; GeometricTopology §4.2.8 gives the complement of the braid in the cylinder only. The line could name Tau Ceti's van Kampen theorem (`TauCeti/AlgebraicTopology/FundamentalGroupoid/Pushout.lean`) beside Mathlib `FundamentalGroup`.

## Previous findings

- (The previous report, of `16e33f4`, had no finding R01, R02, …: it was an acceptance.)
- C01 of that report (description) — not repaired: the description is unchanged; written again above as C02, not blocking.
- N01 (format note) — not repaired: the `*Needs:*` line of §2.2 is unchanged; written again above, not blocking.
- Question on §5.7 — answered: "Each such isomorphism descends to `ℚ` … Scalar extension from `ℚ` then runs the algorithm over every `𝕜`", with Foams §2.10 added to the `*Needs:*` line; checked below.

## Verified sound

| Statement | Instances | README side | Computed | Result |
|---|---|---|---|---|
| §5.7: `f : X → Y` invertible iff `g ↦ g∘f` is onto `End(X)` and `g ↦ f∘g` is onto `End(Y)` | matrices: `f = id` on `𝕜²`; `f = diag(1,0)`; `f : 𝕜 → 𝕜²` the inclusion | both surjections ⇔ isomorphism | `id`: both onto. `diag(1,0)`: image of `g ↦ gf` has dimension 2 < 4. Inclusion: first map onto, second has image of dimension 2 < 4 | true |
| §5.7: descent of an isomorphism from `ℂ` to `ℚ` | `1 × 1`: `f = (t)`; general: product of two maximal minors | a rational polynomial nonzero at a complex point is nonzero at a rational one | `t ≠ 0` at `i` and at `1`. Both matrices are linear in `f` with rational structure constants; the product of two minors is nonzero over `ℚ` | true; gives some rational isomorphism, which is all the algorithm uses |
| §5.7: annular evaluation over every field `𝕜` of characteristic zero, `φ(eᵢ) = 0` | `𝕜 = ℚ`, `ℂ`, `ℚ(t)`; `N = 1` | every bounded complex over `AFoam_N` is homotopy equivalent to one over `AFoam_N^∘` | `ℚ ⊂ 𝕜`; isomorphisms extend by scalar change; replacement steps hold in any additive category; termination combinatorial. `N = 1`: all webs are circles | sound |
| Foams §§2.10, 4.1 as cited | graded rank at `e_i = 0` | degree-zero 2-morphism spaces finite-dimensional over `ℚ`, compatible with `ℚ → ℂ` | §2.10: degree-zero morphisms ≃ finite free graded modules, specialised along `Λ_N/(e) ≅ ℤ → R`; §4.1: 2-morphisms are these state spaces; so finite-dimensional at `R = ℚ` | supported |

The rows of the untouched statements stand as in the previous review, of `16e33f4`.

- Source locators checked against the text this round: 5, all found as cited: Queffelec–Rose (5.4), (5.6), (5.7) and the proof of Proposition 5.1 (`QueffelecRose2018` lines 1001, 1069, 1156, 1114–1193); Queffelec–Rose–Sartori (3.6)–(3.8) (`QueffelecRoseSartori2018` lines 682–725), which the authors themselves call Gaussian eliminations (line 1881–1898).
- Cross-roadmap citations resolved for the changed `*Needs:*` line: Foams §§2.10, 4.1, 5.1, 7.3 (main; §2.10 identical on main and in this branch's tree); TwoKacMoodyAlgebras §§5.1, 5.2, 6.2 and EquivariantGlNLinkHomology (main). The list is written with the roadmap's name and `§§`.
- Library declarations opened at the pin: none new; `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 51 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings only (lines 60 and 78).
- No file changed outside the folder; since `16e33f4` the folder changed by 13 lines of `README.md`, all in §5.7.
- The seeded sample lies wholly in untouched passages (§5.7 is not in it) and was not reopened.
- The pull request's title and description were read against this head: one stale sentence (C02); nothing else contradicted.

Overlap check: read GlNLinkHomologyFunctoriality, EquivariantGlNLinkHomology, KnottedSurfaceMovies, TwoKacMoodyAlgebras, KhovanovArcAlgebras, KhovanovHomology as in the previous review; the change adds no object, so nothing new is shared; owners as in the previous review.

Source independence: changed passages only; 1 passage compared with 2 sources (Queffelec–Rose, proof of Proposition 5.1; Queffelec–Rose–Sartori, proof of Theorem 3.2), none shared: the descent argument is in neither; largest share Queffelec–Rose, 10 of the 52 locators counted earlier, now with three more equation locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 3–5 state the annular theories of Asaeda–Przytycki–Sikora (2004), Roberts (2013), Grigsby–Licata–Wehrli (2018), Queffelec–Rose (2018), Auroux–Grigsby–Wehrli (2015) and the derived traces of Gorsky–Hogancamp–Wedrich (2022); Layer 7 is Rozansky (2010 preprint) and Willis (2021). Rests on the README's references and the sources read.

Scope: mainstream mathematics — low-dimensional topology; headlines in Asaeda–Przytycki–Sikora, Algebr. Geom. Topol. 4 (2004); Roberts, Geom. Topol. 17 (2013); Grigsby–Licata–Wehrli, Compos. Math. 154 (2018); Auroux–Grigsby–Wehrli, Trans. AMS 367 (2015), verified from arXiv journal references; Queffelec–Rose, Willis as the README gives. No cited author is the pull request's.

## Not verifiable

- The section check could not be run in this checkout (it lacks the script); the worker's run of it was read instead (below).
- The venues of Queffelec–Rose (Trans. Amer. Math. Soc. 370), Willis (Michigan Math. J. 70) and Gorsky–Hogancamp–Wedrich (IMRN) are as the README gives them; their arXiv records carry no journal reference.
- Morton (1986) is cited without a locator and has no open copy.
- That the category Queffelec–Rose call `nFoam` over `ℂ` is the scalar extension of this roadmap's `NFoam` at `φ(eᵢ) = 0` was taken as in the earlier reviews (Foams §4.1 and its comparison with the literature), not rechecked.

Automatic checks set aside as false positives: the section check reported the citations of GlNLinkHomologyFunctoriality, KhovanovArcAlgebras, EquivariantGlNLinkHomology and TwoKacMoodyAlgebras as naming no roadmap; the first two are new roadmaps in open pull requests and the last two are on main but absent from this branch's tree, and every cited section exists there under its number.

## Source issues

- none

## For the human reviewers

- Two sources carry no journal reference in the README: Queffelec–Rose–Sartori (arXiv:1802.04131), on which §§5.7–5.8 rest for the route through current algebras, and Rozansky (arXiv:1011.1958), the source of §§7.1 and 7.3.
- The descent from `ℂ` to `ℚ` in §5.7 is the roadmap's own short argument (linear algebra over an infinite field), not a statement of either cited paper; it supports a result those papers state over `ℂ`, and adds no target.
