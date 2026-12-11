# Review of LieGroups (pull request #5317 at 41262a7)
Folder: `TauCetiRoadmap/RepresentationTheory/LieGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `56ea216`, and the previous review raised no finding, so this round reads the pull request's title and description against the head. Every sentence about LieGroups holds at this head (the two new units, the two extended scope entries, the paragraph on the eight other pull requests that add a different §5.5), and the gap counts and consumer lists were recounted from the diff. Accepted with two small corrections and two format notes, none blocking: the description's list of changed files omits one file, and three remarks of the previous review on the folder stand unrepaired. Nothing is left for the human reviewers.

## C01 — The description's list of changed files omits `TauCetiRoadmap/TensorProductCombinatorics/Suggested.lean`

The description says "README files (7) and SchurWeyl's `Suggested.lean`", and its notes describe the Lean change of SchurWeyl only. The head changes nine files: the seven READMEs, SchurWeyl's `Suggested.lean`, and `TauCetiRoadmap/TensorProductCombinatorics/Suggested.lean`, whose module docstring now gives another reason why the diagonal overgroup restriction comparison of 2.7 is not stated (the carriers are ClassicalGroups Layer 6A's and are declared only in that roadmap's file, where it said they were a declared ClassicalGroups gap). A reader of the description does not learn that a second Lean file changes.

Text that would be right: "README files (7), SchurWeyl's `Suggested.lean` and the module docstring of TensorProductCombinatorics's `Suggested.lean`", with one line under the notes saying what the docstring now says of 2.7.

## C02 — Untouched text: `Suggested.lean`, `simplyConnectedSpace_SU2` (lines 120–124), and README §2.4 (line 490): the pinned Tau Ceti already proves this theorem

Carried from the previous review, unchanged. `Matrix.instSimplyConnectedSpaceSpecialUnitaryGroupFinTwoComplex` in `TauCeti/Topology/Algebra/Quaternion/Unitary.lean` is an instance of exactly `SimplyConnectedSpace (Matrix.specialUnitaryGroup (Fin 2) ℂ)`, the Lean statement. The item keeps its statement in the README and names the declaration on an *In Tau Ceti:* line; the `sorry` restatement leaves the Lean file. This can be a separate pull request.

## N01 — Seven names in code font in §§5.5 and 6.10 are declared nowhere

Carried, unchanged: `simplyConnectedSpace_specialUnitaryGroup`, `fundamentalGroup_unitaryGroup`, `maslovIndex_fundamentalGroup`, `universalCover_symplecticGroup`, `symplecticDoubleCover_unique`, `lieBracketNorm_eq_max_norm_root` and `lieBracketNorm_rankOne_of_longest` occur neither in `Suggested.lean` nor at the pins, so a reader who searches for them finds nothing. Say that they are proposed names, or declare the statable ones.

## N02 — The Dependencies paragraphs of Layers 5 and 6 do not list what the new units use

Carried, unchanged: Layer 5's paragraph (line 1069) lacks the inputs of §5.5 (the real symplectic group and its Maslov index, the circle degree, the special-unitary sphere fibration, the polar deformation, §2.3); Layer 6's (line 1483) lacks `QuadraticMap.lieBracketNorm` and §1.3.

## Previous findings

The previous review (of `56ea216`) raised no finding (no R item). Its other remarks:

- C01 (the shared §5.5 id) — repaired: the description now names #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629, says "whichever of two merges second renumbers its addition and its citations", and lists the three places that would change.
- C02 — not repaired: `simplyConnectedSpace_SU2` still stands with `sorry` (C02 above).
- N01 — not repaired (N01 above).
- N02 — not repaired (N02 above).

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §6.10.1 `γ₀ = max ‖α‖`, as the description's table attributes it to YangMills | `SU(2)`, `B = −tr`; `X = diag(i, −i)/√2`, `Y = [[0,1],[−1,0]]/√2` | `|X| = |Y| = 1`; `[X, Y] = [[0, i],[i, 0]]`, norm `√2`; `‖α‖² = 2` | `√2 = √2` |
| §5.5 item 5, the sentence the description quotes (no homomorphic section ⇒ `E` connected) | `E = Sp × {±1}`; `E = G̃₂` | first: `ε ∉ E⁰`, section `g ↦ (g, 1)` exists, `E` disconnected; second: connected, `ker = 2ℤ/4ℤ`, no section | holds; agrees with the description's "non-split double cover of a connected group is connected" |
| Description: "6 gap declarations become ordinary citations: 3 … and 3" | tokens removed by the diff, by slug | 6 slugs: 3 on new units (LieGroups §6.10; SchurWeyl §7.10, §7.11), 3 on text of `main` (SchurWeyl §§7.1–7.2; ClassicalGroups Layer 6A twice) | `6 = 3 + 3` |
| Description: "7 new units in 5 supplier roadmaps"; "16 requests, 4 not closed" | headings added per folder | `2 + 2 + 1 + 1 + 1 = 7`; `6 + 6 + 4 = 16` | agree |
| Description: "two LieGroups sentences that cite" §5.5 | occurrences of §5.5 in the README | heading (line 959), Downstream consumers (line 2355), Scope and ownership (line 2365); no other | agree |

The rows for the untouched statements stand as in the previous review, of `56ea216`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (line 2354) | YangMillsConnectionsAndCaloricGauge §7.7 | yes, at this head (its *Needs:* line 1356) | yes: it names LieGroups §6.6 and §6.10 | consumer sentence, true |
| Downstream consumers (line 2354) | SymplecticReidemeisterTorsionModSquares §8.1 | yes, on `main` (line 1112) | yes for what §5.5 states; it cites LieGroups Layer 5 and keeps its token, as the description says | unchanged |

- Folder diff since `56ea216`: empty (0 lines); against `main`: 155 insertions, 2 deletions in the README, the two deletions being the two scope lines the description names; no Lean declaration changed.
- Description claims checked against the head: 14 (unit and gap counts, the two scope entries, the §5.5 paragraph, the consumers edited by #3027, #4856 and #5313, read from those pull requests' file lists; the other §5.5 read in #4172's diff: "Integration on connected sources", pointed to from its §5.1); 1 wrong (C01).
- Cross-roadmap: no roadmap on `main` or in this pull request cites LieGroups §5.5; §6.10 is cited only by YangMillsConnectionsAndCaloricGauge (three places at this head).
- Record: 11 layers at the merge base, none removed or retitled; 2 headings added, at the ends of Layers 5 and 6.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the pull request's own folders.
- Elaboration of `Suggested.lean`: exit 0, 26 warnings, each `declaration uses sorry`, nothing else; no `set_option`.
- Source locators: none rechecked; the changed passages (none since `56ea216`) carry no locator.

Overlap check: read LieGroupsPartII, RealSemisimpleLieGroups and CompactGroupsPartII (main), and MetaplecticAutomorphicForms and YangMillsConnectionsAndCaloricGauge; nothing shared: none owns the fundamental groups of `SU(r)`, `U(r)`, `Sp_{2r}(ℝ)`, the connected double cover, or the bracket constant. The id §5.5 is added by eight other open pull requests too: the second to merge renumbers its addition and its citations, as the description now says.

Source independence: changed passages only: 0 passages compared, the folder being unchanged since `56ea216`; the previous review compared 5 passages with 2 sources (kirillov2008, OhTataru-TopClass), none shared; largest shares kirillov2008 and knapp2002; no layer added, removed or reordered, so contents not compared.

Research link: §6.10 is the identity `γ₀ = |α|` for a highest root that Oh–Tataru (Lemma 6.4) use for the Yang–Mills ground-state energy (YangMills §7.7); §5.5 serves the symplectic torsion of SymplecticReidemeisterTorsionModSquares §8.1. Rests on those READMEs and on OhTataru-TopClass, as the previous review read it.

## Not verifiable

- Seeded sample: all fifteen targets (§§0.1, 1.1, 1.3, 2.1, 3.1, 6.2, 6.6, 6.9, 6.10, 7.4, 7.7, 7.8, 8.6, 8.7, 9.3) lie in text unchanged since `56ea216`; their locators were not rechecked in this round. §6.10 carries no source line and was recomputed above.
- The description's sentences on the other six folders were checked only for their counts; each of those folders has its own review.

## Source issues

- none

## For the human reviewers

- none
