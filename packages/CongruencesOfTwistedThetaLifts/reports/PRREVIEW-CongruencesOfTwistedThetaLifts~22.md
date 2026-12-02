# Review of CongruencesOfTwistedThetaLifts (pull request #3415 at 14d8d67)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review: this folder has not changed since `06d5fff`, so this round reads the pull request's title and description against the head, and the one sentence that a sibling repair added to a section this roadmap cites (IdelicReciprocityCountsAndCyclotomicClassGroups 10.1 (1)). Every sentence of the description that I could test against the diff holds, and 4.1 (1) here agrees with the amended 10.1 (1). Accepted: no finding and no small correction; the two format notes of the previous review, on untouched text, are kept and do not block; the family's scope fact remains for the human reviewers.

## N01 — Untouched text: two source citations in 6.5 and 8.1 give no theorem

In the paragraph "In standard terms" of 6.5 (lines 1536–1537), "(Bellaïche and Chenevier (2009); Urban (2001))" would point a reader to the results meant if it named them: Theorem 1.5.5 of the first (arXiv numbering, BellaicheChenevier2009 line 1462) and Theorem 3.5 of the second (Urban2001 line 1057). The *Origin* of 8.1 (line 1811) would likewise name the theorem of Chenevier and Harris (2013) that gives `R^c ≅ R^∨ ⊗ cyc^{1−n}`.

## N02 — Untouched text: 8.5 (b) could name Mathlib for `Ext¹_{O[G]}(O, B^d) = H¹(G, B^d)`

For an abstract group, as in 8.5 (b) (line 2023), this identification is Mathlib's `groupCohomologyIsoExt` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean`, line 202). Naming it would tell an implementer where it comes from.

## Previous findings

The review of `06d5fff` had no finding and no small correction. Its two format notes concern text that this head leaves as it was (6.5 lines 1536–1537, 8.1 line 1811, 8.5 (b) line 2023); they are kept above as N01 and N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.1 (1), `Sha_e(O, ν)`, against Idelic 10.1 (1) as amended ("the word *odd* refers to the condition for `e > 0`") | clause by clause; `e = 0`; `E = F(i)`, `F = ℚ(√79)`, `ℓ = 3` | Both: unramified outside `ℓ`; inertia if `e = 0`, `D_A ∩ ker cyc` if `e > 0`; `z(g^c) = −z(g)` only for `e ≠ 0`. Example: `3 ∣ h_F`, norm `Cl(E) → Cl(F)` onto, so `Sha_0` has a nonzero hom with `z(g^c) = z(g)` | agrees; the new sentence is true and not vacuous |
| 6.1 (a): `Sha_0(O, ν)` is the everywhere unramified homomorphisms, no parity | against 4.1 (1), 4.1 "In standard terms" and Idelic §11.3 (a) | `Hom(Cl(E), O/ℓ^ν)` in all three, both parities | consistent with the amended 10.1 (1) |
| 8.6 *Needs:* quoted title of Idelic §11.3 (line 2079) | heading at this head | "Odd cocycles, class groups and Selmer groups of classes", word for word | holds |
| Description, table row "odd classes → odd cocycles … CongruencesOfTwistedThetaLifts" | word diff of this folder against the base | 33 "class(es)" → "cocycle(s)", 2 "cocycles" dropped in "even and odd cocycles"; nothing else; no "odd class" left in the family | holds |
| Description: "Fifteen section headings are retitled, and so is the title of CrystallineRepresentationsAndKisinModules" | heading lines of the family's diff | 15 `##`/`###` headings (Crystalline Layer 5, 5.6, 5.8, 5.9; Idelic 10.1, 10.7, 11.3; Norms 7.3; ThetaLiftChains Layer 3, 3.18, 3.19, 3.20, 4.1; Weil 7.4, 8.8) and 2 title lines (README, Lean docstring) | holds |
| Description: "in the five `Suggested.lean` files that change, only module docstrings do" | diff of every `.lean` file | 5 files (Crystalline, Idelic, Norms, ThetaLiftChains, Weil); every hunk lies inside the module docstring | holds |
| Description: "The family index follows in four places" | diff of the family index | chain identity twice (lines 134–135, 277), the Crystalline title and its one-line description (lines 362–364) | holds |
| Description: "'Seesaw' now stands only for the seesaw identity of the literature and for the two steps that … 4.1 states as instances" with the formal proof's names kept in sentences saying what it calls an object | every "seesaw" in the family outside code spans and folder names | Left: the literature's identity (Kudla 1984, MetaplecticAutomorphicForms §6.15), 4.1 (a), (b) of ThetaLiftChains, "[ShortProof] calls …" sentences (Norms 7.3, Weil 7.4, ThetaLiftChains 3.19, 3.20), one roadmap title | holds |
| Description: the four corrected passages and the amended convention | the eight commits after `06d5fff` | Composite Summary, Determinants 5.9, Norms docstring 7.3 (b), Idelic docstring and 10.1 (1), Weil Conventions, Determinants 2.1 (d) rewrap, Crystalline title: each is named in the description | holds |
| Description: no section number, no layer, no declaration changes; the roadmap is a revision of one on main | computed change of this folder | 8 layers kept with ids and titles; 0 headings and 0 declarations removed or added here; 102 lines changed | holds |
| Headlines 2.8, 4.3, 6.5, 6.9, 7.3 | `Suggested.lean` at head | No declaration; the docstring names each as not statable with its missing carrier | unchanged |

The rows of the previous review for untouched statements stand as in that review, of `06d5fff`.

- Source locators checked against the text: 0 new; no passage of this folder changed, so no target of the seeded sample (1.4, 1.5, 2.1, 2.2, 2.5, 2.7, 3.1, 3.4, 3.5, 4.4, 5.1, 5.2, 5.4, 6.3, 7.3) falls in a changed passage. The README flags no locator as unverified.
- Library declarations opened at the pin: 0 new (N02's `groupCohomologyIsoExt` as in the previous review).
- Cross-roadmap citations resolved: Idelic §§10.1, 10.7, 11.3 at this head (headings and the amended 10.1 (1)); GaloisRepresentationsOfUnitaryEigenforms §9.2 unchanged by this pull request.
- Files outside the folder changed since `06d5fff`: 10, all in the family (sibling roadmaps and the family index), each a repair the description names.
- Record: no layer or item of the merge base removed, retitled or renumbered in this folder.
- Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (no declarations, so no `#check` comparison or one-tactic probe applies).
- Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, SelmerBoundsForAnticyclotomicTwists, ShortGRH (index) and IdelicReciprocityCountsAndCyclotomicClassGroups; `Sha_e(O, ν)` is owned by GaloisRepresentationsOfUnitaryEigenforms §9.2 and recalled in Idelic §10.1 and here in 4.1 (1) with both cited; nothing else shared by the change.

Source independence: changed passages only; no passage of this folder changed since `06d5fff`, so 0 passages compared; largest share [ShortProof], a code repository; largest published share BellaicheChenevier2009; no layer added, removed or reordered, so contents not compared.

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
