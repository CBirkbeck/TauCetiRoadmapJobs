# Review of GlNLinkHomologyFunctoriality (pull request #3771 at 61da72d)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 8 lines changed since `e1c6554` finds the three edits correct. §4.2 now names the split specialization `sp_Σ`, which repairs the earlier small correction, and the Conventions and §4.3 now say that the quantum shift of Ehrig–Tubbenhauer–Wedrich's display (3-2) is taken with the sign corrected in EquivariantGlNLinkHomology §2.2; that correction was recomputed on the `1`-labelled curl and holds. There are no findings and no small corrections; two format notes are carried over, neither blocking, and nothing is left for a human to decide.

## N01 — "(negative crossings `−k`)" in §4.2 reads as a ladder term of index `−k`

In §4.2, line 475, the parenthesis follows "the colored web of its ladder term `k = min(a, b) − |A ∩ B|`". The ladder term of a negative crossing is still `k`; only its cochain degree is `−k`. "(in cochain degree `k`; `−k` at a negative crossing)" would say so.

## N02 — "holds only when every such degree is even" in §4.3 is stronger than the Koszul sign

In §4.3, line 513: interchanging factors of degrees `d₁`, `d₂` gives `(−1)^(d₁d₂)`, which is `+1` unless both are odd, so reorderings also act trivially on a diagram with a single odd crossing factor. "holds when every such degree is even, and fails as soon as two are odd" would be exact; the Hopf-link Check is the two-odd case.

## Previous findings

- none: the previous report, of `e1c6554`, had no finding (R). Its other remarks:
- C01 — repaired: "the scalar detection of Ehrig–Tubbenhauer–Wedrich, Lemmas 4.9–4.10 (§5.4), needs only the split specialization `sp_Σ` and a simple resolution on which the maps are nonzero."
- N01 — not repaired: "(negative crossings `−k`)" stands in §4.2; written again above as N01.
- N02 — not repaired: "holds only when every such degree is even" stands in §4.3; written again above as N02.

## Verified sound

| Statement | Instances tried | Values computed (README / supplier, source or recomputation) | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, Crossings row: shifts of ETW Definition 3.3 with the sign of `x` in (3-2) corrected | positive `(1,1)` curl, general `N`; `N = 2` | Source prints `q^(k−x)`, `x = b(N−b)` (etw 1039–1057). Smoothing `q^s`: summands `q^(s+1−N+2i)`, `i<N`; merge–split `q^(s+3−N)…q^(s+N−1)`; survivor `q^(s+1−N)`: zero shift iff `s = +(N−1)` | holds; `−x` gives `q^(2−2N)`, as supplier §2.2 says | none |
| Same row, cochain degrees and "no shift under first Reidemeister curls" | supplier §2.2 at its open head | supplier: positive `(1,1)` is `q^(N−1)` smoothing in degree `0`, `q^N` merge–split in degree `1`; negative in `0`, `−1`; README the same | agrees | none |
| 4.3 "Definition 3.3, as corrected in EquivariantGlNLinkHomology §2.2: … invariant under first Reidemeister moves (their Remark 3.8)" | Remark 3.8; curl above | Remark 3.8 asserts first-move invariance (etw 1115–1118); with `+x` survivor is `q^0`, with printed `−x` it is `q^(2−2N)`; `N = 2`: `q^(−2)` | holds only with the corrected sign, as the README now says | none |
| 2.2 (cites "the shifts of the conventions") | the Conventions row | 2.2 defers to the Conventions row and to supplier §2.2, both with `+x`; no second value stated | consistent | none |
| 4.2 scalar detection needs only `sp_Σ` and a simple resolution | ETW Lemmas 4.9–4.10 against §0.1 | source: distinct-root `Σ`-deformation, scalar read where a map is nonzero (etw 1898–1911); README §0.1 defines exactly `sp_Σ`; "generic" no longer occurs outside Layer 9 | holds | repaired C01 |

The rows for untouched statements stand as in the previous review, of `e1c6554`.

- Source locators checked against the text: 4 (Ehrig–Tubbenhauer–Wedrich, Definitions 2.12, 2.13 and 3.3 with display (3-2), Remark 3.8). Of the seeded sample, 2.2, 4.2 and 4.3 are touched by or depend on the changed passages and are checked above.
- Library declarations opened at the pin: none needed; the diff touches no Lean statement and names no library declaration.
- Cross-roadmap citations resolved: EquivariantGlNLinkHomology §2.2 at its open head, which states the correction of (3-2) and the `(1,1)` generators; found, and the two new clauses agree with it.
- Dependency check on this head: `depcheck: 44 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; none set aside. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else. No statement changed; the elaborated types of the four declarations are as in the previous review, no binder lost.
- The pull request's title and description agree with this head: the change adds no supplier, removes no section and touches no declaration, and the description says nothing about the normalization that the head contradicts.
- Overlap check: read EquivariantGlNLinkHomology, EquivariantKhovanovHomology, AnnularKhovanovHomology, KnottedSurfaceMovies, SkeinLasagnaModules (open) and KhovanovHomology, Foams, DiagrammaticCoherence (main); the change moves no ownership. EquivariantGlNLinkHomology owns the crossing complexes, their shifts and the correction of (3-2) (§2.2); this roadmap cites them. Nothing has two owners.

Source independence: changed passages only; 3 passages compared with 1 source (etw), none shared; largest share etw, about 69 of about 124 locators; the diff adds, removes and reorders no layer, so the comparison of contents with etw stands as before: independent.

Research link: Layers 5–6 are Ehrig–Tubbenhauer–Wedrich's functoriality theorem (2018) over ℤ; Layer 8 is Morrison–Walker–Wedrich's sweep-around theorem (2022), the input of skein lasagna modules; Layer 9 is the concordance theory of Lobb (2009, 2012), Lewark (2014), Lewark–Lobb (2016, 2019) and Wu (2011). Rests on the README and the sources read.

## Not verifiable

- The sign with which the comparison isomorphisms of EquivariantGlNLinkHomology §3.3 fail to commute with renumbering (untouched text, carried from the previous review): recomputed from the Koszul rule under the reading that they are shift isomorphisms taken in the crossing order.

## Source issues

- **Error** in etw at Definition 3.3, display (3-2), printed page 19: the source says the term `k` of the positive crossing complex carries the quantum shift `q^(k−x)`, `x = b(N−b)`; it should be `q^(k+x)`, the sign for which a positive `1`-labelled curl has no shift under Definition 2.13; affects a stated result.

## For the human reviewers

- none
