# Review of GlNLinkHomologyFunctoriality (pull request #3771 at 2d80dcc)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 7 lines changed since `61da72d` finds both edits correct. §4.2 now says that the ladder term `k` sits in cochain degree `k` at a positive crossing and `−k` at a negative one, and §4.3 now states the Koszul sign exactly (reorderings act trivially when every degree is even and fail once two are odd); these repair the two format notes of the previous review. There are no findings, no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- none: the previous report, of `61da72d`, had no finding (R). Its other remarks:
- N01 — repaired: "contributes the colored web of its ladder term `k = min(a, b) − |A ∩ B|` and nothing else, in cochain degree `k` (`−k` at a negative crossing)".
- N02 — repaired: "Remark 4.11's argument that reorderings act by the identity holds when every such degree is even, and fails as soon as two are odd."

## Verified sound

| Statement | Instances tried | Values computed (README / supplier, source or recomputation) | Result | Change |
| --- | --- | --- | --- | --- |
| 4.2: a positive crossing colored `A`, `B` contributes the ladder term `k = min(a, b) − |A ∩ B|` in cochain degree `k`, `−k` at a negative crossing | `a ≥ b` general; favourite coloring; `(1,1)` with `A ≠ B` | ETW Lemma 3.13: summand `t^k`, `k = |B∖A| = b − |A∩B|` (etw 1182–1195); (3-2) puts term `k` in degree `k` (etw 1039–1057). Favourite: `k = 0`; `(1,1)`, `A ≠ B`: `k = 1` | holds; agrees with supplier §2.2 (degree `k`, `−k`) and §5.2 (`±(min − |A∩B|)`) | repaired N01 |
| 4.2 against the first sentence of 4.2 and the Checks of 4.3 | Hopf link, components `{λ₁}`, `{λ₂}`; simple resolution | first sentence: degree `±(min(a,b) − |A∩B|)`; Check: merge–split webs in degree `1` (`k = 1`), simple resolution in degree `0` (`k = 0`) | consistent | none |
| 4.3: in the fork-compatible normalization reorderings act by the identity when every degree `−min(a, b)` is even, and fail once two are odd | degrees `(d₁, d₂)` = (even, even), (odd, even), (odd, odd); positive Hopf link `(1,1)` | Koszul sign `(−1)^(d₁d₂)`: `+1`, `+1`, `−1`; Hopf: `(−1)^((−1)(−1)) = −1`, as the third Check of 4.3 computes | holds; both clauses true, the one-odd case no longer excluded | repaired N02 |
| 4.3: supplier's fork-compatible shift is cochain degree `−min(a, b)` | supplier §3.3 at its open head | supplier: "§2.2 shifted by cochain degree `−min(a, b)`"; simple resolution in degree `0` in §2.2 and `−min(a, b)` there | agrees | none |

The rows for untouched statements stand as in the previous review, of `61da72d`.

- Source locators checked against the text: 3 (Ehrig–Tubbenhauer–Wedrich, Definition 3.3 with display (3-2), Lemma 3.13, Remark 4.11). Of the seeded sample, 4.2 is the changed passage and is checked above; the other sampled targets are untouched.
- Library declarations opened at the pin: none needed; the diff touches no Lean statement and names no library declaration.
- Cross-roadmap citations resolved: EquivariantGlNLinkHomology §§2.2, 3.3 and 5.2 at its open head; found, and the two changed sentences agree with them.
- Dependency check on this head: `depcheck: 44 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; none set aside. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else. No statement changed; the elaborated types of the four declarations are as in the previous review, no binder lost.
- The pull request's title and description agree with this head: the change adds no supplier, removes no section and touches no declaration, and the description says nothing about cochain degrees or reordering signs.
- Overlap check: read EquivariantGlNLinkHomology, EquivariantKhovanovHomology, AnnularKhovanovHomology, KnottedSurfaceMovies, SkeinLasagnaModules (open) and KhovanovHomology, Foams, DiagrammaticCoherence (main); the change moves no ownership. EquivariantGlNLinkHomology owns the crossing complexes, their splitting and the fork-compatible normalization (§§2.2, 5.2, 3.3); this roadmap cites them. Nothing has two owners.

Source independence: changed passages only; 2 passages compared with 1 source (etw), none shared; largest share etw, about 69 of about 124 locators; the diff adds, removes and reorders no layer, so the comparison of contents with etw stands as before: independent.

Research link: Layers 5–6 are Ehrig–Tubbenhauer–Wedrich's functoriality theorem (2018) over ℤ; Layer 8 is Morrison–Walker–Wedrich's sweep-around theorem (2022), the input of skein lasagna modules; Layer 9 is the concordance theory of Lobb (2009, 2012), Lewark (2014), Lewark–Lobb (2016, 2019) and Wu (2011). Rests on the README and the sources read.

## Not verifiable

- The sign with which the comparison isomorphisms of EquivariantGlNLinkHomology §3.3 fail to commute with renumbering (untouched text, carried from the previous reviews): recomputed from the Koszul rule under the reading that they are shift isomorphisms taken in the crossing order.

## Source issues

- **Error** in etw at Definition 3.3, display (3-2), printed page 19: the source says the term `k` of the positive crossing complex carries the quantum shift `q^(k−x)`, `x = b(N−b)`; it should be `q^(k+x)`, the sign for which a positive `1`-labelled curl has no shift under Definition 2.13; affects a stated result.

## For the human reviewers

- none
