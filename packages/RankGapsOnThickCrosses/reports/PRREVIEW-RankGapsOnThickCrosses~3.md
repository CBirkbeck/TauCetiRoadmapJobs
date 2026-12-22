# Review of RankGapsOnThickCrosses (pull request #7685 at 0eaa575)
**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the review of `2ce376f`; this round read the pull request's title and description against the head and the repairs made in the three supplier folders, and the roadmap's citations of the repaired supplier sections still hold (the cocycle convention now written out in SchemeAndStackFoundations §2.27 was recomputed against §2.3). One small correction to the description, no format note, and nothing left for a human to decide.

## C01 — The description's account of colliding section numbers omits two open pull requests

A reader who relies on the paragraph “Four other open pull requests append differently titled sections under some of the same ids of SchemeAndStackFoundations” to plan the renumbering misses two collisions that the heads show. DivisorClassesOnSurfacesOverFiniteFields (#8015) also adds a §2.26 at the end of Layer 2 of `TauCetiRoadmap/SchemeAndStackFoundations/README.md` (“Universe invariance of sheaf cohomology”, line 6696 at its head), so five pull requests, not four, share ids with this one there. And TwistedBundlesAndHermitianPencilsPartII (#7915) adds a §1.10 to `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md` (“Powers and composites of relatively very ample line bundles”, line 880 at its head), the id this pull request gives to detection of cohomology on thickenings; the description names #7915 only in the generated merge-order block and says nothing of the shared id.

The text that would be right: “Five other open pull requests …”, with “and DivisorClassesOnSurfacesOverFiniteFields (#8015) adds §2.26 (universe invariance of sheaf cohomology)” in the Layer 2 sentence; and one further sentence: “TwistedBundlesAndHermitianPencilsPartII (#7915) adds a different §1.10 to AlgebraicModuliForArithmeticGeometry; if this pull request merges second, its §1.10 takes the next free id and the citations follow: in RankGapsOnThickCrosses §6.3, Scope and ownership and the supplier contracts, and in AlgebraicModuliForArithmeticGeometry's own lists.”

## Deferred findings

- D01 — stands
- D02 — resolved: AlgebraicModuliForArithmeticGeometry §§1.8 and 1.10 now need SchemeAndStackFoundations §§0.32, 2.6 and 2.28 by section; HeightsRationalPointsAndObstructions §2.30 needs §0.32.

## Previous findings

The previous report has no finding (R); its three small corrections are accounted for here.

- C01 — not repaired: deferred (D01)
- C02 — repaired: “*Needs:* §§1.8 and 1.9; SchemeAndStackFoundations §§0.32 and 2.28.”; §2.30 ends “SchemeAndStackFoundations §0.32.” (deferred as D02, now resolved)
- C03 — repaired: “AlgebraicModuliForArithmeticGeometry's `Suggested.lean` also gains two definitions, five theorem signatures and five imports for §1.8” (counted at this head: 2, 5, 5).

## Verified sound

| statement | instances tried | values computed (README / here) | result | change |
|---|---|---|---|---|
| 2.3 neutral bundles are locally coboundaries, against SchemeAndStackFoundations §2.27 as rewritten | `d₀ = δ¹`, `d₁ = δ⁰`; `g = δ⁰h·(δ¹h)⁻¹`, non-abelian order | charge 1: `δ¹A = δ⁰A·δ²A` = supplier's `d¹g = d⁰g·d²g`; `δ⁰δ⁰h(δ⁰δ¹h)⁻¹·δ²δ⁰h(δ²δ¹h)⁻¹ = δ¹δ⁰h(δ¹δ¹h)⁻¹` by `δʲδⁱ = δⁱδʲ⁻¹` | conventions agree | none |
| 2.7(ii) with HeightsRationalPointsAndObstructions §2.30 as rewritten | `n = 3`, `i = 2`, two-point cover; noetherian `X` | rank `1 → 2`, inertia `ζ²`, and `ζ⁴ = ζ ≠ ζ²`; §2.7 assumes `X` noetherian and uses no base change to a non-noetherian scheme | holds | none |
| 7.2 with SchemeAndStackFoundations §2.29(b), now in any dimension | ℙ², `I_p → O` | `χ(O) − χ(I_p) = 1 = dim H⁰(k(p))`; 7.2 cites (c) by letter and (b) only through the section, a weaker need | holds | none |

The rows for the untouched statements stand as in the previous review, of `2ce376f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | SchemeAndStackFoundations §2.27 | yes | yes | 1-cocycle and coboundary now written out; same convention as §2.3 |
| 2.5, 6.2, 6.3 | SchemeAndStackFoundations §0.32 | yes | yes | the added sentence identifies `ω_f` with §2.20's module; nothing used here changes |
| 7.2 | SchemeAndStackFoundations §2.29 | yes | yes | (b) widened from `dim X ≤ 1` to any dimension |
| 2.7 | HeightsRationalPointsAndObstructions §2.30 | yes | yes | base change now over noetherian `X̃`; not used by §2.7 |
| 6.3 | AlgebraicModuliForArithmeticGeometry §1.10 | yes | yes | only its Needs line changed |
| 2.6, 3.1, 5.1, 6.2 | AlgebraicModuliForArithmeticGeometry §1.8 | yes | yes | only its Needs line changed |

- Incremental re-review: 0 changed lines in the folder since `2ce376f`; the three supplier READMEs changed by 21 insertions and 13 deletions, all read.
- The description's statements checked against the head: the added supplier section ids (SchemeAndStackFoundations §§0.32–0.34, 2.26–2.29; AlgebraicModuliForArithmeticGeometry §§1.8–1.10; HeightsRationalPointsAndObstructions §2.30) all present under those headings; its list of this roadmap's sections that cite the colliding ids (Conventions, §§1.2–1.4, 2.1–2.3, 2.5, 2.7, 2.8, 2.10, 3.2, 4.1, 4.2, 5.1, 5.2, 6.2, 6.3, 7.2) equals the list computed from the README; the summary block's end goal and chain equal the README's Summary; the titles it gives for the sections of #4629, #7690, #7710 and #7673 were read at those heads for the last three.
- Automatic checks: all passed as the worker ran them; the supplier-gap check reported none. Elaboration of `Suggested.lean`: exit 0, no output (the file declares nothing; “sheaf” in the declaration list is a word of the docstring).
- Dependency check: `depcheck: 82 roadmaps, 324 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Changes outside the four folders of the pull request: none. `metadata.toml`: `topic = "math.AG"`, `core = true`.
- Fingerprints: no unit of this folder changes one.
- Filed text: none found.

Overlap check: read RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartII, DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencils and PressureLawsAndTaggedPackets by their supplier additions and the README's ownership paragraphs for them; nothing shared. The only contact is the shared section ids of C01 and D01.

Source independence: changed passages only — the folder has none; the supplier repairs add no source locator and no passage taken from a source. The previous line stands: 20 passages compared across OAI26lib, LIE08 and OAI26TCD, none shared; largest share OAI26lib (every section's Locator paragraph); contents compared: independent.

Research link: the README connects the threshold and supply machinery to the proposed rank gap and surface Tate programme; OAI26TCD §§5.1–5.3 contains its manuscript counterparts. The bridge connects to Lieblich's twisted-sheaf treatment of the period-index problem, Compositio Mathematica 144 (2008), 1–31, verified on the publisher's record.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by…”). Boards, the cochain model, the threshold and regular alphabets are carried by github.com/openai/math (declarations read), which meets the published, personal and importance tests. Field: algebraic geometry. The bridge's twisted modules rest on Lieblich, Compos. Math. 144 (2008), venue verified on the publisher's record. No cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- OAI26lib was not compiled; this round opened no source, since no passage of the folder changed.
- The head of #4629 was not among the checkouts read; its section titles in the description stand as the previous review verified them.

## Source issues

- none

## For the human reviewers

- none
