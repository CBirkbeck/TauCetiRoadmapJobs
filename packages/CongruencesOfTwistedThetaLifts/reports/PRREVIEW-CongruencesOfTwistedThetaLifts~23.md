# Review of CongruencesOfTwistedThetaLifts (pull request #3415 at 59c91a9)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review: this folder has not changed since `14d8d67`, so this round reads the pull request's title and description against the head, which since then merged main and corrected one sentence of a sibling (IdelicReciprocityCountsAndCyclotomicClassGroups 5.1 (2)). Every sentence of the description that I could test against the diff holds, including the new bullet on 5.1 (2) and the count of five corrected passages; this roadmap does not cite 5.1, and its citations of CrystallineRepresentationsAndKisinModules §7.2, which main rewrote, still resolve. Accepted: no finding and no small correction; the two format notes of the previous review, on untouched text, are kept and do not block; the family's scope fact remains for the human reviewers.

## N01 — Untouched text: two source citations in 6.5 and 8.1 give no theorem

In the paragraph "In standard terms" of 6.5 (lines 1536–1537), "(Bellaïche and Chenevier (2009); Urban (2001))" would point a reader to the results meant if it named them: Theorem 1.5.5 of the first (arXiv numbering, BellaicheChenevier2009 line 1462) and Theorem 3.5 of the second (Urban2001 line 1057). The *Origin* of 8.1 (line 1811) would likewise name the theorem of Chenevier and Harris (2013) that gives `R^c ≅ R^∨ ⊗ cyc^{1−n}`.

## N02 — Untouched text: 8.5 (b) could name Mathlib for `Ext¹_{O[G]}(O, B^d) = H¹(G, B^d)`

For an abstract group, as in 8.5 (b) (line 2023), this identification is Mathlib's `groupCohomologyIsoExt` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean`, line 202). Naming it would tell an implementer where it comes from.

## Previous findings

The review of `14d8d67` had no finding and no small correction. Its two format notes concern text that this head leaves as it was (6.5 lines 1536–1537, 8.1 line 1811, 8.5 (b) line 2023); they are kept above as N01 and N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 8.3 (a), line 1942: a lattice is potentially crystalline at a decomposition group exactly when its span over `ℚ̄_ℓ` is, citing Crystalline §7.2 (c), (f) through (d) | §7.2 at this head, after main's rewrite of it | (c): `T` is `V` or a lattice, potential `B_max`-admissibility iff crystalline over some `G_L`; (f): `E′ = ℚ̄_p`, no finiteness; (d): decomposition groups via `j`. Title "Crystalline representations" as quoted | resolves |
| Description: the sentence of Idelic 5.1 (2) "now makes that claim when the image of `Γ` in `G_{ℚ_p}` is open" | the commit after the merge; Crystalline Conventions line 61; trivial `Γ` | Diff: "When the image of `Γ` in `G_{ℚ_p}` is open, a lattice in a class is potentially crystalline". Groups over `G_p` have open image by definition. Trivial `Γ`: image not open, claim no longer made | holds |
| Description: "five passages that it corrects (the last five bullets below)" | bullets of "What changes" | Composite Summary; Determinants 5.9; Norms docstring 7.3 (b); Idelic docstring with 10.1 (1); Idelic 5.1 (2): five | holds |
| Description: this roadmap is affected only by "odd classes → odd cocycles" | this folder's diff against the base; its citations of Idelic | 102 lines, README only; cites Idelic §§1.1, 1.3, 1.4, 4.5, 4.6, 9.1, 10.1, 10.6, 10.7, 11.1, 11.3, never §5.1 | holds |
| Description: "Fifteen section headings are retitled, and so is the title of CrystallineRepresentationsAndKisinModules" | heading lines of the family's diff against the base, after the merge | 15 `##`/`###` headings and 2 title lines (README, Lean docstring) | holds |
| Description: "in the five `Suggested.lean` files that change, only module docstrings do" | diff of every `.lean` file against the base | 5 files, 12 lines changed, all docstring bullets or the title line | holds |
| Description: "The family index follows in four places" | diff of the family index | chain identity twice, the Crystalline title, its one-line description | holds |
| Description: "No section identifies it with a Breuil–Kisin module"; names of the formal proof kept only in "calls" sentences | every "Kisin module", "odd class" and "seesaw" in the family | "Kisin module" left only in two "[ShortProof] calls" sentences and the definition recalled from FiniteFlatGroups; no "odd class"; "seesaw" only for the literature's identity, "calls" sentences, code names, one roadmap title | holds |
| Description: the target list and status files "print the former titles until they are next regenerated" | the family's status file and the generated target list at head | Both still print "the seesaw identity" and "Kisin modules" for 3.20, 5.6, 5.8, 5.9, 7.3 | holds |
| Description: no section number, layer or declaration changes; a revision of a roadmap on main | computed change of this folder | 8 layers kept with ids and titles; 0 headings, 0 declarations removed or added | holds |
| Headlines 2.8, 4.3, 6.5, 6.9, 7.3 | `Suggested.lean` at head | No declaration; the docstring names each as not statable with its missing carrier | unchanged |

The rows of the previous review for untouched statements stand as in that review, of `14d8d67`.

- Source locators checked against the text: 0 new; no passage of this folder changed, so no target of the seeded sample (1.1, 1.2, 1.3, 2.1, 2.4, 2.6, 3.5, 4.1, 4.3, 5.5, 6.5, 7.1, 7.3, 8.6, 8.7) falls in a changed passage. The README flags no locator as unverified.
- Library declarations opened at the pin: 0 new (N02's `groupCohomologyIsoExt` as in the earlier review).
- Cross-roadmap citations resolved: CrystallineRepresentationsAndKisinModules §7.2 (c), (d), (f) and Layer 7 at this head; the headings of Idelic §§1.3, 1.4, 4.5, 9.1, 10.1, 10.7, 11.1, 11.3 at this head.
- Changes outside the roadmap folders of this pull request, against the base: none (the files that differ from `14d8d67` outside the family come from the merge of main).
- Record: no layer or item of the merge base removed, retitled or renumbered in this folder.
- Dependency check: `depcheck: 35 roadmaps, 265 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (no declarations, so no `#check` comparison or one-tactic probe applies).
- Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, SelmerBoundsForAnticyclotomicTwists, ShortGRH (index), IdelicReciprocityCountsAndCyclotomicClassGroups and CrystallineRepresentationsAndKisinModules §7.2; `Sha_e(O, ν)` is owned by GaloisRepresentationsOfUnitaryEigenforms §9.2 and recalled in Idelic §10.1 and here in 4.1 (1) with both cited; potential crystallinity is owned by CrystallineRepresentationsAndKisinModules and PadicPeriodRings and cited here; nothing else shared by the change.

Source independence: changed passages only; no passage of this folder changed since `14d8d67`, so 0 passages compared; largest share [ShortProof], a code repository; largest published share BellaicheChenevier2009; no layer added, removed or reordered, so contents not compared.

Research link: 6.1 (a) is set against the minus parts of class groups given by the main conjecture (Mazur and Wiles 1984; Greither 1992, Theorem 3.2); 6.5 is an analogue of bounds of congruence ideals by Selmer lengths (Bellaïche and Chenevier 2009; Urban 2001). Rests on README 6.1, 6.5 and the texts read.

## Not verifiable

- The description's count of the generated target list (102 areas, 149 roadmaps, 2,705 items): the list was not regenerated in this review.
- The description's account of #3298 (22 roadmaps, three names replaced): that pull request was not read.
- Mazur and Wiles (1984), *Origin* of 6.1, and Chenevier and Harris (2013), *Origin* of 8.1: not read; no change bears on them.
- Ownership against open pull requests was checked only for the roadmaps named in the overlap line.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit (README References); the *Origin* lines of the headlines 4.3 and 6.9 read "particular to this proof".
- Not tested: the wording of Layers 1–7 against [ShortProof], the source with the largest share of the locators, lies outside this review of the change.
