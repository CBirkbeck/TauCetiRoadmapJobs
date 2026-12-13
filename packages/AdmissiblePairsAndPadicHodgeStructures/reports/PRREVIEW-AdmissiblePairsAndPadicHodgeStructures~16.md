# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `66d1f26`. The folder's change is the same as at the previously reviewed head (the new commit touches only AdicCoefficientsAndComparisons, which this README does not cite): 15 lines of VectorBundlesAndIsocrystals citations re-pointed from "Layer 4" and "Layer 6" to §4.1, §4.2 and §6.1, each of which holds the cited unit with an unchanged statement. There is no finding. One small correction concerns a sentence of the description that does not hold for this folder; one further small correction and one format note concern untouched text. None blocks, and nothing is left for a human to decide.

## C01 — The description says title citations now name their section, but this folder still cites VectorBundlesAndIsocrystals Layers 1 and 2 by unit title

The description says: "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations". A reader would conclude that every remaining layer citation in this README names more than one section. That is not so: this pull request also numbers VectorBundlesAndIsocrystals Layer 1 (§§1.1–1.3) and Layer 2 (§§2.1–2.4), yet this README still cites single units of those layers by title under "Layer 1" or "Layer 2": in the *Needs:* lines of 1.1, 1.4 and 1.5 (lines 204, 270, 282), in the Layer 1 Dependencies (lines 326–327, 338–339) and in the changed "Consumed sections" line of the supplier contract (line 2102), where the Layer 4 and 6 entries were converted and the Layer 1 and 2 entries beside them were not. At this head "Dieudonné–Manin classification of finite isocrystals" and "Tensor and dual calculus for isocrystals" lie in §1.1, "The exact tensor isocrystal-to-bundle functor" in §2.1 and "Slope-sensitive cohomology of standard bundles" in §2.2. The layer citations remain valid, since a layer reaches every section.

Either convert these places as was done for Layers 4 and 6 (`VectorBundlesAndIsocrystals §1.1, Dieudonné–Manin …`, `§1.1, Tensor and dual calculus …`, `§2.1, The exact tensor isocrystal-to-bundle functor`, `§2.2, Slope-sensitive cohomology …`), or qualify the sentence, for example: "…now name that section, except citations of VectorBundlesAndIsocrystals Layers 1–2 from AdmissiblePairsAndPadicHodgeStructures, which stay layer citations".

## C02 — Untouched text: eight supplier gaps inherited from `main` are still declared in the README

The README still declares these gaps, each with a "What … must provide" contract:

- `gap:adjoint-kernel-and-orbit-differential` (lines 189, 2056)
- `gap:strict-field-serre-openness` (583, 2144)
- `gap:ordinary-katz-igusa-monodromy` (1925, 1933, 1943, 1977, 1993, 2192)
- `gap:localized-period-module-descent` (2048)
- `gap:observable-subgroup-embedding` (2058)
- `gap:rational-rigidified-bkf-modifications` (2136)
- `gap:arbitrary-field-full-rank-de-rham` (2146)
- `gap:basic-hodge-type-uniformization` (2200)

The change does not touch them. The repair is the same for each, in a separate pull request: state it as a new section at the end of the named supplier layer and cite it, or state it in this roadmap if it is special to it.

## N01 — Untouched text: the README cites sources by line numbers of a text extraction (on 117 lines, such as "HKI line 512" on line 27) and library declarations by file line numbers (lines 2030, 2031 and 2037)

A reader holding the arXiv version cannot resolve the extraction line numbers; each stands beside a theorem, section or printed-page locator and can simply be deleted. The library line numbers ("lines 111, 130 and 136") drift with the next commit; the declaration's name and file are enough.

## Verified sound

Previous review (at `233ef48`): no finding. Its C01 (the description sentence) is not repaired: the description still carries the sentence and lines 204, 270, 282, 326–327, 338–339 and 2102 are unchanged; carried as C01. Its C02 (inherited gaps) and N01 (extraction line numbers) lie in untouched text and are carried as C02 and N01.

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| VectorBundlesAndIsocrystals §4.2 Hom/Ext calculus, used by §§2.1–2.3 | `(λ,μ)=(0,0),(1,0),(1/2,1),(1/2,1/3)` | `Hom(O,O)=Q_p`, `Ext¹=0`; `Hom(O(1),O)=H⁰(O(−1))=0`; `2·1/2=1` copy of `O(1/2)`, rank 2=2; `2·3/6=1` copy of `O(−1/6)`, rank 6=6 | Agrees with §4.2's vanishing ranges and `h_λh_μ/h_{μ−λ}` |
| §4.2 classification, used by the Check of §2.2 | `O(1)⊕O(−1)` | rank 2, degree 0, HN slopes `(1,−1)`; slope-0 semistable rank 2 is `O²`, `H⁰=Q_p²`; here `H⁰(O(1))` is infinite-dimensional | Not `O²`: not admissible, as the Check says |
| §2.1 Tate weight via §4.2 | `Q_p(n)`, lattice `t^{−n}B_dR+` | modification `O(n)`, slope `n`; `−w/2` with `w=−2n` gives `n` | Agrees |
| §6.1 slope-zero equivalence, used by §6.1 here | `Y=Spd C ⊔ Spd C`, rank 1 | local-system Homs `Q_p×Q_p`; `H⁰(X_Y,O)=` continuous `Q_p`-valued functions on two points `=Q_p²` | Agrees with the disconnected-base Check |
| §4.1 fixed-slope category, used by §2.3 | `O(1/2)→O(1/2)` nonzero; `O→O(1)` | equal-slope stable: isomorphism, kernel 0; `O→O(1)`: torsion cokernel, leaves the fixed-slope category | Agrees with §2.3's restriction to one slope |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.1 (l. 376) | VectorBundlesAndIsocrystals §4.2, Geometric classification | yes, head l. 974 | yes | semistable slope λ is `O(λ)^m` |
| §2.1 | VectorBundlesAndIsocrystals §4.1, Fixed-slope category | yes, l. 938 | yes | abelian finite-length, saturated kernels |
| §2.1 | VectorBundlesAndIsocrystals §4.2, Hom and extension calculus | yes, l. 982 | yes | tensor and dual slopes |
| §2.1, §2.2 | RelativeFarguesFontaine §§6.6–6.8, §6.9 | yes | yes | unchanged by this pull request's diff of the citation |
| §2.2 (l. 403) | VectorBundlesAndIsocrystals §4.2 (both units), §4.1 | yes | yes | slope zero gives `O^n` |
| §2.3 (l. 415) | VectorBundlesAndIsocrystals §4.2 (both units), §4.1 | yes | yes | kernels in one slope |
| §2.3, §6.2, §7.2 | MotivesAndAlgebraicCycles §§6.1–6.3 and 6.8 | yes, on main | yes | citation text unchanged |
| Layer 2 Dependencies (l. 511–513) | VectorBundlesAndIsocrystals §4.2, §4.1, §4.2 | yes | yes | same units |
| §6.1 (l. 960) | VectorBundlesAndIsocrystals §6.1, Slope-zero bundles and E-local systems | yes, l. 1642 | yes | exact tensor equivalence, `H⁰` quasi-inverse |
| §6.1 | VectorBundlesAndIsocrystals §6.1, Relative HN filtration | yes, l. 1632 | yes | constant polygon, pro-étale splitting |
| §6.2 (l. 972) | VectorBundlesAndIsocrystals §6.1 (both units) | yes | yes | |
| Layer 6 Dependencies (l. 1086–1087) | VectorBundlesAndIsocrystals §6.1 (both units) | yes | yes | |
| §7.1 (l. 1144), §7.2 (l. 1156) | VectorBundlesAndIsocrystals §6.1 (both units) | yes | yes | |
| Layer 7 Dependencies (l. 1264–1265) | VectorBundlesAndIsocrystals §6.1 (both units) | yes | yes | |
| contracts (l. 2102) | VectorBundlesAndIsocrystals Layers 1, 2; §§4.1, 4.2, 6.1 | yes | yes | Layer 1/2 entries left as layer citations (C01) |

- Folder change since `66d1f26`: 15 lines of `README.md` replaced, all VectorBundlesAndIsocrystals citations; no heading, layer, item, statement or Lean declaration removed, added or renumbered. Since the previously reviewed head the pull request changed only `TauCetiRoadmap/AdicCoefficientsAndComparisons/README.md`, which this README cites nowhere.
- Supplier text: the five cited VectorBundlesAndIsocrystals units (opened at head lines 938, 974, 982, 1632, 1642) are byte-identical at the merge base and the head; they sit under `### 4.1`, `### 4.2` and `### 6.1` as cited.
- Other suppliers this pull request sections: ReductiveGroups is cited here by Layers 1–3 and once as "Layers 5 and 6A" (line 204, a whole-layer citation, Layer 5 still present); no citation breaks.
- Automatic checks, re-run: every substance and form count is 0; dependency check `depcheck: 35 roadmaps, 165 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output; the file declares nothing, so there was no one-tactic probe or `#check` comparison to run.
- Seeded sample: none of the 15 targets falls in a changed or affected passage, and the changed lines carry no source locator; 0 source locators needed checking.
- Pull request text: the other open pull request changing this folder (#5417) merges cleanly and is named in the description's shared-folders list; the description's VectorBundlesAndIsocrystals counts for Layers 1, 4 and 6 (3, 3, 7 sections) match the head.
- Outside the folder: the 86 other changed files are READMEs of folders this pull request owns.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared. The first two supply this roadmap (§§0.6–2.12; §§HS2.12, HS2.15); the "admissible pairs" of PadicHodgeTheoryPartII are `(b,μ)` pairs, a different object.

Source independence: changed passages only; the 15 changed lines are supplier citation lists with no prose from any source, so 0 passages needed comparing; largest share of locators HKII; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap plans Howe–Klevdal, Admissible pairs and p-adic Hodge structures I and II (2023): the two-lattice CM criterion and transcendence of the de Rham lattice (I), and the bi-analytic Ax–Lindemann theorem (II). Rests on the README's summary and its HKI and HKII citations.

## Not verifiable

- The description's tree-wide counts from `check_sections.py --all` (48 unsectioned → 0, 3188 → 3142 unresolved) were not recomputed; no sentence about this folder depends on them.

Automatic checks set aside as false positives: the check for changes outside the folder, run by hand, flagged the 86 other roadmap READMEs this pull request changes; each lies in a folder the pull request owns, so none is a change outside the folder.

## Source issues

- none

## For the human reviewers

- none
