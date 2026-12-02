# Review of CongruencesOfTwistedThetaLifts (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 102 changed lines since `3bbfe1e`. The change renames the module `Sha_e(O, ν)` of 4.1 (1) from odd classes to odd cocycles in the Summary, the table of symbols, Layers 4, 6 and 8 and the scope list, and quotes the new title of IdelicReciprocityCountsAndCyclotomicClassGroups §11.3. I checked every changed word against the diff, every statement it touches against §§10.1, 10.7 and 11.3 of that roadmap and GaloisRepresentationsOfUnitaryEigenforms §9.2, and the description against the head. Accepted, with no finding and no small correction. There are two format notes about untouched text, neither blocking, and the family's scope fact remains for the human reviewers.

## N01 — Untouched text: two source citations in 6.5 and 8.1 give no theorem

In the paragraph "In standard terms" of 6.5 (lines 1536–1537), "(Bellaïche and Chenevier (2009); Urban (2001))" would point to the results meant if it named them: Theorem 1.5.5 of the first (numbering of the arXiv version, BellaicheChenevier2009 line 1462) and Theorem 3.5 of the second (Urban2001 line 1057, p. 27). The *Origin* of 8.1 (line 1811) would likewise name the theorem of Chenevier and Harris (2013) that gives `R^c ≅ R^∨ ⊗ cyc^{1−n}`.

## N02 — Untouched text: 8.5 (b) could name Mathlib for `Ext¹_{O[G]}(O, B^d) = H¹(G, B^d)`

For an abstract group `G`, as in 8.5 (b) (line 2023), this identification is Mathlib's `groupCohomologyIsoExt` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean`, line 202). Naming it there and under the supplier contracts would tell an implementer where it comes from.

## Previous review

The previous review, of the head of the pull request that added Layer 8, had no finding and no small correction; its three format notes concern text this change does not touch.

- N01 and N02 are not addressed. The passages stand as before (6.5 lines 1536–1537, 8.1 line 1811, 8.5 (b) line 2023), so they are kept above as untouched-text notes.
- N03 (anchors for the former titles of Layer 4, 4.1 and 4.2) is dropped. Those titles changed in a pull request that has since merged, this change retitles no heading of this folder, and no README or umbrella file links to an anchor of this README.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.1 (1), renamed: definition of `Sha_e(O, ν)`, the odd cocycles | clause-by-clause comparison with GaloisRepresentationsOfUnitaryEigenforms §9.2 (odd module) and Idelic §10.1 (1); `e = 0` | Same four conditions in all three; at `e = 0` no parity is imposed, so `Sha_0 = Hom(Cl(E), O/ℓ^ν)`, as in both suppliers | agrees; "odd" is a label, and the definition states the `e = 0` case |
| 4.1 method and 8.6 Check: for `ℓ` odd, `e > 0`, `z ↦ [z]` is injective on the odd cocycles | coboundary `b = (χ^e − 1)y₀`, `χ = cyc⁻¹`; `ℓ = 2`, `e = 1`, `μ_16 ⊂ E` | `b^c = b`, so an odd `b` has `2b = 0`, so `b = 0` for `ℓ` odd. For `ℓ = 2` at `ν = k₀ + 1`, `b ∈ {0, 2^{k₀}}` and `b = −b ≠ 0` | holds; the hypothesis "`ℓ` odd" is needed |
| 8.6 (c), changed sentence: for `S = ∅`, even cocycles mod coboundaries and odd cocycles are the two parts of one group | `ℓ` odd, `e > 0`; action of `c` | `c·z = χ(c)^e z^c = (−1)^e z^c`; `Ev/B¹ ≅ H^+` (8.6 (a), (b)); `Sha_e ≅ H^−` (§11.3 (b)); `H = H^+ ⊕ H^−` | holds; `e = 0` is excluded by the sentence |
| 4.4 method: the even part is an even cocycle and the odd part is counted by the odd cocycles | `c ± c^c` | `(c + c^c)^c = c + c^c`, `(c − c^c)^c = −(c − c^c)`, `2c = (c + c^c) + (c − c^c)` | holds |
| 6.1 (a), retitled the odd cocycle bound: `o_D ≤ 2^(4(N_c+t+3)^27)·h_E` bounds `Sha_e` for every `ℓ` and `e < t` | against Idelic 10.7 at head; `E = ℚ(√−23) ⊂ ℚ(ζ_23)`, `ℓ = 3`, `e = 0` | Same bound with `N = N_c`. `Sha_0 ≅ ℤ/3`, length 1 = `v_3(h_E)` (10.7 (a)). Normalised length `= length_O/e_O` against `v_ℓ = v_O/e_O` | agrees |
| *Needs:* parentheticals of 4.1, 4.4 and 6.1, reworded | against Idelic §§10.1, 10.7 at head | Conditions (unramified off `ℓ`, `I_A` if `e = 0`, `D_A ∩ ker cyc` if `e > 0`, odd if `e ≠ 0`) and quantifiers (every `ℓ`, `O`, `e < t`, `ν`) agree | holds |
| 8.6 *Needs:* quoted titles | Idelic headings at head | §1.4 (line 313) and §11.3 "Odd cocycles, class groups and Selmer groups of classes" (line 2131) match word for word | holds |
| Description: "It changes names only"; five `Suggested.lean` with docstrings only; fifteen headings | word diff of the folder; heading and `.lean` diffs of the pull request | 33 words "class(es)" after "odd" become "cocycle(s)", two of them where "even cocycles and odd classes" becomes "even and odd cocycles"; the rest is rewrapping. 15 retitled headings, 5 `.lean` files with docstrings only, 3 index hunks | holds |
| Headline theorems (2.8, 4.3, 6.5, 6.9, 7.3) | `Suggested.lean` at head | Unchanged; no declaration; the docstring names each headline as not statable, with the missing carrier | unchanged |

- Source locators: none in the changed passages. The seeded sample (1.3, 1.4, 2.2, 3.4, 5.1, 5.2, 5.4, 5.5, 6.3, 6.4, 6.7, 8.2, 8.3, 8.4, 8.7) lies outside the changed and affected passages. None of those sections uses `Sha_e` or cites §§10.1, 10.7 or 11.3. The README flags no locator as unverified.
- Cross-roadmap citations: of the fifteen headings the pull request retitles, this README cites only Idelic §§10.1, 10.7 and 11.3; its one quoted title among them (§11.3, in the *Needs:* of 8.6) matches the head. It has no anchor link. The worker's citation leads list no cross-roadmap citation found nowhere.
- Residual uses: no "odd class" in the folder at head. No roadmap outside this pull request quotes the renamed text of this README.
- Record: the 8 layers of the merge base keep their ids and titles; no heading or item of this folder is removed, retitled or added.
- Library opened at the pin: `groupCohomologyIsoExt`, `Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean` line 202 (for N02).
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Files changed outside the folder: 15, all in this pull request's own folders or the family index.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message. There are no declarations, so there was nothing for `#check` or the one-tactic probe.
- Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, SelmerBoundsForAnticyclotomicTwists and the ShortGRH index (closest on main), and the scope sections of LengthBoundsInPadicFamilies, CongruenceModulesOfThetaLifts and SelmerLengthBoundsAndLocalLifting (open). The renamed module `Sha_e(O, ν)` is owned by GaloisRepresentationsOfUnitaryEigenforms §9.2, recalled in Idelic §10.1. This roadmap recalls it in 4.1 (1), cites both on its *Needs:* line and lists it as not owned. Nothing else is shared.

Source independence: changed passages only; 13 changed passages compared with 3 sources (BellaicheChenevier2009, Urban2001, Minguez2008), none shared (the renamed terms do not occur in them). The largest share of the locators is [ShortProof], a code repository, with 54 citations; the largest published share is BellaicheChenevier2009 (4). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: 6.5 is stated as an analogue of the Ribet-method bounds of a congruence ideal by a Selmer length, Bellaïche and Chenevier (2009) and Urban (2001, Theorem 3.5). Layer 8 relates the route's objects to Bloch–Kato Selmer groups and to the Galois representations of unitary groups of Chenevier and Harris (2013). Rests on README 6.5, 8.1, 8.4 and Urban2001 line 1065.

## Not verifiable

- Chenevier and Harris (2013), cited in the *Origin* of 8.1: not among the texts held. No change bears on it.
- Ownership against open pull requests was checked only for the roadmaps named in the overlap line.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit (README References). The *Origin* lines of the headline theorems 4.3 and 6.9 read "particular to this proof".
- Not tested: the wording of Layers 1–7 against [ShortProof], the source with the largest share of the locators, lies outside this review of the change.
