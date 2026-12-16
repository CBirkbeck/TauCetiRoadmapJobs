# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at 86a2d65)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 47 changed lines since `05a3627`, all of them in the two generated status files that came in with the merge of `main`; `README.md` and `Suggested.lean` are unchanged, and the retitled description (174 declarations closed, 106 new units, 51 README files and twelve Lean files) agrees with this head wherever it concerns this roadmap. There is no finding. One small correction: the pinned Tau Ceti now proves the single statement of `Suggested.lean`. Three format notes are carried from the previous report, none blocking, and the two points for the human reviewers stand.

## C01 — The pinned Tau Ceti proves the one theorem that `Suggested.lean` states with `sorry`, and §2.1 does not name the declaration

An implementer who takes `compactFinite_dense_locallyConvex` as the roadmap's open acceptance test is asked for nothing: at the pin, `ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace` (`TauCeti.RepresentationTheory.Compact.LocallyConvex.GFiniteDensity`) is the same statement under the weaker hypothesis that each orbit map is continuous, and a scratch copy of the theorem closes by `exact` with that declaration, the orbit continuity obtained from joint continuity by composing with `k ↦ (k, v)`. The same pin has what the module docstring (lines 13–14) and §2.1 call a contract still to be met by CompactGroups Layer 5: `Representation.IsGFinite` and `Representation.gFiniteSubmodule` (`TauCeti.RepresentationTheory.GFinite`) and the Banach theorem `ContRepresentation.dense_gFiniteSubmodule` (`TauCeti.RepresentationTheory.Compact.GFiniteDensity`); the README's name `gFiniteSubmodule_dense` for the latter (line 286) is not the pin's.

The item is this roadmap's own and stays in §2.1 with its statement. The smallest change: add to §2.1 a line ``*In Tau Ceti:* `ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace` `` (and the three declarations above where the prefix is described), drop the sorried restatement from `Suggested.lean`, and let its docstring say that §2.1's theorem is proved at the pin and that the remaining headlines are not statable. This text is untouched by the change and earlier reviews passed it, so it does not block.

## N01 — The route of §4.8 (3) applies an estimate stated over `ℚ` to a group over a number field without saying how

Carried. Arthur's Proposition 13.2 is stated for `G(ℚ)\G(𝔸)^1`; §4.8 takes `G` over any number field `F`. The passage is restriction of scalars, so nothing is wrong; a clause "applied to `Res_{F/ℚ}G`" after the locator (line 915) would say which group the estimate is quoted for.

## N02 — Two supplier contracts that the README already has on `main` remain declared

Carried: the Banach density of compact-finite vectors (on CompactGroups) and the reductive enveloping centres (on LieHighestWeight) are still written as contracts the supplier is to meet. Unchanged by this pull request and not blocking. The first is met by the pinned Tau Ceti (C01) and becomes a citation of those declarations; for the second the repair offered is the same as for a new one: state it in LieHighestWeight as a new section at the end of Layer 9 and cite it, or cite the section or declaration that now states it.

## N03 — The Tau Ceti paragraph of the supplier contracts still says "coefficient fields Layer 8G"

Carried. The Dependencies of Layer 5 cite ModularForms §8.2, while the supplier contract (line 1601) keeps the former label for the same section. ModularForms maps "Layer 8G" to §8.2, so the citation resolves; writing "§8.2" there too would make the two agree.

## Previous findings

The previous report had no finding (R); its three format notes are accounted for.

- N01 — not repaired: "(Arthur, §13, Proposition 13.2(b), p.71); this is the general bound, and its restriction to `π^∞` gives `p_N`" at line 915; written again as N01.
- N02 — not repaired: the two contracts inherited from `main` stay declared; written again as N02, the first now with the pinned declarations that meet it (C01).
- N03 — not repaired: "ModularForms Layers 4 and 5, and coefficient fields Layer 8G" at line 1601; written again as N03.

## Verified sound

The diff changes no statement; the row is for the statement the changed status text cites ("the README's `compactFinite_dense_locallyConvex` under another name").

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §2.1 `compactFinite_dense_locallyConvex` against the pinned `dense_gFiniteSubmodule_of_locallyConvexSpace` | `K` trivial; `E = 0`; rotations on `C(S¹)`; scratch `exact` | `K = 1`: orbit `{v}`, span of dimension ≤ 1, set is all of `E`; `E = 0`: set `{0}`; `C(S¹)`: trigonometric polynomials, dense; `exact` with the pinned theorem: no error | true; proved at the pin (C01) |

Rows for untouched statements stand as in the previous review, of `05a3627`. No section changed, so there is no cross-roadmap citation of a changed section to tabulate.

- Change since `05a3627` in the folder: `PROGRESS.md` (+7) and `STATUS.md` (+21, −19), both identical to the files on `main` and both generated; `README.md` and `Suggested.lean` byte-identical; the pins unchanged.
- Folder change against `main`: `README.md` only, 241 insertions, 7 deletions; 15 headings added, 0 removed; 0 Lean declarations changed. Changes of the pull request outside `TauCetiRoadmap/`: none; 51 README files and 12 `Suggested.lean` files in all.
- Description against the head (the whole live text, 22 passages naming this roadmap): new-unit list for this roadmap (15 headings, lines 504–1540) agrees; the list sums to 106 units over 27 roadmaps; 132 + 42 = 174 and 107 + 25 = 132; citations of §§2.10, 2.12–2.14 (AutomorphicSpectralTheoryPartII), §§2.11, 2.23, 2.24, 4.8 (GanGrossPrasadUnitaryGroups), §2.17 (QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups), §§2.18, 2.21 (LocalLanglandsCorrespondenceForG2), §§6.9, 7.8 (LevelOneAutomorphicFormsForClassicalGroups) found at this head; the two open pull requests whose heads conflict with this README are named with the place and the order.
- Library declarations opened at the pin: 4 (`dense_gFiniteSubmodule_of_locallyConvexSpace`, `dense_gFiniteSubmodule`, `Representation.IsGFinite`, `Representation.gFiniteSubmodule`).
- Source locators checked against the text: 0 new (no changed passage). Seeded sample: none of the fifteen targets lies in a changed passage.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the one `sorry` warning (line 47); the one signature keeps all its binders.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors and AutomorphicSpectralTheoryPartII as in the previous review; nothing shared beyond the ownership recorded there. No id cited here is dropped by an open pull request and none is dropped here. Ids this pull request adds to suppliers that another open pull request adds too (AutomorphicLFunctionsAndLocalFactors AL.3.9.7; IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11): the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 passages compared (README and Lean file did not change), none shared; largest share Bernstein–Krötz by citation count, as before; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1; §§6.9 and 7.8 are the dictionary Chenevier–Taïbi (2019) use in their §5.2. Rests on the sources read.

## Not verifiable

- The description's counts of contracts (174 closed, 132 turned into citations, 107 and 25 among them, 42 stated by consumers) and of consumer roadmaps (28) were not recounted contract by contract; only their arithmetic and the counts of units, supplier roadmaps and files were.
- The description's sentences about other roadmaps' folders were not compared with those folders beyond their citations of this roadmap; each has its own review.
- Whether the pinned Tau Ceti also meets the LieHighestWeight contract of N02 was not checked.
- Kostant, *On Whittaker vectors and representation theory*, Theorems 3.9 and 6.7.2, and Vogan, *Gelfand–Kirillov dimension for Harish-Chandra modules*, Theorem 6.2: settled as cited by locator only (previous reviews).
- Salamanca-Riba, Duke Math. J. 96 (1999): not read; checked as stated in Huang, Theorem 9.8 (previous reviews).
- Gan–Savin: read only as arXiv v2 (previous reviews).

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap through NoncompactQuantumSymmetry, AutomorphicLFunctionsAndLocalFactors and AutomorphicSpectralTheory; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
