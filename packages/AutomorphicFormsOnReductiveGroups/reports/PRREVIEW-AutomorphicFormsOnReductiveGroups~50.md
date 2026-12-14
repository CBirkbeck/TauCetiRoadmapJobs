# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `94f6fb5`, in which the pull request's title and the whole of its description as it stands now (154 declarations closed, 106 new units, 51 README files and twelve Lean files) were read against this head. Every sentence that concerns this roadmap agrees with the folder, and the totals recount; there is no finding and no small correction. Three format notes are carried from the previous report, none blocking, and the two points for the human reviewers stand.

## N01 — The route of §4.8 (3) applies an estimate stated over `ℚ` to a group over a number field without saying how

Carried. Arthur's Proposition 13.2 is stated for `G(ℚ)\G(𝔸)^1`; §4.8 takes `G` over any number field `F`. The passage is restriction of scalars, so nothing is wrong; a clause "applied to `Res_{F/ℚ}G`" after the locator (line 915) would say which group the estimate is quoted for.

## N02 — Two supplier contracts that the README already has on `main` remain declared

Carried: the Banach density of compact-finite vectors (on CompactGroups) and the reductive enveloping centres (on LieHighestWeight) are still written as contracts the supplier is to meet. Unchanged by this pull request and not blocking; the repair offered is the same as for a new one: state each in its supplier as a new section at the end of the layer whose subject it is and cite it (or cite the section on `main` that now states it), or state it here if it is special to this roadmap.

## N03 — The Tau Ceti paragraph of the supplier contracts still says "coefficient fields Layer 8G"

Carried. The Dependencies of Layer 5 cite ModularForms §8.2, while the supplier contract (line 1601) keeps the former label for the same section. ModularForms maps "Layer 8G" to §8.2, so the citation resolves; writing "§8.2" there too would make the two agree.

## Previous findings

- N01 — not repaired: "(Arthur, §13, Proposition 13.2(b), p.71); this is the general bound, and its restriction to `π^∞` gives `p_N`", no restriction of scalars named at line 915; written again as N01.
- N02 — not repaired: the two contracts inherited from `main` stay declared (eight and seven occurrences of the two labels); written again as N02.
- N03 — not repaired: "ModularForms Layers 4 and 5, and coefficient fields Layer 8G" at line 1601; written again as N03.

## Verified sound

The folder is unchanged since `94f6fb5`; the rows are for statements the description describes.

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §6.9, unitarity criterion `k_g ≥ g − u − v/2` (description: "sp2g-lowest-weight-modules of … new §6.9") | `g=2`: `k=(1,1)`, `(1,0)`, `(2,0)`; `g=1`, `k=0` | `(1,1)`: `u=2,v=0`, `1 ≥ 0` true; `(1,0)`: `u=1,v=1`, `0 ≥ 1/2` false; `(2,0)`: `u=1,v=0`, `0 ≥ 1` false; `g=1`: `0 ≥ 0` true (trivial module) | scalar weight 1 unitary, `k_g=0` non-scalar excluded; agrees with the Check for `g=1` |
| §6.9, discrete-series clause (description on the open §6.8a: "the same identification for `Sp₂g(ℝ)`") | `g=2`, `k=(3,3)` | parameter `(k_i−i)=(2,1)`, regular and dominant; `k_g=3>g=2`; `k=(2,2)`: parameter `(1,0)`, singular, `k_g=2` not `>2` | the bound `k_g>g` is exactly regularity of `(k_i−i)` |
| New-unit list for this roadmap (description, "New units") | headings added against `main` | 5 (§§2.10–2.14) + 6 (§§2.17, 2.18, 2.21, 2.23, 2.24, 2.26) + 4 (§§4.7, 4.8, 6.9, 7.8) = 15; headings added: 15, removed: 0 | agrees |
| Totals of the title and opening | the list of new units; the changed files | units per roadmap sum to 106 over 27 roadmaps; 107 + 22 = 129; 129 + 25 = 154; files changed against `main`: 51 README, 12 Lean, 0 others | agrees |

Rows for untouched statements stand as in the previous review, of `94f6fb5`. No section changed, so there is no new cross-roadmap citation to tabulate.

- Description against the head, sentences naming this roadmap (16 checked in the whole live description, not only its quoted beginning): the new-unit list; §§6.9 and 7.8 cited by LevelOneAutomorphicFormsForClassicalGroups (§§6.7–6.9 and §7.8 there; no declared contract left in that README); §§2.10, 2.12–2.14 cited by AutomorphicSpectralTheoryPartII, whose four contract labels are gone; PadicFamiliesPartII keeps §§6.5–6.6 in the *Needs:* line of §3.5; GanGrossPrasadUnitaryGroups declares no contract and cites §§2.11, 2.23, 2.24 and 4.8 here and AutomorphicSpectralTheory §2.27; the sources of §§2.18, 2.21 and 2.24 as the description lists them stand at lines 596, 608 and 637; the named targets of §§2.11, 2.13 and 6.9 are in those sections; SmoothRepresentationsOfLocalGroupsPartII (§§0.6 and 1.7 exist with those subjects), NoncommutativeGeometry and ClassicalGroups are cited at this head and by no line of this README on `main`; EndoscopicTransferAndUnitaryTraceComparison cites this roadmap at this head and not on `main`.
- Other open pull requests as the description gives them: the open publication of RiemannHypothesisForDirichletLFunctions' theory conflicts with this head in this README, as stated, and the description states the order; the two others named as also changing this folder merge cleanly with it here.
- Folder change against `main`: 241 insertions, 7 deletions; 15 headings added, 0 removed; all 8 layers keep id and title; 0 Lean declarations changed.
- Source locators checked against the text: 0 new (no changed passage). Seeded sample: none of the fifteen targets lies in a changed passage.
- Automatic checks: all passed. Dependency check: `depcheck: 26 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the one `sorry` warning (line 47); the one signature keeps all its binders.
- Changes outside `TauCetiRoadmap/` against `main`: none.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors and AutomorphicSpectralTheoryPartII as in the previous review; nothing shared beyond the ownership recorded there. No id cited here is dropped by an open pull request and none is dropped here. Two ids this pull request adds to suppliers are added by other open pull requests too (AutomorphicLFunctionsAndLocalFactors AL.3.9.7, SmoothRepresentationsOfLocalGroups SR.5.4): the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 passages compared (the folder did not change), none shared; largest share Bernstein–Krötz by citation count, as before; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1; §§6.9 and 7.8 are the dictionary Chenevier–Taïbi (2019) use in their §5.2. Rests on the sources read.

## Not verifiable

- The description's counts of contracts (154 closed, 129 turned into citations, 107 and 22 among them, 25 stated by consumers, 6 kept) and of consumer roadmaps (28) were not recounted contract by contract; only their arithmetic and the counts of units, supplier roadmaps and files were.
- The description's sentences about other roadmaps' folders were not compared with those folders beyond their citations of this roadmap; each has its own review.
- Kostant, *On Whittaker vectors and representation theory*, Theorems 3.9 and 6.7.2, and Vogan, *Gelfand–Kirillov dimension for Harish-Chandra modules*, Theorem 6.2: settled as cited by locator only (previous reviews).
- Salamanca-Riba, Duke Math. J. 96 (1999): not read; checked as stated in Huang, Theorem 9.8 (previous reviews).
- Gan–Savin: read only as arXiv v2 (previous reviews).

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap through NoncompactQuantumSymmetry, AutomorphicLFunctionsAndLocalFactors and AutomorphicSpectralTheory; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
