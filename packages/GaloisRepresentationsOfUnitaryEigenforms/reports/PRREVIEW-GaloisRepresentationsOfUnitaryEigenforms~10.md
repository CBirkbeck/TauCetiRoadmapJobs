# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 70 lines changed since `c985849`, which rename the route's "profinite" rings to `ℤ`-adically profinite rings in 5.1, 5.2, 5.3, 5.7 and 10.8 and change no statement. The renamed definition, the hypotheses of 5.2 (a)–(c), 5.3 and 5.7 (a) and the comparison of 10.8 were checked against the formal proof at its cited commit and by computation, and hold. No finding; one small correction, carried from the previous review (the description's list of newly cited sections of existing suppliers still leaves out three), and one format note. Two points on the route's main source are left for the human reviewers, as before.

## C01 — The description's list of newly cited sections of existing suppliers still leaves out three

The bullet on this roadmap under "What changes" says "Its new text also cites sections of existing suppliers that it did not cite before" and lists EndoscopicTransferAndUnitaryTraceComparison (§§4.9, 6.24, 10.26, 10.30), PotentialAutomorphyInfrastructurePartII (§§3.5, 3.6), PadicHodgeTheory (§5.3) and ArithmeticGaloisRepresentations (§§2.1, 2.4). A reader takes the list as complete, and it is not: the bullet is word for word as the previous review read it. Comparing the section citations of the README at the merge base (`30bd232`) with this head, three more are new. BaseChangeAndGaloisRepresentationsForUnitaryGroups §15.1: the merge base cites §§10.33c, 14.1, 14.2, 16.1 only; the head cites §15.1 in 7.3 (line 1368), 8.2 (lines 1469, 1476), 8.4 (line 1551), on the *Needs:* line of 10.5 (line 1987) and in the list of results taken from other roadmaps (line 2136). PotentialAutomorphyInfrastructurePartII §3.4 and §4.1: the merge base cites §§3.2, 3.3 only; the head cites §4.1 in 9.1 (line 1578) and both in the list of results (lines 2151–2152).

Extending the two entries would settle it: "PotentialAutomorphyInfrastructurePartII (§§3.4, 3.5, 3.6, 4.1)" and, added to the list, "BaseChangeAndGaloisRepresentationsForUnitaryGroups (§15.1)". All three sections are on main under those numbers.

## N01 — The heading of 5.3 changes its words, so its link anchor changes, and no anchor line keeps the old one

The heading of 5.3 on main reads "Hilbert 90 for unitary groups over profinite rings, and for finite ideles"; at this head (line 797) it has "`ℤ`-adically profinite rings", so a link to the old heading no longer lands on the section. No roadmap on main or in an open pull request links to it today (the citations of §5.3 are by number), so nothing breaks; a line `<a id="53-hilbert-90-for-unitary-groups-over-profinite-rings-and-for-finite-ideles"></a>` before the heading would keep the old anchor.

## Previous findings

The previous report (at `c985849`) had no findings (no R01); its one small correction is accounted for here.

- C01 of the previous report — not repaired: the description still reads "PotentialAutomorphyInfrastructurePartII (§§3.5, 3.6), PadicHodgeTheory (§5.3) and ArithmeticGaloisRepresentations (§§2.1, 2.4)", without §§3.4, 4.1 and without BaseChangeAndGaloisRepresentationsForUnitaryGroups §15.1. Written again as C01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 5.1, definition of `ℤ`-adically profinite, and "[ShortProof] calls such rings profinite (`New.IsProfiniteRing`)" | the definition at the cited commit | [ShortProof] `Lib/GaloisRep/BaseChange/Defs` line 72: unique `L`, every `M ≠ 0`, `M ∣ x N − L` eventually along `Filter.hyperfilter ℕ` (contains the cofinite sets) | same object; the name is as cited |
| 5.1 / 10.8: "`𝔽_p⟦t⟧` is profinite and not `ℤ`-adically profinite" | `M = p`; `M` prime to `p`; `x_N = t^N` | `pR = 0`, `R/pR = R` infinite; `MR = R`; `x_N ≡ L mod p` for at most one `N`, a finite set, not in the ultrafilter: no `L` | true |
| 10.8, the equivalence | `0`, `ℤ`, `ℚ`, `ℤ_p`, `Ô`, a finite ring of order `n` | `0`: both hold. `ℤ`: quotients finite, `ℤ → Ẑ` not onto, a sequence tending to a non-integer has no `L`. `ℚ`: `Mℚ = ℚ`, every `L` works, map to `0` not injective. `ℤ_p`: `lim ℤ/p^v`. finite: `nR = 0`, limit `R` | both sides agree in each of the six |
| 10.8, the route (unchanged but for the term) | compatible family `(c_M)`, `x_N` lifting `c_{N!}` | for `N ≥ M`, `M ∣ N!`, so `x_N ≡ c_M mod M` on a cofinite set; meets the set for `L`: `L ≡ c_M` | sound |
| 5.2 (a), (b): "Artinian or `ℤ`-adically profinite"; (c): "finite or `ℤ`-adically profinite" | hypotheses of the three cited declarations | `Lib/GaloisRep/Hilbert90/TameActions` lines 563, 613: `IsArtinianRing R ∨ IsProfiniteRing R`; line 695: `Finite R ∨ IsProfiniteRing R` | the README's hypotheses are the source's |
| 5.3 and 5.7 (a): "`O` `ℤ`-adically profinite" | hypotheses in the cited files | `Hilbert90/UnitaryGroups` lines 270, 346, 373 and `BaseChange/CongruenceLevelMatching` lines 137, 213, 295: `hO : IsProfiniteRing O` | as stated |
| Description: "The \"profinite\" rings … are now `ℤ`-adically profinite. The formal proof's names remain only in the sentences that say what the proof calls an object." | every occurrence of "profinite" in the README (22 lines) | 16 lines `ℤ`-adically profinite; 1 line "[ShortProof] calls such rings profinite"; 3 uses in the literature's sense (5.1, 10.8); 1 profinite topology of `G_E`; 2 declaration names in locators | true |
| Description: "The renaming changes the content of no statement, no section number and no citation in a dependency statement" | the diff since `c985849`, 36 insertions, 34 deletions | every changed line differs by the term or by reflowing; added: the sentence on [ShortProof]'s name and the example `𝔽_p⟦t⟧` in 5.1; 0 section numbers, 0 *Needs:* lines changed | true |

The rows for the untouched statements stand as in the previous review, of `c985849`.

- Changed passages: 70 lines, all in the README (5.1, 5.2, 5.3, 5.7, 10.8); `Suggested.lean` unchanged. No statement, section number or *Needs:* line changes; one heading changes its words (5.3, on main) and one that this pull request adds (10.8).
- Source locators checked against the text: 4 files of [ShortProof] at commit `72fead1` (`BaseChange/Defs`, `Hilbert90/TameActions`, `Hilbert90/UnitaryGroups`, `BaseChange/CongruenceLevelMatching`), 10 declaration lines read; `New.isProfiniteRing_intAdeles` is at `TameActions` line 149.
- Cross-roadmap citations: the sibling roadmaps cite §§5.1, 5.2, 5.3 of this roadmap by number (SelmerBoundsForAnticyclotomicTwists lines 451, 1825; IntegralRepresentationsOfGeneralLinearGroups lines 1004, 1046; IdelicReciprocityCountsAndCyclotomicClassGroups lines 1128, 1149); none uses the word "profinite" for these rings, and no roadmap on main or open links to the old heading of 5.3. For C01: PotentialAutomorphyInfrastructurePartII §3.4 (line 522), §4.1 (line 763) and BaseChangeAndGaloisRepresentationsForUnitaryGroups §15.1 (line 847) on main.
- Files changed outside the folder since `c985849`: 7, all in the family (the index and six files of four sibling roadmaps); none of their changed lines names this roadmap. Nothing changes outside the family's folders.
- Title and description read against this head: the Layer 10 summary (10.8 now "the route's `ℤ`-adically profinite rings with inverse limits of finite rings"), the renaming bullet, the supplier bullet and the sentence on the `Suggested.lean` docstring. One omission: C01.
- Record: the 9 layers of the merge base keep their ids and titles; Layer 10 is added.
- Automatic checks: all passed for this folder with the family's folders counted as the pull request's own. Dependency check: `depcheck: 42 roadmaps, 356 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (exit 0). The file has one `import Mathlib`, a docstring and a namespace and declares nothing, so there is no `#check @name` comparison and no one-tactic probe to run.

Overlap check: read CongruencesOfTwistedThetaLifts, BaseChangeAndGaloisRepresentationsForUnitaryGroups and IdelicReciprocityCountsAndCyclotomicClassGroups as in the previous reviews; the change renames a term and shares nothing new. Shared objects as before: Galois representations of definite unitary groups through `GL_n`, owned by BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 and cited here; the comparison of 9.2's modules of cocycles with Selmer groups, owned here (10.7); Taylor–Wiles data, owned by PotentialAutomorphyInfrastructurePartII §4.1 and cited in 9.1. The notion of a `ℤ`-adically profinite ring is stated in no other roadmap, on main or open. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 2 passages compared with 1 source ([ShortProof]: the definition in 5.1 with the docstring of `New.IsProfiniteRing`, the method paragraph of 5.2 with the header of `Hilbert90/TameActions`). The definition shares the wording of the formula it transcribes (unique `L`, every `M ≠ 0`, `M` divides `x_N − L`), which the mathematics forces; nothing else is shared. Largest share of locators: [ShortProof], some 45 section references. No layer is added, removed or reordered since `c985849`, so the arrangement was not compared again.

Research link: Layer 10 identifies the route's representations, local conditions and Selmer modules with the standard objects of Harris–Taylor (2001), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014), from which 5.9, 7.3, 8.2 and 8.4 are adapted. This rests on the README's *Origin* lines and its supplier sections.

## Not verifiable

- The seeded sample (1.5, 1.6, 2.1, 2.2, 2.4, 4.5, 5.6, 8.1, 8.2, 8.3, 9.3, 10.2, 10.3, 10.5, 10.6) lies wholly in untouched text and was not checked again.
- [ShortProof] was read only at the declarations the changed passages cite; its proofs were not read.
- The description's statements about the 21 sibling roadmaps were not checked; each sibling has its own review.

## Source issues

- none

## For the human reviewers

- Scope: the route's main source, [ShortProof], is a GitHub repository at a fixed commit (README, References), not a refereed text; the opening presents it as a proof of the Riemann hypothesis for Dirichlet `L`-functions. Layer 10 rests on published theory.
- Not tested: [ShortProof], the source with the largest share of locators (some 45), was read only at the declarations of 5.1–5.3 and 5.7; wording elsewhere and the arrangement were not compared with it.
