# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `66d1f26`. The change re-points 15 lines of VectorBundlesAndIsocrystals citations from "Layer 4" and "Layer 6" to the section ids this pull request gives that supplier. Each one lands on the section holding the cited unit (§4.1, §4.2 or §6.1), and the units' statements are unchanged. There is no finding. One small correction concerns the description: one of its sentences does not hold for this folder, where the Layer 1 and Layer 2 citations of the same supplier were left as layer citations. One further small correction and one format note concern untouched text and are carried from the previous review. None blocks, and nothing is left for a human to decide.

## C01 — The description says title citations now name their section, but this folder still cites VectorBundlesAndIsocrystals Layers 1 and 2 by unit title

The description says: "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations". A reader would take this to mean every remaining layer citation in this README names more than one section. That is not so. This pull request also numbers VectorBundlesAndIsocrystals Layer 1 (§§1.1–1.3) and Layer 2 (§§2.1–2.4), yet nine places here still cite one unit of those layers by title under "Layer 1" or "Layer 2". They are the *Needs:* lines of 1.1, 1.4 and 1.5 (lines 204, 270, 282), the Layer 1 Dependencies (lines 326–327, 338–339), the Mathlib contract (line 2031) and the changed "Consumed sections" line (line 2102). On line 2102 the Layer 4 and 6 entries were converted and the Layer 1 and 2 entries beside them were not. At this head, "Dieudonné–Manin classification of finite isocrystals" and "Tensor and dual calculus for isocrystals" lie in §1.1, "The exact tensor isocrystal-to-bundle functor" in §2.1, and "Slope-sensitive cohomology of standard bundles" in §2.2. The layer citations are still valid, since a layer reaches every section.

Either of two edits would fix it. One is to convert these nine places as was done for Layers 4 and 6 (`VectorBundlesAndIsocrystals §1.1, Dieudonné–Manin …`, `§1.1, Tensor and dual calculus …`, `§2.1, The exact tensor isocrystal-to-bundle functor`, `§2.2, Slope-sensitive cohomology …`). The other is to qualify the sentence, for example: "…now name that section, except citations of VectorBundlesAndIsocrystals Layers 0–2, which stay layer citations".

## C02 — Untouched text: eight supplier gaps inherited from `main` are still declared

The README still declares the following gaps, each with a "What … must provide" contract:

- `gap:adjoint-kernel-and-orbit-differential` (lines 189, 2056)
- `gap:strict-field-serre-openness` (583, 2144)
- `gap:ordinary-katz-igusa-monodromy` (1925, 1933, 1943, 1977, 1993, 2192)
- `gap:localized-period-module-descent` (2048)
- `gap:observable-subgroup-embedding` (2058)
- `gap:rational-rigidified-bkf-modifications` (2136)
- `gap:arbitrary-field-full-rank-de-rham` (2146)
- `gap:basic-hodge-type-uniformization` (2200)

The repair is the same for each, in a separate pull request: state it as a new section at the end of the named supplier layer and cite it, or state it here if it is special to this roadmap.

## N01 — Untouched text: the README cites sources by line numbers of a text extraction (112 occurrences, such as "HKI line 512" on line 27), and library declarations by file line numbers (lines 2030 and 2037)

A reader holding the arXiv version cannot resolve the extraction line numbers. Each one stands beside a theorem, section or printed-page locator, so it can simply be deleted. The library line numbers ("lines 111, 130 and 136", "line 138") are correct at the pins but will drift; the declaration name and file are enough.

## Verified sound

Previous review: it raised no finding. Its C01 (§0.5 reaching the completed field only through PadicPeriodRings §§2.1 and 2.8) has been repaired on `main`: lines 157, 167, 2082 and 2084 now cite PadicPeriodRings §§1.1–1.2 and 1.9. Its C03 (library commits that were not the pins) has also been repaired on `main`: line 2028 gives `9a422c5…` and line 2037 gives `f98bd9c…`, which are the manifest's pins. Its C02 (inherited gaps) and N01 (extraction line numbers) are not repaired. They lie in untouched text and are carried above as C02 and N01.

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| VBI §4.2 Hom/Ext calculus, used by §§2.1–2.3 | `(λ,μ)=(0,0),(1,0),(1/2,1),(1/2,1/3)` | `Hom(O,O)=Q_p`, `Ext¹=H¹(O)=0`; `Hom(O(1),O)=H⁰(O(−1))=0`; `O(1/2)^∨⊗O(1)`: `2·1/2=1` copy of `O(1/2)`, rank 2=2; `2·3/6=1` copy of `O(−1/6)`, rank 6=6 | Agrees with §4.2's vanishing ranges and multiplicity formula |
| VBI §4.2 classification, used by the Check of §2.2 | `O(1)⊕O(−1)` | rank 2, degree 0, HN slopes `(1,−1)`; slope-0 semistable rank 2 is `O²` with `H⁰=Q_p²`; here `H⁰(O(1))` is infinite-dimensional over `Q_p` | Not `O²`, so not admissible, as the Check says |
| §2.1 Tate weight via VBI §4.2 | `Q_p(n)`, lattice `Fil^{−n}=t^{−n}B_dR+` | modification is `O(n)`, slope `n`; `−w/2` with `w=−2n` gives `n` | Agrees |
| VBI §6.1 slope-zero equivalence, used by §6.1 | `Y=Spd C ⊔ Spd C`, rank 1 | local-system Homs `Q_p×Q_p`; `H⁰(X_Y,O)=` continuous `Q_p`-valued functions on two points `=Q_p²`; neutral-pair morphisms are maps of the one fixed `W` | Agrees: §6.1's disconnected-base Check holds and is consistent with the equivalence |
| VBI §4.1 fixed-slope category, used by §2.3 | `O(1/2)→O(1/2)` nonzero; `O→O(1)` | stable equal slope gives an isomorphism (kernel 0); `O→O(1)` has torsion cokernel and leaves the fixed-slope category | Agrees with §2.3's restriction to one slope |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.1 (l. 376) | VectorBundlesAndIsocrystals §4.2, Geometric classification | yes, head l. 974 | yes | semistable slope `−w/2` is a sum of `O(−w/2)` |
| §2.1 | VectorBundlesAndIsocrystals §4.1, Fixed-slope category | yes, l. 938 | yes | slope calculus on graded pieces |
| §2.1 | VectorBundlesAndIsocrystals §4.2, Hom and extension calculus | yes, l. 982 | yes | tensor and dual slopes |
| §2.1, §2.2 | RelativeFarguesFontaine §§6.6–6.8, §6.9 | yes, l. 2018–2133 | yes | modifications are `B+`-lattices, tensor-exact gluing |
| §2.2 (l. 403) | VectorBundlesAndIsocrystals §4.2 (both units), §4.1 | yes | yes | slope zero gives `O^n`, `V_et=H⁰` |
| §2.3 (l. 415) | VectorBundlesAndIsocrystals §4.2 (both units), §4.1 | yes | yes | saturated kernels in one slope |
| §2.3, §6.2, §7.2 | MotivesAndAlgebraicCycles §§6.1–6.3 and 6.8 | yes, on main l. 1166–1279 | yes | neutral reconstruction over a field |
| Layer 2 Dependencies (l. 511–513) | VectorBundlesAndIsocrystals §4.2, §4.1, §4.2 | yes | yes | same units |
| §6.1 (l. 960) | VectorBundlesAndIsocrystals §6.1, Slope-zero bundles and E-local systems | yes, l. 1642 | yes | defines `omega_et` |
| §6.1 | VectorBundlesAndIsocrystals §6.1, Relative HN filtration | yes, l. 1632 | yes | constant-slope local triviality |
| §6.2 (l. 972) | VectorBundlesAndIsocrystals §6.1 (both units) | yes | yes | kernels and images as families |
| Layer 6 Dependencies (l. 1086–1087) | VectorBundlesAndIsocrystals §6.1 (both units) | yes | yes | same units |
| §7.1 (l. 1144), §7.2 (l. 1156) | VectorBundlesAndIsocrystals §6.1 (both units) | yes | yes | constant-slope modified families |
| Layer 7 Dependencies (l. 1264–1265) | VectorBundlesAndIsocrystals §6.1 (both units) | yes | yes | same units |
| contracts (l. 2102) | VectorBundlesAndIsocrystals Layers 1, 2; §§4.1, 4.2, 6.1 | yes | yes | Layer 1/2 entries left as layer citations (C01) |

- Folder change since `66d1f26`: 15 lines of `README.md` replaced, all of them VectorBundlesAndIsocrystals citations. No heading, layer, item, statement or Lean declaration was removed, added or renumbered (13 layers kept).
- Supplier text: the bodies of the seven cited VectorBundlesAndIsocrystals units are byte-identical between the merge base and the head, apart from the *Needs:* lines of two Layer 2 units, which were re-pointed. The cited ids of RelativeFarguesFontaine, BunGAndNewtonStrata, AInfCohomology, HeckeStacksAndLocalShtukas and VStackSheavesAndLisseCategories all exist at the head and at the base. ReductiveGroups is cited here only by Layers 1–3, not by the Layer 5 that this pull request sections.
- Pull request text against this head: VectorBundlesAndIsocrystals has 8/3/4/3/3/7 sections in Layers 0/1/2/3/4/6, as the description lists. The pull request changes 87 READMEs and no other files, as stated. The other open pull request that changes this folder (#5417) merges cleanly with this one and is named in the merge-order paragraph.
- Automatic checks, re-run: all substance checks pass. Dependency check: `depcheck: 35 roadmaps, 165 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output. The file declares nothing, so there was nothing to run the one-tactic probe or a `#check` comparison on.
- Seeded sample: none of the 15 targets falls in a changed or affected passage, and the changed lines carry no source locator.
- Outside the folder: all 86 other changed files are READMEs of folders this pull request owns.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared. BunGAndNewtonStrata and HeckeStacksAndLocalShtukas supply this roadmap (§§0.6–2.12, §§HS2.12, HS2.15). The "admissible pairs" of PadicHodgeTheoryPartII are `(b,μ)` pairs owned by PadicHodgeTheory, a different object.

Source independence: changed passages only. The 15 changed lines are supplier citation lists and contain no prose from any source, so 0 passages needed comparing. Largest share of locators: HKII, about 70 of 102 parenthesised locators. The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the roadmap plans Howe–Klevdal, Admissible pairs and p-adic Hodge structures I and II (2023): the two-lattice CM criterion and transcendence of the de Rham lattice (I), and the bi-analytic Ax–Lindemann theorem with Hodge–Tate period-image density (II). Rests on the README's summary and its HKI and HKII citations.

## Not verifiable

- The description's counts from `check_sections.py --all` (48 unsectioned → 0, 3188 → 3142 unresolved) cover the whole tree and were not recomputed. No sentence of this folder depends on them.

Automatic checks set aside as false positives: the check for changes outside the folder, run by hand, flagged the 86 other roadmap READMEs this pull request changes. Each lies in a folder this pull request owns, so none is a change outside the folder.

## Source issues

- none

## For the human reviewers

- none
