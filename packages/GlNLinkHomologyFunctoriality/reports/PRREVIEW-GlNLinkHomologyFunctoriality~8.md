# Review of GlNLinkHomologyFunctoriality (pull request #3771 at e1c6554)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 30 lines changed since `004b065` (the list of what §4.2 uses from EquivariantGlNLinkHomology §5.2, and the comparison of §4.3 with the fork-compatible normalization of its §3.3, with a new Check) finds the added mathematics correct and in agreement with the supplier and with Ehrig–Tubbenhauer–Wedrich. There are no findings, one small correction and two format notes, none blocking; nothing is left for a human to decide.

## C01 — "The generic specialization" in §4.2 is not a term of this roadmap

In the last sentence of the first paragraph of §4.2 (line 478), the scalar detection "needs only the generic specialization and a simple resolution on which the maps are nonzero". The README defines and uses "the split specialization `sp_Σ`" (§0.1, Layer 4, §5.4) and uses "generic" elsewhere only for Wu's generic deformations in Layer 9, so a reader cannot tell whether a third object is meant. Ehrig–Tubbenhauer–Wedrich's Lemmas 4.9–4.10 use the `Σ`-deformation with distinct roots, which is `sp_Σ` here. Writing "the split specialization `sp_Σ`" would settle it.

## N01 — "(negative crossings `−k`)" in §4.2 reads as a ladder term of index `−k`

In §4.2, line 474, the parenthesis follows "the colored web of its ladder term `k = min(a, b) − |A ∩ B|`". The ladder term of a negative crossing is still `k`; only its cochain degree is `−k`. "(in cochain degree `k`; `−k` at a negative crossing)" would say so.

## N02 — "holds only when every such degree is even" in §4.3 is stronger than the Koszul sign

In §4.3, line 513: interchanging factors of degrees `d₁`, `d₂` gives `(−1)^(d₁d₂)`, which is `+1` unless both are odd, so reorderings also act trivially on a diagram with a single odd crossing factor. "holds when every such degree is even, and fails as soon as two are odd" would be exact; the Hopf-link Check is the two-odd case.

## Previous findings

- none: the previous report, of `004b065`, was an acceptance with no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed (README / supplier, source or recomputation) | Result | Change |
| --- | --- | --- | --- | --- |
| 4.2 crossing calculation, ladder term `k = min(a,b) − |A∩B|` | `(1,1)`, `A = B`; `A ≠ B`; `a ≥ b` general | `A = B`: `k = 0`, smoothing; `A ≠ B`: `k = 1`, merge–split; general `b − |A∩B| = |B∖A|`, supplier §5.2 first nonzero rung `Σ max(0, b_λ − a_λ)` | holds | N01 (wording) |
| 4.2 "only distinct-root statements; §5.3 does not enter" | ETW Lemmas 4.9, 4.10 | Lemma 4.10: scalar read on a subcomplex where a map is nonzero, the simple resolution; Lemma 4.9: scalars computed after specializing (etw 1901–1911) | holds | C01 (term) |
| 4.3 fork-compatible degrees | positive `(a,b)`; `(1,1)` | here simple resolution in degree `0`; supplier §3.3: term `k` in degree `k − min(a,b)`, so `−min(a,b)`; `(1,1)`: `−1` | holds | none |
| 4.3 Remark 4.11 argument | ETW Remark 4.11 | source: reorderings are identities because simple resolutions sit in even degree, namely zero (etw 1916–1922); sign `(−1)^(d₁d₂)` | holds | N02 (wording) |
| 4.3 Check, Hopf link in the two normalizations | positive Hopf link, both components `{λ₁}` | here degrees `0, 0`: `(−1)^0 = +1`; fork-compatible `−1, −1`: `(−1)^1 = −1`; `(s₂⊗s₁)∘τ` vs `τ∘(s₁⊗s₂)` on degree-0 elements: `+1` vs `−1` | holds; agrees with supplier §3.3's third Check | none |
| 5.4 (cited by the change) scalar detection | Lemmas 4.9–4.10, Remark 4.11 | README: equal nonzero maps on simple resolutions after `sp_Σ`; source the same (etw 1898–1915) | holds | none |

The rows for untouched statements stand as in the previous review, of `004b065`.

- Source locators checked against the text: 5 (Ehrig–Tubbenhauer–Wedrich, Lemmas 3.13, 4.9, 4.10, Remarks 3.8, 4.11). Of the seeded sample only §5.4 is cited by the changed passages; checked above.
- Library declarations opened at the pin: none needed; the diff touches no Lean statement and names no new library declaration.
- Cross-roadmap citations resolved: EquivariantGlNLinkHomology §§2.2, 3.3 (fork-compatible normalization, the Conversion item, its third Check), 5.2, 5.3 at its open head; all found, and the new supplier-table row and the *Needs* line of §4.3 agree with them. That roadmap does not consume this one in §3.3, so no cycle arises.
- Dependency check on this head: `depcheck: 44 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; none set aside. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else. No statement changed; the elaborated types of the four declarations are as in the previous review, no binder lost.
- The pull request's title and description agree with this head: the change adds no supplier, removes no section and touches no declaration.
- Overlap check: read EquivariantGlNLinkHomology, EquivariantKhovanovHomology, AnnularKhovanovHomology, KnottedSurfaceMovies, SkeinLasagnaModules (open) and KhovanovHomology, Foams, DiagrammaticCoherence (main); the change moves no ownership. EquivariantGlNLinkHomology owns the fork-compatible normalization and its comparison isomorphism (§3.3); this roadmap cites them and states that it does not use that normalization. Nothing has two owners.

Source independence: changed passages only; 5 passages compared with 1 source (etw), none shared; largest share etw, about 69 of about 124 locators; the diff adds, removes and reorders no layer, so the comparison of contents with etw stands as before: independent.

Research link: Layers 5–6 are Ehrig–Tubbenhauer–Wedrich's functoriality theorem (2018) over ℤ; Layer 8 is Morrison–Walker–Wedrich's sweep-around theorem (2022), the input of skein lasagna modules; Layer 9 is the concordance theory of Lobb (2009, 2012), Lewark (2014), Lewark–Lobb (2016, 2019) and Wu (2011). Rests on the README and the sources read.

## Not verifiable

- The sign with which the comparison isomorphisms of EquivariantGlNLinkHomology §3.3 fail to commute with renumbering was recomputed from the Koszul rule for a tensor product of two shifts; that roadmap fixes the isomorphisms only as "shift isomorphisms of the total complex taken in the crossing order", so the recomputation assumes that reading.

## Source issues

- none

## For the human reviewers

- none
