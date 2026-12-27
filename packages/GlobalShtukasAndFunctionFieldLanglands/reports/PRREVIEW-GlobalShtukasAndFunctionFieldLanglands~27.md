# Review of GlobalShtukasAndFunctionFieldLanglands (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review found no blocking defect, small correction or format note. The folder is unchanged, and the title and description accurately describe its citation changes and the merge handling with #6711. No new decision is requested of the human reviewers.

## Previous findings

- No findings remained in the previous report. Its repaired C01 remains repaired: the description permits either merge order with #6711 and preserves the narrowed §§AL.3.10.7, AL.3.10.8 and AL.3.10.13 citations in the Layer 2 dependency summary.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §2.2 truncation comparison, cited through §AL.3.10.7 in the description | P¹; coincident rational legs; E=E″=O², E′=O(x)⊕O; subdiagram O→O(x); α=1/2 and 1/3 | Source height: 0−0/2=0. Modified sub/whole degrees: α/α; centred height α−α/2=1/4 or 1/6. | Distinct numerical bounds; agrees with line 941 and LL I §1d | none |

The rows for untouched statements stand as in the previous review, of `26b4db1`.

The description's three Layer 2 supplier references were reopened:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.10.7 | yes | yes | README line 2013: modified-bundle polygon truncations |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.10.8 | yes | yes | README line 2023: two-leg diagram and operations |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes | yes | README line 2097: compatible full-level trivializations and truncations |

- Incremental change: 0 lines; identical head. Against the merge base: 41 README lines replaced by 41; all eight layers retained, no target or declaration added or removed, and no supplier added or dropped.
- PR text: the title and first bullet describe these narrowed citations; the #6711 paragraph matches the three ids at README line 1182. No material omission about this folder; other folders' mathematical changes belong to their reviews.
- Outside-folder scope: all changed files belong to the folders expressly assigned to this pull request or its fingerprint record; no changes since the previous head. Metadata retains `core = true`.
- Source sample: no changed sampled target; one supplementary locator reopened, LL I §1d, pp. 20–21, for the weighted degree and centred polygon used above. No new source, reuse or mathematical target.
- Library declarations reopened: 0; Suggested.lean contains 0 declarations, so signature and one-tactic probes have no targets. Three supplier sections reopened as listed above.
- Automatic checks at this head: all passed, including the supplier-gap check. Dependency rerun: `depcheck: 165 roadmaps, 941 edges, 0 problem(s)`. Section rerun: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Direct Lean elaboration: exit 0, no diagnostics. Targeted build: exit 0; only the Mathlib module-system advisory. No roadmap file edited.
- Filed text: none found.

Overlap check: read the scope passages of HeckeStacksAndLocalShtukas, GlobalShtukasAndFunctionFieldLanglandsPartII and EndoscopicTransferAndUnitaryTraceComparison; local towers belong to the first, weight/uniformization consequences to Part II, and the earlier curve-bundle/local-loop instances to EndoscopicTransferAndUnitaryTraceComparison. The global shtuka construction remains here. The existing #6711 conflict is addressed by the description; #6810 is reported to merge cleanly; no dropped cited id is reported.

Source independence: changed passages only; 0 changed passages compared with 0 sources. Largest share VL, carried from the previous review without recounting; contents comparison not repeated because no layer was added, removed or reordered. The supplementary LL formula check introduced no wording or reuse concern.

Research link: the headline targets are V. Lafforgue's global parameterization (2018), Genestier–Lafforgue's local parameterization (2017), L. Lafforgue's correspondence for GL_r (2002), Xue's finiteness and smoothness theorems and Yun–Zhang's work on shtukas and L-functions (2017, 2019). Rests on the README's statement of purpose and its sources VL, GeL, LL, Xue-I, Xue-S, YZ.

Scope: mainstream mathematics — V. Lafforgue, J. Amer. Math. Soc. 31 (2018); L. Lafforgue, Invent. Math. 147 (2002); Yun–Zhang, Ann. of Math. 186 (2017); venues as verified from Crossref records in the earlier review of this roadmap. The change repoints citations and adds no section, target or source.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made; the record's classifications were not checked or inferred.
- No trial merge with #6711 or #6810 was repeated; their conflict/clean-merge status relies on the supplied overlap computation, with the #6711 resolution checked against the description and README.

## Source issues

- none

## For the human reviewers

- none
