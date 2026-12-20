# Review of AnnularKhovanovHomology (pull request #3778 at 16e33f4)

**Verdict:** accepted

**Summary.** Accepted: the only change since the previous review is the line `core = true` in `metadata.toml`, which is right for a roadmap in low-dimensional topology (topic `math.GT`), and no finding remains. There is one small correction (the description still calls three suppliers open pull requests that are now on main) and one format note carried over, neither blocking. One question to the author is carried over, and one fact about preprint sources is left to the human reviewers.

## C01 — The description names as open pull requests three suppliers that are on main

The description's last sentence of its second paragraph says "EquivariantGlNLinkHomology (open PR 3924 …), the TwoKacMoodyAlgebras roadmap (open PR 4043 …), KnottedSurfaceMovies (open PR 3921 …)". All three folders are on the main branch now (`TauCetiRoadmap/EquivariantGlNLinkHomology`, `TauCetiRoadmap/TwoKacMoodyAlgebras`, `TauCetiRoadmap/KnottedSurfaceMovies`), and the description's own task list ticks them, so a reader of the prose expects three more pull requests to wait for than there are. The text that would be right: name these three as roadmaps on main, and keep "open PR" for GlNLinkHomologyFunctoriality (3771), LocalizationOfDGCategories (3788) and KhovanovArcAlgebras (3776) only.

## N01 — The route of §2.2 uses the fundamental group of a cylinder complement with its ends glued, and the `*Needs:*` line names no gluing theorem

Carried over unchanged from the previous review: that `F_m` injects into the group of the closure's complement with quotient `ℤ` is a van Kampen (or covering) statement for the glued cylinder; GeometricTopology §4.2.8 gives the complement of the braid in the cylinder only. The line could name Tau Ceti's van Kampen theorem (`TauCeti/AlgebraicTopology/FundamentalGroupoid/Pushout.lean`) beside Mathlib `FundamentalGroup`.

## Questions for the author

- §5.7 states the annular evaluation over every field of characteristic zero and cites Queffelec–Rose, Proposition 5.1, and Queffelec–Rose–Sartori, Theorem 3.2, both of which work over `ℂ`. Was the proof read for the constants it inverts, so that it runs over `ℚ`? The passage is unchanged at this head, and the proof of Proposition 5.1 was not gone through step by step, so the wider statement is neither confirmed nor refuted.

## Previous findings

- (The previous report, of `c920090`, had no finding R01, R02, …: it was an acceptance.)
- N01 (format note) — not repaired: the `*Needs:*` line of §2.2 is unchanged; written again above as N01, not blocking.
- Question on §5.7 — open: the passage is unchanged; carried above.

## Verified sound

| Statement | Instances | README / Lean side | Computed | Result |
|---|---|---|---|---|
| `metadata.toml`: `core = true` | topic `math.GT`; what the roadmap builds | core | link homology of annular links: topology, a core field; KhovanovHomology on main has the same two lines | correct |
| `fullTwist`, `appendFullTwists` (cited by §7.2, Convention 6) | `m = 0, 1, 2`; `k = 0` | `Δ²_m = (σ₁ ⋯ σ_(m−1))^m`; `β Δ²^0 = β` | `m = 0`: `[]`; `m = 1`: `replicate 1 [] ` flattened `= []`; `m = 2`: `[σ₁, σ₁]`, length `m(m−1) = 2`; `k = 0`: `β ++ [] = β` | agree |
| `khovanovBracket_homology_appendFullTwists_stable` | `m ≤ 1` | isomorphism for `k ≥ K` | `fullTwist m = []`, both sides the same word, `K = 0`, identity isomorphism: true and degenerate only there | sound |

The rows of the untouched statements stand as in the previous review, of `c920090`.

- Source locators checked against the text this round: 0 (the change touches no statement and no locator).
- Venues checked for the scope line: 4, from the arXiv records' journal references (Asaeda–Przytycki–Sikora; Roberts; Grigsby–Licata–Wehrli; Auroux–Grigsby–Wehrli).
- Library declarations opened at the pin: none new; `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 20 section citations reopened, all found: GlNLinkHomologyFunctoriality §§0.3, 1.1, 1.3, 2.1, 3.1, 7.6, 7.7 and KhovanovArcAlgebras §§2.4, 5.1, 5.4, 6.1, 6.4, 7.1 (open heads); EquivariantGlNLinkHomology §§2.2, 2.3, 3.1 and TwoKacMoodyAlgebras §§0.7, 5.1, 5.2 (main).
- Dependency check: `depcheck: 51 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings only (lines 60 and 78); the four signatures are as before.
- No file changed outside the folder; since `c920090` the folder changed by the one line of `metadata.toml`.
- The pull request's title and description were read against this head: one stale sentence (C01); nothing else contradicted.

Overlap check: read GlNLinkHomologyFunctoriality, EquivariantGlNLinkHomology, KnottedSurfaceMovies, TwoKacMoodyAlgebras, KhovanovArcAlgebras, KhovanovHomology as in the previous review; the change adds no object, so nothing new is shared; owners as in the previous review.

Source independence: changed passages only; the change is one line of metadata, so 0 passages compared with 0 sources; largest share Queffelec–Rose, 10 of the 52 locators counted earlier; no layer added, removed or reordered, so the contents were not compared again (independent in the earlier review).

Research link: Layers 3–5 state the annular theories of Asaeda–Przytycki–Sikora (2004), Roberts (2013), Grigsby–Licata–Wehrli (2018), Queffelec–Rose (2018), Auroux–Grigsby–Wehrli (2015) and the derived traces of Gorsky–Hogancamp–Wedrich (2022); Layer 7 is Rozansky (2010 preprint) and Willis (2021). Rests on the README's references and the sources read.

Scope: mainstream mathematics — low-dimensional topology; headlines in Asaeda–Przytycki–Sikora, Algebr. Geom. Topol. 4 (2004); Roberts, Geom. Topol. 17 (2013); Grigsby–Licata–Wehrli, Compos. Math. 154 (2018); Auroux–Grigsby–Wehrli, Trans. AMS 367 (2015), verified from arXiv journal references; Queffelec–Rose, Willis as the README gives. No cited author is the pull request's.

## Not verifiable

- The section check could not be run in this checkout (it lacks the script); the worker's run of it was read instead (below).
- The venues of Queffelec–Rose (Trans. Amer. Math. Soc. 370), Willis (Michigan Math. J. 70) and Gorsky–Hogancamp–Wedrich (IMRN) are as the README gives them; their arXiv records carry no journal reference.
- Morton (1986) is cited without a locator and has no open copy.
- Whether Queffelec–Rose, Proposition 5.1, holds over every field of characteristic zero (question to the author).
- The seeded sample lies wholly in untouched passages and was not reopened in this incremental re-review.

Automatic checks set aside as false positives: the section check reported the citations of GlNLinkHomologyFunctoriality, KhovanovArcAlgebras, EquivariantGlNLinkHomology and TwoKacMoodyAlgebras as naming no roadmap; the first two are new roadmaps in open pull requests and the last two are on main but absent from this branch's tree, and every cited section exists there under its number.

## Source issues

- none

## For the human reviewers

- Two sources carry no journal reference in the README: Queffelec–Rose–Sartori (arXiv:1802.04131), on which §§5.7–5.8 rest for the route through current algebras, and Rozansky (arXiv:1011.1958), the source of §§7.1 and 7.3.
