# Review of AnnularKhovanovHomology (pull request #3778 at ee40d5b)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review of this head, and this round read the pull request's title and description, as they now stand, against the head. The description now names EquivariantGlNLinkHomology, TwoKacMoodyAlgebras and KnottedSurfaceMovies as roadmaps on main, which repairs the earlier remark, and no sentence of it is contradicted by the head. No finding remains. One small correction (wording in §5.7) and one format note (§2.2) are carried over, neither blocking; one fact about preprint sources is left to the human reviewers.

## C01 — "invert no scalar" and "explicit isomorphisms" say more than the two sources show, and the paragraph does not need them

Carried over; the text is unchanged. In the paragraph of §5.7 that justifies the annular evaluation over every field of characteristic zero (line 1056): "Those proofs are over `ℂ` but invert no scalar: they use only explicit isomorphisms `X ≅ Y` in `NFoam`". Queffelec–Rose obtain their isomorphisms (5.6) and (5.7) by asserting that the categorical analogue of the decategorified relation holds; they write down no foams, so whether a scalar is inverted inside them cannot be read off, and a reader who looks for the explicit maps finds none. The descent that follows uses only that the isomorphisms exist over `ℂ`, so nothing stated depends on the phrase. Text that would be right: "Those proofs are over `ℂ`, but use the coefficients only through the existence of isomorphisms `X ≅ Y` in `NFoam` between direct sums of shifted webs (…)".

## N01 — The route of §2.2 uses the fundamental group of a cylinder complement with its ends glued, and the `*Needs:*` line names no gluing theorem

Carried over unchanged (line 368): that `F_m` injects into the group of the closure's complement with quotient `ℤ` is a van Kampen (or covering) statement for the glued cylinder; GeometricTopology §4.2.8 gives the complement of the braid in the cylinder only. The line could name Tau Ceti's van Kampen theorem (`TauCeti/AlgebraicTopology/FundamentalGroupoid/Pushout.lean`) beside Mathlib `FundamentalGroup`.

## Previous findings

- (The previous report, of this same head, had no finding R01, R02, …: it was an acceptance.)
- C01 of that report (§5.7 wording) — not repaired: "Those proofs are over `ℂ` but invert no scalar: they use only explicit isomorphisms"; written again above as C01, not blocking.
- C02 of that report (description) — repaired: the description now reads "EquivariantGlNLinkHomology (on main: …), the TwoKacMoodyAlgebras roadmap (on main: …), KnottedSurfaceMovies (on main: …)", and keeps "open PR" for 3771, 3788 and 3776 only.
- N01 (format note) — not repaired: the `*Needs:*` line of §2.2 is unchanged; written again above, not blocking.

## Verified sound

| Statement | Instances | README / description side | Computed | Result |
|---|---|---|---|---|
| §7.2 and `khovanovBracket_homology_appendFullTwists_stable` (description: "Rozansky's stabilization … for closures of braid words", over commutative rings) | `m = 0, 1, 2`; `k = 0` | `Δ²_m = (σ₁⋯σ_(m−1))^m`; any `CommRing R` | `fullTwist 0 = fullTwist 1 = []`, so the two closures coincide and the isomorphism is the identity; `fullTwist 2 = [σ₁, σ₁]`; `appendFullTwists β 0 = β` | consistent; Lean binder is `[CommRing R]`, as the description says |
| §5.6: Khovanov–Seidel algebra as a quotient of the zigzag algebra of the path on `0, …, m` (description, same clause) | `m = 1`; general `m` | the path with `m` vertices has rank `4m − 2`; `A_m` is a proper quotient of the one on `m + 1` vertices | one vertex: `𝔽₂[x]/(x²)`, rank `2 = 4·1 − 2`; path on `m + 1` vertices: rank `4m + 2`; `A_m`: `(m+1) + 2m + m = 4m + 1`, one less | true |
| Description's supplier list against the tree | six named suppliers with a status | three on main, three open | EquivariantGlNLinkHomology, TwoKacMoodyAlgebras, KnottedSurfaceMovies: folders on main; GlNLinkHomologyFunctoriality, KhovanovArcAlgebras, LocalizationOfDGCategories: open, at their heads | agrees |

The rows of the untouched statements stand as in the previous review, of `ee40d5b`.

- The pull request's text: the title ("add the … roadmap") agrees with a folder that is new to main (1777 lines added, none removed, nothing outside the folder). Each clause of the summary block and of the prose was read against the README overview, §§5.6–5.7, 7.1–7.4, the supplier contracts and the module docstring of `Suggested.lean`: coefficients (every commutative ring; characteristic zero for Schur–Weyl; `ℂ` for annular gl(N) homology; `ℚ` for the Hochschild identification), the even-intersection hypothesis of Layer 7, the invariance up to an overall shift, the two statements and the reason the annular headlines are not statable. No sentence contradicted; no change left unstated.
- Cross-roadmap citations resolved again where the automatic check flagged them: 22 section ids, each carried by exactly one heading (TwoKacMoodyAlgebras §§0.7, 5.1, 5.2, 6.1, 6.2 and EquivariantGlNLinkHomology §§2.2, 2.3, 3.1 on main; GlNLinkHomologyFunctoriality §§0.3, 1.1, 1.3, 2.1, 3.1, 7.6, 7.7, KhovanovArcAlgebras §§2.4, 5.1, 5.4, 6.1, 6.4, 7.1 and LocalizationOfDGCategories §6.1 at their open heads).
- Source locators checked this round: none new (no passage changed; the seeded sample lies in untouched text that the previous reviews read).
- Library declarations opened at the pin: none new; `Suggested.lean` is unchanged, and `fullTwist`, `appendFullTwists` were unfolded by hand for the row above.
- Dependency check: `depcheck: 54 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. The check of citation signs reports 0 problems.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings only (lines 60 and 78).
- No file changed outside the folder; the folder changed by 0 lines since the previous review. `metadata.toml` has `core = true` (topology), as it should.

Overlap check: read GlNLinkHomologyFunctoriality, EquivariantGlNLinkHomology, KnottedSurfaceMovies, TwoKacMoodyAlgebras, KhovanovArcAlgebras, KhovanovHomology as in the previous reviews; no open pull request changes this roadmap or drops an id it cites, the folder is unchanged, so nothing new is shared; owners as in the previous reviews.

Source independence: changed passages only; none changed in the folder, so no passage was compared this round; largest share Queffelec–Rose, as counted in the previous reviews; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 3–5 state the annular theories of Asaeda–Przytycki–Sikora (2004), Roberts (2013), Grigsby–Licata–Wehrli (2018), Queffelec–Rose (2018), Auroux–Grigsby–Wehrli (2015) and the derived traces of Gorsky–Hogancamp–Wedrich (2022); Layer 7 is Rozansky (2010 preprint) and Willis (2021). Rests on the README's references and the sources read.

Scope: mainstream mathematics — low-dimensional topology; headlines in Asaeda–Przytycki–Sikora, Algebr. Geom. Topol. 4 (2004); Roberts, Geom. Topol. 17 (2013); Grigsby–Licata–Wehrli, Compos. Math. 154 (2018); Auroux–Grigsby–Wehrli, Trans. AMS 367 (2015), verified from arXiv journal references; Queffelec–Rose, Willis as the README gives. No cited author is the pull request's.

## Not verifiable

- The section check could not be run in this checkout (it lacks the script); the worker's run of it was read instead (below).
- The venues of Queffelec–Rose (Trans. Amer. Math. Soc. 370), Willis (Michigan Math. J. 70) and Gorsky–Hogancamp–Wedrich (IMRN) are as the README gives them; their arXiv records carry no journal reference.
- Morton (1986) is cited without a locator and has no open copy.
- The generated blocks of the description (the task list and the merge-order paragraph) are outside the check of the text and were not compared with the board.

Automatic checks set aside as false positives: the section check reported the citations of GlNLinkHomologyFunctoriality, KhovanovArcAlgebras, EquivariantGlNLinkHomology and TwoKacMoodyAlgebras as naming no roadmap; the first two are new roadmaps in open pull requests and the last two are on main but absent from this branch's tree, and every cited section exists there under its number.

## Source issues

- none

## For the human reviewers

- Two sources carry no journal reference in the README: Queffelec–Rose–Sartori (arXiv:1802.04131), on which §§5.7–5.8 rest for the route through current algebras, and Rozansky (arXiv:1011.1958), the source of §§7.1 and 7.3.
- The descent from `ℂ` to `ℚ` in §5.7 is the roadmap's own short argument (linear algebra over an infinite field), not a statement of either cited paper; it supports a result those papers state over `ℂ`, and adds no target.
