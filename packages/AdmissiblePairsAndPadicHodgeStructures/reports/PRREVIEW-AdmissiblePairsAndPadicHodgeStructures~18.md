# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4629 at b1f845e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `ff785d3`: nine citations of VectorBundlesAndIsocrystals "Layer 1" and "Layer 2" by unit title now name §1.1, §2.1 and §2.2, and each cited unit stands in the section named, with the statement this roadmap uses. That repairs the one open point of the previous review, and the description's sentence on single-section citations now holds for this folder. There is no finding; one small correction and one format note concern untouched text, neither blocks, and nothing is left for a human to decide.

## C01 — Untouched text: eight supplier gaps inherited from `main` are still declared in the README

The README still declares these gaps, each with a "What … must provide" contract: `gap:adjoint-kernel-and-orbit-differential`, `gap:strict-field-serre-openness`, `gap:ordinary-katz-igusa-monodromy`, `gap:localized-period-module-descent`, `gap:observable-subgroup-embedding`, `gap:rational-rigidified-bkf-modifications`, `gap:arbitrary-field-full-rank-de-rham`, `gap:basic-hodge-type-uniformization`.

The change does not touch them. The repair is the same for each, in a separate pull request: state it as a new section at the end of the named supplier layer and cite it, or state it in this roadmap if it is special to it.

## N01 — Untouched text: the README cites sources by line numbers of a text extraction (such as "HKI line 512" on line 27) and library declarations by file line numbers (lines 2030, 2031 and 2037)

A reader holding the arXiv version cannot resolve the extraction line numbers; each stands beside a theorem, section or printed-page locator and can be deleted. The library line numbers drift with the next commit; the declaration's name and file are enough.

## Previous findings

The previous review (of `ff785d3`) had no finding (no R-numbered point). Its other remarks:

- C01 (description sentence against the Layer 1 and 2 title citations) — repaired: lines 204, 270, 282, 326–327, 338–339, 2031 and 2102 now read "VectorBundlesAndIsocrystals §1.1, …", "§2.1, …", "§2.2, …"; the one remaining layer citation (line 2012, "Layers 1, 2, 4 and 6") names four layers.
- C02 (inherited gaps) — not repaired, untouched text: carried as C01.
- N01 (extraction and library line numbers) — not repaired, untouched text: carried as N01.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| VectorBundlesAndIsocrystals §1.1, Tensor and dual calculus, cited by §1.1 here | `(a,b)=(1/2,1/2),(1/2,1/3),(1/2,−1/2)` | `D_1^{⊕4}`: `2·2/1=4`, rank 4=2·2; `D_{5/6}`: `2·3/6=1`, rank 6=6; `D_0^{⊕4}`, rank 4=4 | Multiplicity formula consistent; ranks agree |
| VectorBundlesAndIsocrystals §1.1, Dieudonné–Manin, cited by §1.1 and the Mathlib contract | rank 1; slope-0 Jordan block `[[1,1],[0,1]]` over `𝔽̄_q` | rank 1: `D(m,1)`, Frobenius `p^m σ`, as Mathlib's standard block; Jordan block: `D(0,1)²` after Lang, slope multiset `{0,0}` | Agrees with this README's basic slope-zero example; algebraically closed residue field stated |
| VectorBundlesAndIsocrystals §2.1, isocrystal-to-bundle functor, cited by §§1.4, 1.5 | `D(−d,h)` with `(d,h)=(1,1),(1,2),(0,1)` | `O(1)`, rank 1; `O(1/2)`, rank 2; `O`, rank 1; `O(λ)∨=O(−λ)` | Slope reversal as the contract at line 2099 says |
| VectorBundlesAndIsocrystals §2.2, standard-bundle cohomology, cited by §§1.4, 1.5 | `λ=−1, 0, 1` | `H⁰=0`, `H¹≠0`; `H⁰=E` (two points: `E²`), `H¹=0` pro-étale locally; `H¹=0` on affinoids, `H⁰` a 1-dimensional ball | Matches 1.5's use: negative-slope twists have no sections, positive-slope ones no `H¹` |

Rows for untouched statements stand as in the previous review, of `ff785d3`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 (l. 204), Layer 1 Dependencies (l. 326), contracts (l. 2031, 2102) | VectorBundlesAndIsocrystals §1.1, Dieudonné–Manin classification of finite isocrystals | yes, under `### 1.1`, head l. 236 | yes | algebraically closed residue field; unique slope multiset |
| §1.1 (l. 204), Dependencies (l. 327), contracts (l. 2102) | VectorBundlesAndIsocrystals §1.1, Tensor and dual calculus for isocrystals | yes, under `### 1.1`, l. 252 | yes | rigid exact tensor category, slopes add |
| §1.4 (l. 270), §1.5 (l. 282), Dependencies (l. 338), contracts (l. 2102) | VectorBundlesAndIsocrystals §2.1, The exact tensor isocrystal-to-bundle functor | yes, under `### 2.1`, l. 476 | yes | exact tensor functor over `k=𝔽̄_q` |
| §1.4 (l. 270), §1.5 (l. 282), Dependencies (l. 339), contracts (l. 2102) | VectorBundlesAndIsocrystals §2.2, Slope-sensitive cohomology of standard bundles | yes, under `### 2.2`, l. 506 | yes | sign-dependent `H⁰`/`H¹` vanishing |
| contracts (l. 2102) | VectorBundlesAndIsocrystals §§4.1, 4.2, 6.1 (five units) | yes, l. 938, 974, 982, 1646, 1656 | yes | unchanged citations; the units still stand in those sections after the supplier's change since `ff785d3` |

- Folder change since `ff785d3`: 9 lines of `README.md` replaced, all VectorBundlesAndIsocrystals citations; no heading, layer, item, statement or Lean declaration changed. Against the merge base: 23 lines replaced, 0 headings removed or added, 13 layers kept.
- Supplier at this head: VectorBundlesAndIsocrystals changed since `ff785d3` (Layer 5 gained §§5.1–5.2 and the unit on slope-dependent cohomology vanishing moved from §6.1 into Layer 5); this README cites neither that unit nor Layer 5, and the nine units it cites are unmoved with unchanged statements.
- Cross-roadmap citations resolved: 9 distinct VectorBundlesAndIsocrystals units, 44 occurrences, all found under the section named.
- Automatic checks, re-run: every substance and form count is 0 for the folder; dependency check `depcheck: 29 roadmaps, 141 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output; the file declares nothing (its docstring lists the headlines not statable), so there was no one-tactic probe or `#check` comparison to run.
- Seeded sample: none of the 15 targets falls in a changed passage, and the changed lines carry no source locator; 0 source locators needed checking.
- Pull request text: the title and description read against this head. The sentence "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise" holds for this folder, which has no entry of its own and needs none: no layer of it is divided, and no heading, headline or declaration is removed. The VectorBundlesAndIsocrystals entry (0 → 8, 1 → 3, 2 → 4, 3 → 3, 4 → 3, 6 → 7; §§5.1–5.2) matches the head. The other open pull request changing this folder (#5417) merges cleanly.
- Outside the folder: the other changed files lie in folders the pull request owns.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared. The first two supply this roadmap; the "admissible pairs" of PadicHodgeTheoryPartII are `(b,μ)` pairs, a different object.

Source independence: changed passages only; the 9 changed lines are supplier citation lists with no prose from any source, so 0 passages needed comparing; largest share of locators HKII; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap plans Howe–Klevdal, Admissible pairs and p-adic Hodge structures I and II (2023): the two-lattice CM criterion and transcendence of the de Rham lattice (I), and the bi-analytic Ax–Lindemann theorem (II). Rests on the README's summary and its HKI and HKII citations.

## Not verifiable

- The description's tree-wide counts from `check_sections.py --all` (48 unsectioned → 0, 3188 → 3142 unresolved) were not recomputed; no sentence about this folder depends on them.
- The description as quoted is cut; what follows the cut was not read.

Automatic checks set aside as false positives: the check for changes outside the folder, run by hand, flagged the other roadmap files this pull request changes; each lies in a folder the pull request owns, so none is a change outside the folder.

## Source issues

- none

## For the human reviewers

- none
