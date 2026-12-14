# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at 94f6fb5)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `7ca2867`, in which the pull request's title and the whole of its description as it stands now were read against this head. Every sentence that concerns this roadmap agrees with the folder; there is no finding and no small correction. Three format notes are carried from the previous report, none blocking, and the two points for the human reviewers stand.

## N01 — The route of §4.8 (3) applies an estimate stated over `ℚ` to a group over a number field without saying how

Carried. Arthur's Proposition 13.2 is stated for `G(ℚ)\G(𝔸)^1`; §4.8 takes `G` over any number field `F`. The passage is restriction of scalars, so nothing is wrong; a clause "applied to `Res_{F/ℚ}G`" after the locator (line 915) would say which group the estimate is quoted for.

## N02 — Two supplier contracts that the README already has on `main` remain declared

Carried: the Banach density of compact-finite vectors (on CompactGroups) and the reductive enveloping centres (on LieHighestWeight) are still written as contracts the supplier is to meet. Unchanged by this pull request and not blocking; the repair offered is the same as for a new one: state each in its supplier as a new section at the end of the layer whose subject it is and cite it (or cite the section on `main` that now states it), or state it here if it is special to this roadmap.

## N03 — The Tau Ceti paragraph of the supplier contracts still says "coefficient fields Layer 8G"

Carried. The Dependencies of Layer 5 cite ModularForms §8.2, while the supplier contract (line 1601) keeps the former label for the same section. ModularForms maps "Layer 8G" to §8.2, so the citation resolves; writing "§8.2" there too would make the two agree.

## Previous findings

- N01 — not repaired: "(Arthur, §13, Proposition 13.2(b), p.71); this is the general bound", with no restriction of scalars named at line 915; written again as N01.
- N02 — not repaired: the two contracts inherited from `main` stay declared (fifteen occurrences of the two labels); written again as N02.
- N03 — not repaired: "coefficient fields Layer 8G" at line 1601; written again as N03.

## Verified sound

The folder is unchanged since `7ca2867`; the rows are for statements the description describes.

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §6.9, unitarity criterion `k_g ≥ g − u − v/2` (description: "sp2g-lowest-weight-modules of … new §6.9") | `g=3`: `k=(2,1,1)`, `k=(1,1,0)`; scalar `k=(m,m,m)` | `u=2,v=1`: `1 ≥ 3−2−1/2 = 1/2` true; `u=1,v=2`: `0 ≥ 3−1−1 = 1` false; scalar: `u=3,v=0`, `m ≥ 0`, inside the Wallach set `{0,1/2,1}∪(1,∞)` | criterion consistent with the scalar Wallach points |
| §6.9, discrete-series clause (description on the open §6.8a: "the same identification for `Sp₂g(ℝ)`") | `g=2`, `k=(3,3)` | parameter `(k_i−i)=(2,1)`, regular; `(2,1)+ρ_n−ρ_c=(2,1)+(1,2)=(3,3)=k`; `k_g=3>g=2` | agrees with §6.8 at weight 3 |
| Numbering of the new units (description: "§2.14 is followed by §2.17") | ids 2.15, 2.16, 2.19, 2.20, 2.22, 2.25 | each occurs in the README as a source locator (Bernstein–Krötz Lemma 2.15, Corollary 2.16, Remark 2.19, Proposition 2.20; Lemmas 2.22 and 2.25 of the reference at line 1676) | the six skips are as described |
| New-unit list for this roadmap | headings added against `main` | 5 (§§2.10–2.14) + 6 (§§2.17, 2.18, 2.21, 2.23, 2.24, 2.26) + 4 (§§4.7, 4.8, 6.9, 7.8) = 15 = headings added | agrees |

Rows for untouched statements stand as in the previous review, of `7ca2867`. No section changed, so there is no new cross-roadmap citation to tabulate.

- Description against the head, sentences naming this roadmap (17 checked, the whole live description, not only its quoted beginning): the new-unit list; §§6.9 and 7.8 cited by LevelOneAutomorphicFormsForClassicalGroups (which cites §§6.7–6.9 and §7.8); §§2.10, 2.12–2.14 cited by AutomorphicSpectralTheoryPartII; PadicFamiliesPartII keeps §§6.5–6.6 and on `main` declares its contract beside them; GanGrossPrasadUnitaryGroups declares no contract at this head and cites §§2.11, 2.23, 2.24 and 4.8 here; the sources of §§2.18, 2.21 and 2.24 (Huang Theorem 9.8; Salamanca-Riba–Vogan Lemma 8.2 and Theorem 8.5; Knapp Propositions 6.64, 6.70 and 8.43; Kostant Theorems 6.7.2 and 3.9; Vogan Theorem 6.2; Nelson–Venkatesh §11.4.2; Taïbi §4.2.1) all stand at lines 596, 608 and 637; the targets named for §§2.11 and 2.13 are in those sections; SmoothRepresentationsOfLocalGroupsPartII, NoncommutativeGeometry and RepresentationTheory/ClassicalGroups are cited at this head and not on `main`; §2.21 cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7.
- Other open pull requests as the description gives them: the open publication of RiemannHypothesisForDirichletLFunctions' theory has a §6.8a after §6.8 at its head and a trial merge with this head conflicts in this README, as stated.
- Totals recounted: the new-unit list has 27 roadmaps and 106 units; the change against `main` touches 51 README files and 8 Lean files; 128 + 21 = 149.
- Folder change against `main`: 241 insertions, 7 deletions; 15 headings added, 0 removed; all 8 layers keep id and title; 0 Lean declarations changed.
- Source locators checked against the text: 0 new (no changed passage). Seeded sample: none of the fifteen targets lies in a changed passage.
- Automatic checks: all passed. Dependency check: `depcheck: 24 roadmaps, 108 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the one `sorry` warning (line 47); the one signature keeps all its binders.
- Changes outside `TauCetiRoadmap/` against `main`: none. Since `7ca2867` only the READMEs of AutomorphicSpectralTheory and GanGrossPrasadUnitaryGroups changed; neither change touches a citation of this roadmap's new sections.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors and AutomorphicSpectralTheoryPartII as in the previous review; nothing shared beyond the ownership recorded there. No id cited here is dropped by an open pull request and none is dropped here. RiemannHypothesisForDirichletLFunctions' open publication of theory to the general roadmaps conflicts with this pull request in this README; the description states the order (that one is rebased on this one). Three ids this pull request adds to suppliers are added by other open pull requests too (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors AL.3.9.7, SmoothRepresentationsOfLocalGroups SR.5.4): the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 passages compared (the folder did not change), none shared; largest share Bernstein–Krötz by citation count, as before; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1; §§6.9 and 7.8 are the dictionary Chenevier–Taïbi (2019) use in their §5.2. Rests on the sources read.

## Not verifiable

- The description's counts of contracts (149 closed, 128 turned into citations, 107 and 21 among them, 6 kept) were not recounted contract by contract; only their arithmetic and the counts of units, roadmaps and files were.
- The description's sentences about other roadmaps' folders were not compared with those folders here; each has its own review.
- Kostant, *On Whittaker vectors and representation theory*, Theorems 3.9 and 6.7.2, and Vogan, *Gelfand–Kirillov dimension for Harish-Chandra modules*, Theorem 6.2: settled as cited by locator only (previous reviews).
- Salamanca-Riba, Duke Math. J. 96 (1999): not read; checked as stated in Huang, Theorem 9.8 (previous reviews).
- Gan–Savin: read only as arXiv v2 (previous reviews).

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap's §2.1 through NoncompactQuantumSymmetry; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
