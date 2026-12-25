# Review of NoPatchRuleByDiagonalizationPartII (pull request #7944 at 717f7e5)
**Verdict:** accepted

**Summary.** Accepted: no finding. The roadmap folder is unchanged since the review of `43e69c7`, which accepted it; this round read the pull request's title and description against the head, and re-ran the dependency check, the section check and the elaboration of both Lean files. There are two small corrections, both to the description (it still asks for a fingerprint-change record that the head now carries, and it counts one difference from #7229 where there are two), and three format notes carried from the previous review, none blocking. The two questions for a human of the previous review stand.

## C01 — The description says a fingerprint-change record "is needed before merge", and the head now has it

A reader of the description concludes that the pull request is not yet mergeable for want of a record, and looks for work that is already done.

The description reads: "All are editorial, and a record classifying them under `goals/fingerprint-changes/` is needed before merge." The head's last commit adds `goals/fingerprint-changes/PlanarMaps-0b844704.toml`, with 36 entries, all of kind `editorial`, which is the number the sentence gives. The description does not mention the file among the pull request's changes either. Text that would be right: "The changes move the fingerprints of 36 PlanarMaps sections; `goals/fingerprint-changes/PlanarMaps-0b844704.toml` records each as editorial."

## C02 — The description names one difference from #7229 in PlanarMaps; there are two

A reader who rebases one pull request on the other from the description expects the two texts of PlanarMaps to differ in a single line outside the new section.

The description reads: "These are the changes #7229 makes to PlanarMaps, with one exception: the Summary keeps KhovanovHomology where #7229 names its new LinkDiagrams." At its head #7229 also renames the bullet of Scope and ownership "Foams 2.4 and KhovanovHomology 1.6" to "Foams 2.4 and LinkDiagrams 1.6"; this head keeps KhovanovHomology there too (`TauCetiRoadmap/PlanarMaps/README.md`, line 1971). Everything else outside §1.8 agrees with #7229 line for line, in the README and in `Suggested.lean`, and the two heads change differently only the Summary line, so "conflict in that one line" stays true. Text that would be right: "with one exception: the Summary and the Foams bullet of Scope and ownership keep KhovanovHomology where #7229 names its new LinkDiagrams; only the Summary line is changed by both."

## N01 — The letter D names two things

In the Conventions D is the library's folder (line 24) and, one line earlier and throughout 2.6, the dart set of a map with stubs. Another letter for one of the two would do.

## N02 — Two lines of `Suggested.lean` exceed 100 characters

Lines 275 and 285 (the docstrings of `cableTerminal` and `IsCableAssembly`).

## N03 — PlanarMaps does not say who uses its new section

Nothing in PlanarMaps' "Downstream consumers" names this roadmap, so a reader of PlanarMaps cannot tell that 2.6, 3.3 and 4.4 here rest on its new section. A sentence there would close the loop.

## Deferred findings

- D01 — stands

## Previous findings

The previous report has no finding (no R01). Its small correction:

- C01 — not repaired: deferred (D01)

Its format notes N01–N03 are written again above; none was taken up.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.3(c) Disc criterion, as the description's summary states it | one vertex, ports 0, 1 paired, stubs t = ((v,2),(v,3)) | φ = ((v,0) (v,2) (v,3)), fixes (v,1); V − E + F₀ = 1 − 1 + 1 = 1, stubs in order; flows x₁ = −x₀, x₃ = −x₂: vertex area 0, boundary area wedge(x₂, −x₂) = 0 | holds | none |
| 4.3 bound, as the description states it | #S = 0, k = 0; #S = 1, k = 0; #S = 0, k = 1 | 0 ≤ 0; 109 ≤ 200; 54 ≤ 200; in general 200(#S + k) − (109#S + 54k) = 91#S + 146k ≥ 0 | holds | none |
| PlanarMaps §1.2, the four lemmas now written with their namespace | names against the pinned Tau Ceti | `isConnected_smul_iff` in `TauCeti/Combinatorics/PermutationTriple/Basic.lean`, namespace `TauCeti.PermutationTriple`; PlanarMaps' `Suggested.lean` elaborates at this head | holds | none |

The rows for the untouched statements stand as in the previous review, of `43e69c7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.6, 3.3, 4.4 (unchanged) | PlanarMaps §1.8 | yes, this pull request | yes: χ = V − E + F, the dichotomy, discs with a boundary; the section's text is unchanged since `43e69c7` | id: D01 |

- The change since `43e69c7`: 0 lines in this folder. Outside it, `TauCetiRoadmap/PlanarMaps/README.md` and `Suggested.lean` (the three changes the description lists; the new section 1.8 and its declarations are untouched) and the record file. Nothing else: the diff against main outside this folder, PlanarMaps and the record file is empty.
- The description against the head, sentence by sentence: the import of BienaymeGaltonWatsonTrees replaced by three Tau Ceti modules with nine restated definitions (true); four Tau Ceti lemmas of 1.2 written with `TauCeti.PermutationTriple` (true: `eulerChar_smul`, `isConnected_smul_iff`, `eulerChar_le_two_mul_card_monodromyOrbits`, `eulerChar_one`); Summary and Scope without PlanarTopology and SurfaceTopology (true); 36 fingerprints moved, all editorial (true: 36 entries); agreement with #7229 (C02); the record still needed (C01); four suppliers still open (true: each is read at an open head); headline statements of the summary block against the README's Summary (agree).
- Comparison with #7229 at its head: PlanarMaps' README differs from this head's, outside §1.8 and its list lines, in lines 82 and 1971 only; `Suggested.lean` differs by the 119 added lines of §1.8 only.
- Elaboration: `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/Suggested.lean`, 7 `sorry` warnings and nothing else; `TauCetiRoadmap/PlanarMaps/Suggested.lean`, `sorry` warnings only.
- Dependency check: `depcheck: 137 roadmaps, 677 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, the four open suppliers (ArithmeticTensorPricesPartII, NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic, EdgeSeparatorsOfMinorSparseGraphs) read at their heads. The head merges with main without conflict.
- Fingerprints: no unit of this folder changes fingerprint.
- Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartIII, PlanarMaps; shared objects as in the previous review: port maps, flows, disks, panels (owner NoPatchRuleByDiagonalization §2.1, cited); limited and sparse maps (owner PlanarPricesInPositiveCharacteristic §2.2, cited); maps with stubs (owner PlanarMaps, section added here). The one id two pull requests add, PlanarMaps §1.8, is D01.
- Filed text: 0 sections compared (no passage of the folder changed since the previous review, which compared 7); departures: none.

Source independence: changed passages only: 0 passages compared, since the folder did not change; the previous review's comparison stands (9 passages with 1 source, longest shared run 4 words; largest share OAI26lib, 15 of 15 Locator lines; contents compared with its folder Diagonal: independent).

Research link: The two classes are steps of the failure of the patch rule in OpenAI's formal library for its Math Release preprints (2026), on which the cited end-goal roadmaps rest; 4.4 ties them to the classical edge bound for graphs of bounded genus (EdgeSeparatorsOfMinorSparseGraphs §3.4). Rests on the README and on OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published- and personal-mathematics tests for 2.3(c) via `criterion`, 2.5, 3.2(a), 4.3, 5.1(c), 5.2, read in openai/math at commit 25d68c0; 2.6(b) and 4.4(b) are written here, and a maintainer has decided that this pull request is in scope. Field: combinatorics. Lowest rung: `TauCeti.orbitCount`, Mathlib rank–nullity.

## Not verifiable

- The sample sizes of the README's computed Checks, whose seeds are not given: as in the previous review; nothing about them changed.

Automatic checks set aside as false positives: the check that nothing changes outside the roadmap folder reported the two PlanarMaps files as going beyond a supplier addition; PlanarMaps is one of this pull request's own folders, with a review of its own, and the description states those three changes.

## Source issues

- none

## For the human reviewers

- Licence: several declarations of `Suggested.lean` agree in name, binders and statement with openai/math, folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal: `wedge`, `Limited`, `IsPanel` (Disk.lean), `arcs` (SeparatorSpec.lean), `IsRouting`, `exists_routing` (DiskRouting.lean), `gridTerminal` (DSLGrid.lean). The README gives the repository as Apache-2.0.
- The filed comparisons with SurfaceTopology Layers 5, 7 and 10 (board issue 40722, §2 and §5) stand in the scope paragraph and in 4.4 as prose without the roadmap's name, since that name may not be cited.
