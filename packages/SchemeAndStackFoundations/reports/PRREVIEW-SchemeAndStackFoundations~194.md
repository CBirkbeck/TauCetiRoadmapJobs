# Review of SchemeAndStackFoundations (pull request #8113 at b23250b)
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `0f6964b`: one sentence in the route of §5.14 that compares its dilatation with that of Mayeux–Richarz–Romagny, and a References entry for that paper. Both are correct: I recomputed the comparison on a regular pair and on the second Check's data against the source's Definition 2.1, and they repair two of the previous small corrections. There are no findings. Accepted with one small correction and two format notes carried from the previous review, none blocking; the pull request's title and description agree with this head for this folder. Nothing is left for a human to decide.

## C01 — §5.14 is also the id that another open pull request gives to a different new section in Layer 5

The DonaldsonThomasTheoryDictionary pull request adds "§5.14 Segre classes of cones and of closed subschemes" after §5.13 of this README, and the two heads still conflict there. The second to merge renumbers its addition and its citations. The description of this pull request says so; if this one is second, the citations to move are those of TwistedBundlesAndHermitianPencilsPartIII (its 21.1, 21.2, 21.4 and 22.4, their Needs and Dependencies lines, and the supplier contracts).

## N01 — Three letters carry two meanings each in §5.14

`a` is the test morphism `Z → X` and the unit of (b); `u` is the test section and the tautological section of (a); `N` is the line bundle `p_X^*L ⊗ p_T^*Δ⁻¹` and the exponent of the first Check. Renaming one of each pair would help.

## N02 — The Downstream consumers list does not record who uses §5.14

Earlier additions are recorded there with their users. One sentence at the end of that list would do the same: TwistedBundlesAndHermitianPencilsPartIII uses §5.14 in its 21.1, 21.2, 21.4 and 22.4.

## Previous findings

The previous review, of `0f6964b`, had no findings; its small corrections and format notes are accounted for here.

- C01 — not repaired: `main` and this head give §5.14 to dilatations, the DonaldsonThomasTheoryDictionary pull request to Segre classes; the description states the renumbering rule. Written again as C01.
- C02 — repaired: "Mayeux–Richarz–Romagny 2023: A. Mayeux, T. Richarz and M. Romagny, *Néron blowups and low-degree cohomological applications*, Algebr. Geom. 10 (2023), 729–753; locators are to https://arxiv.org/abs/2001.03597v4."
- C03 — repaired: "Where the hypothesis of (d) holds on each of its affine opens (`δ, x` a regular pair), (d) identifies `Y` with the dilatation of `P` in `D ×_S T₀` along `P ×_T T₀` … without it the two can differ".
- N01 — not repaired: `a`, `u` and `N` each keep two meanings in §5.14. Written again as N01.
- N02 — not repaired: the Downstream consumers list has no sentence for §5.14. Written again as N02.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| New sentence of §5.14, regular pair | `O = k[t,v]`, `δ = t^N`, `x = v`; source's `I = (δ, x)`, `J = (δ)` | source: `O[I/δ] = k[t, v/t^N] ⊂ O[1/t]`; §5.14(d): `O[u]/(t^N u − v) = k[t,u]`, `u ↦ v/t^N` | agree | none |
| New sentence, centre and divisor | general | `V(δ, x) = (D ×_S T) ∩ (P ×_T T₀) = D ×_S T₀ ⊂ V(δ) = P ×_T T₀`, locally principal: Definition 2.1 applies | well formed | none |
| New sentence, "can differ, as in the second Check, where theirs is `X`" | `x = 0`, `δ = t`, `X = S = T = 𝔸¹`, `P = X` | source: `I = J = (t)`, `O[I/t] = k[t]`, so `X`; §5.14: `Spec k[t,u]/(tu)`, `t·u = 0`, `u ≠ 0` | differ, as stated | none |
| New sentence, hypothesis fails in the second Check | same data | `x = 0` is a zero divisor on `O/δO = k`: not a regular pair | consistent with (d) | none |
| References entry | arXiv:2001.03597v4, first page; Definition 2.1 | v4 of 12 Mar 2020, authors and title as in the entry; Definition 2.1 on printed pp. 3–4 | holds | none |

The rows for the untouched statements stand as in the previous review, of `0f6964b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.14 | no other roadmap | — | — | its Needs line is unchanged and names only Mathlib and Tau Ceti declarations |

- Source locators: 1 read again for the new sentence, Definition 2.1 of MRR20 (lines 130–171: the centre `Z ⊂ D` with `D` locally principal, "dilatation of `X` in `Z` along `D`", the affine blow-up algebra `B[I/b]`); the header of the text confirms arXiv v4. The seeded sample lies in untouched text that the change does not affect.
- Record: 6 insertions and 0 deletions since `0f6964b`; 83 insertions and 0 deletions against the merge base; no layer, section or item removed or retitled; no Lean declaration changed.
- Automatic checks: dependency check `depcheck: 135 roadmaps, 670 edges, 0 problem(s)`; section check `sections: 0 finding(s) against e30fd475c4c3`; no supplier gap; every text scanner at 0. The diff outside the pull request's four folders and its fingerprint record is empty.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits 0 with 66 `sorry` warnings and nothing else; the file is unchanged by the pull request.
- Fingerprints: no unit of this folder changes fingerprint, so no kind is owed.
- Pull request's text: for this folder the description says that §5.14 is added at the end of a layer, that the References list gains the Mayeux–Richarz–Romagny entry with whose dilatations §5.14 compares its own, and that the id is shared with the Segre-class section; all three hold at this head. The title names the roadmap the pull request adds.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII; nothing shared. The only shared id is §5.14 with DonaldsonThomasTheoryDictionary (C01).

Source independence: changed passages only; 2 passages compared (the new comparison sentence, the References entry) with 1 source (MRR20, Definition 2.1 and Remark 2.2), none shared beyond the source's name for its object; largest share of the changed locators MRR20, 1 of 1; arrangement not compared, since no layer is added, removed or reordered.

Research link: §5.14 states over an arbitrary base the dilatations (Néron blowups) of Mayeux–Richarz–Romagny (2023), which generalise those of Bosch–Lütkebohmert–Raynaud and serve integral models and torsors; the roadmap is the scheme and stack base of the arithmetic roadmaps its Summary names. Rests on the README's Summary and MRR20 §§1–2.

Scope: mainstream mathematics — the added §5.14 is the dilatation of Mayeux–Richarz–Romagny, Algebraic Geometry 10 (2023) 729–753 (venue from the arXiv record and the DOI 10.14231/AG-2023-026), with flatness stated more generally. No cited author is the pull request's author. The rest was accepted on main.

## Filed text

Filed text: none found.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder listed the files of AdicEtaleGeometry and TwistedBundlesAndHermitianPencilsPartIII; both folders are the pull request's own and each has a review of its own, so nothing there is a change outside for this folder.

## Source issues

- **Misprint** in MRR20 at the proof of Lemma 2.15, p. 10 (arXiv v4): the source says the morphism called `u` is flat over `S∖S₀`, while the statement names it `f`; it should be `f`; affects nothing.

## For the human reviewers

- none
