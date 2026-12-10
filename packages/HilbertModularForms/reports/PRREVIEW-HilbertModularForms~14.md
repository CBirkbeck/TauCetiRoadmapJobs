# Review of HilbertModularForms (pull request #5162 at 1953052)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the previous review of this head, and this round read the pull request's title and description, as they stand now, against the head. The previous small correction is repaired: the description now quotes the ending of §2.7's needs paragraph as the head has it. Every sentence of the description about this folder was compared with the diff against `main` and none is contradicted; no change of the folder is left unstated. Accepted; no small correction and two format notes (carried over, the folder being unchanged), none blocking; one licence fact is left for the human reviewers.

## N01 — Three changed sections cite sections that their needs lines do not list, and Layer 5's Dependencies do not mention what §5.7 now needs

The sentences of §2.7 on the Hecke dictionary (lines 648–663) use §§5.4, 6.3 and 6.6; those of §9.1 (lines 3057–3061) and §9.3 (lines 3148–3151) use §§6.3 and 6.6; the needs lines are "§§5.2, 6.1–6.2" for §2.7, "2.4, 7.3, 7.4" for §9.1 and "7.2, 7.5, 9.2" for §9.3. In §2.7 listing them would close a cycle, since §§6.3 and 6.6 need §2.7; the sentence after its needs line ("the adelic identification is proved in Layer 6") would take a clause saying that the Hecke comparison is stated and proved in §6.6 and only quoted here. Likewise the Dependencies of Layer 5 would take a sentence that §5.7 uses §§6.5, 6.6 and 7.1 for its comparisons only.

## N02 — Two names in code font in §6.5 are proposed names of another roadmap's section, declared in no Lean file

`HilbertConstantTerm.levelGroup` and `HilbertConstantTerm.levelGroup_lowerRight` (line 1947) are item names of AutomorphicBundles §12.25, which is specified in its README only. A reader who searches the libraries for them finds nothing. "its items *levelGroup* and *levelGroup_lowerRight*" would say what they are.

## Previous findings

- none: the previous report (of this same head) had no finding.
- Its C01 (the description quoted an ending of §2.7's needs paragraph that the head no longer has): repaired. The description now quotes "…finite-level comparison, R16.4.4 and R16.6.7; §§5.2, 6.1–6.2." and says which item cites the two sections; README lines 684–685 read so.
- Its N01 and N02: not repaired (the folder is unchanged); written again above as format notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Description, ending of §2.7's needs paragraph | README lines 684–685 | head: "finite-level comparison, R16.4.4 and R16.6.7; §§5.2, 6.1–6.2."; description: the same words | agrees | none |
| Description, "fourteen sections", "README files only (3)" | diff against `main` | added headings: 2 (AdelicAlgebraicGroups) + 9 (here) + 3 (Ordinary…) = 14; diffstat: 3 files, all `README.md` | agrees | none |
| Description, degree-one Hecke formula with `χ_η(p) = η_p(p)⁻¹` (§§2.7, 6.6) | `N = 5`, `p = 2`, `k = 3`, `χ_η(2) = i` | `η_2(2) = −i`; triviality on the idele `2`: `1·(−i)·η_5(2) = 1`, so `η_5(2) = i = χ_η(2)`; `a_2 ↦ a_4 + 4i·a_1` | holds | none |
| Description, inverse coset `= N𝔭^(k₀−2)⟨ϖ⟩ ·` positive coset, diamond value `η_𝔭(ϖ)` | §6.3 line 1804 | README: `η(𝔭)q^(k₀−2)` times the eigenvalue of `A⁺`; same data, `N = 5`, `p = 2`, `k = 3`: `A⁻ = −2i·A⁺` | agrees | none |
| Description, §2.7 Check "which scalar action gives `ζ²` and which gives `ζ`" | `ζ` a primitive cube root | inverse action `χ(u)² = ζ²`; right translation `χ(u)⁻² = ζ⁻² = ζ` since `ζ³ = 1` | holds | none |
| Description, pins `9a422c5` and `f98bd9c` | `lake-manifest.json` | Tau Ceti `f98bd9c3…`, Mathlib `9a422c5b…` | agrees | none |
| Description, "cited none of these sections before" | README at the merge base `8ee26d4` | AdelicAlgebraicGroups: §§3.2, 3.4, 4.2 only; GlobalNumberFields Layers 4, 7 (no Layer 1); no IntegralIwasawaTheory §9.3, no Ordinary… §2.13, no R16.4.2, R16.6.7; R16.1.6, R16.4.4, R16.6.1 present | agrees | none |
| Description, changes of existing text | the 11 removed lines of the diff | Twist row; §2.7 API item, Check and needs; §6.3 text and needs; §9.3; the GL2… and AutomorphicBundles supplier entries: each rewritten in place with added text, each named in the description | agrees | none |
| Description, the eight conflicting pull requests and #5133 | overlap facts at the open heads | the same eight numbers conflict in this README; AutomorphicBundles §12.25 is a heading at the head of #5133 and not on `main` | agrees | none |

The rows of the previous review for the statements of the folder stand as in that review, of `1953052`: no statement changed.

No section changed in this round, so there is no new supplier citation to tabulate; the table `| section | cites | found | states what is used? | note |` of the previous review stands, and AutomorphicBundles §12.25 was found again at the head of #5133.

- Source locators checked against the text: 0 new (no passage changed; the seeded targets lie in text the previous reviews read).
- Library declarations opened at the pin: 0 new; the pins were read from `lake-manifest.json`.
- Cross-roadmap citations resolved: 1 again (AutomorphicBundles §12.25 at the head of #5133); the citations of the merge-base README were listed to test the description's sentence on new citations.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HilbertModularForms/Suggested.lean` gives eleven `declaration uses sorry` warnings and nothing else. The pull request changes no Lean file.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 150 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file changes outside the three roadmap folders.
- Record: 12 layers at the merge base, all kept with their titles; 0 headings removed, 11 added.
- Overlap check: read BianchiModularForms, SiegelModularForms, LFunctions (main), HilbertModularSurfaces, ModularForms (open); nothing shared beyond what the README cites: the `Γ₁(𝔫)`-level cusps and normalised constants, owner OrdinaryAutomorphicFormsAndModularityLifting §2.13; the level-group eigen-submodules, owner AutomorphicBundles §12.25; the degree-one normalized newvectors, owner GL2AutomorphicRepresentationsAndTransfer R16.6.7. Eight open tree-wide pull requests add their own §6.5 here; the description names them, and the second to merge renumbers its addition and its citations.
- Source independence: changed passages only: 0 passages changed, none compared; largest share `dembele-voight`, 11 of about 30 locators in the layers, as in the previous review; arrangement not compared, no layer added, removed or reordered.
- Research link: the new sections state the nebentypus signs, normalised expansions, level raising, Hecke constant terms, cusps and Hecke duality that Dasgupta–Kakde (2020), *On the Brumer–Stark Conjecture*, §7.2, use for group-ring-valued Hilbert modular forms, and compare them with Casselman newvectors; rests on the README and that source.

## Not verifiable

- The description's statements about the outputs of `gen_umbrella.py`, `check_roadmap_topics.py` and `check_roadmap_areas.py`, and about numerical tests of OrdinaryAutomorphicFormsAndModularityLifting §2.14(d): runs of tools outside the head.
- The description's sentences on the changes inside AdelicAlgebraicGroups and OrdinaryAutomorphicFormsAndModularityLifting beyond their new headings: those folders have reviews of their own.
- The seeded targets were not reopened: no passage changed since the review that read them.

## Source issues

- none

## For the human reviewers

- **Licence.** The description says the list of sections came from a survey of an external Lean repository (liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull request 12); this pull request adds no Lean, and the README names only Mathlib and Tau Ceti declarations.
