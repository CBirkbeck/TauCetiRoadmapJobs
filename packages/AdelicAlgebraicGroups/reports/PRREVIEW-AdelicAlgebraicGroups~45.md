# Review of AdelicAlgebraicGroups (pull request #5162 at 1953052)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `46dbfa0` (0 lines), so this round read the pull request's title and description against this head and ran the checks again. The title and description agree with the head in everything that concerns this roadmap; the build, the dependency check and the automatic checks pass. There is no finding: accepted, with one small correction (the ids `1.6` and `5.4` are shared with eight open pull requests, and the description gives the order in two ways) and three format notes carried from the previous review, none blocking; nothing is left for a human to decide.

## C01 — Eight open pull requests also add a `§1.6` and a `§5.4` to this README, and the description states the order with them in two ways.

The tree-wide revisions #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each give this README headings `1.6` and `5.4` with other subjects, so the second to merge renumbers its addition and its citations (here, the citations of AA.5.2 and AA.5.4 in HilbertModularForms §§6.5–6.6). The description's prose says "This pull request is the one rebased", while its merge-order paragraph lists, for this folder, this pull request first and #4172, #4355, #3027 and #4856 after it, each rebased on the ones before. A reader cannot tell which pull request keeps the ids.

One sentence would settle it: either "if this pull request merges first, the others renumber; otherwise the sections added here take the next free ids of their layers", or the prose brought into line with the merge-order paragraph.

## N01 — The Checks and remarks of §1.6 point forward to AA.4.2, AA.4.4, AA.4.5, AA.5.2 and AA.5.3, and no *Needs* line says they are used by Checks and remarks only.

They must not enter a *Needs* line (§5.4 needs §1.6); a short "(used by the Checks only)" would tell a reader so.

## N02 — The downstream-consumer table has no row for HilbertModularForms §§6.5–6.7, which consume AA.5.2, AA.5.4, AA.3.1 and AA.3.6.

A row in the table's own form, naming the arithmetic groups, the component sets and the one-prime cosets of AA.5.4, would record it.

## N03 — The guide to the layers (line 56) still says Layer 5 works out "`GL₁`, `GL₂` over `ℚ` and definite quaternion groups".

Adding "and `GL₂` over a number field" would cover §5.4.

## Previous findings

The previous review, of `46dbfa0`, had no finding (no R-numbered point). Its other remarks:

- C01 (ids shared with open pull requests) — stands; written again above, now with the two statements of the order.
- N01, N02, N03 — not changed (the folder is unchanged); written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 5.4 component set `F_+^×\𝔸_{F,f}^×/det U` (Checks at lines 5682–5693; cited by the description and by HilbertModularForms §6.5) | `F = ℚ`, `U = GL₂(ℤ̂)`; `F = ℚ`, `U = K(3)`; `F = ℚ(√3)`, `U = GL₂(Ô_F)` | `ℚ_+^×\𝔸_f^×/ℤ̂^× = 1`; `ℤ̂^×/(1+3ℤ̂) = (ℤ/3)^×`, 2 classes; `h = 1`, unit `2+√3` of norm `+1`, so `h^+ = 2` | agrees with the README: 1, 2 and 2 components |
| Same, wrong-model control (`GL₂(ℚ)` for `GL₂(ℚ)^+`) | `F = ℚ`, `U = K(3)` | `ℚ^×\𝔸_f^×/(1+3ℤ̂) = (ℤ/3)^×/{±1}`, 1 class, against 2 | the Check separates the two models |

The rows of the earlier reviews for the untouched statements of §1.6 and §5.4 stand as in the previous review, of `46dbfa0`.

No section changed since `46dbfa0`, so there is no changed section citing another roadmap; the citation table of the previous review stands:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed) | — | — | — | folder unchanged since `46dbfa0` |

- Changed lines read: none to read; `git diff 46dbfa0 HEAD` on the folder is empty. Against the merge base `8ee26d4` the folder gains 509 lines and loses 3, each of the 3 returning with a sentence appended (the Dependencies of Layers 1 and 5, the GlobalNumberFields contract).
- The roadmap as a record: 6 layers at the merge base, none removed or retitled; two headings added (1.6, 5.4), none removed; no Lean declaration removed, added or restated.
- The pull request's text against the head: fourteen sections (2 + 9 + 3) counted against the headings the three READMEs gain; "README files only (3); no Lean file changes" against the diffstat (three READMEs); pins `9a422c5` and `f98bd9c` against `lake-manifest.json`; the HilbertModularForms citations of this roadmap (6.5: §§5.2, 5.4; 6.6: §5.4; 6.7: §§3.1, 3.6) against its *Needs* lines at lines 1976, 2213 and 2407; the §2.7 needs paragraph ending and the three *In Tau Ceti:* lines of §§0.1–0.3 found as described; the pin sentence and the moved module path of OrdinaryAutomorphicFormsAndModularityLifting found as described (the directory `StrongMultiplicityOne/` exists at the pin); the eight conflicting pull requests and #3027 against their heads; AutomorphicBundles §12.25 absent from main and #5133 open, as the description says. No sentence contradicted.
- Changes outside the pull request's three folders: none (`git diff --stat origin/main...HEAD` lists three READMEs only).
- Dependency check: `depcheck: 30 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean`: exit 0, 19 `sorry` warnings, no error and no other warning. The worker's automatic checks all passed.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; hyperspecial subgroups are owned by ReductiveGroupsPartII §RG2.3.1 and cited here; nothing else shared.

Source independence: changed passages only; 0 passages compared, with no source, since the folder has no changed passage and the diff adds no locator (largest share unchanged from the earlier reviews); arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 3–4 are the adelic reduction and approximation theory of Borel (1963) and Rapinchuk (2012); the new AA.5.4 gives the adelic `GL₂` levels, arithmetic groups and narrow-class components that Hilbert modular forms at general level use, the groups of Dasgupta–Kakde (2020), §7.2.1. Rests on the README and [Dasgupta–Kakde] §7.2.1.

## Not verifiable

- The description's counts from `gen_umbrella.py --stats` (84 dependencies dropped, 29 strongly connected components) and the results of `check_roadmap_topics.py` and `check_roadmap_areas.py`: the scripts were not run in this review.
- The description's account of numerical tests of OrdinaryAutomorphicFormsAndModularityLifting 2.14(d): outside this folder and not reproducible from the files.

## Source issues

- none

## For the human reviewers

- none
