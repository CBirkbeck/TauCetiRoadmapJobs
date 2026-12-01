# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `ec29acc`, so this round reads the pull request's title and description against this head and checks that the renamings made in sibling roadmaps leave this roadmap's citations true. The title and the description's counts and its bullet for this roadmap agree with the head, and no citation of this README uses a replaced name or a section whose subject moved. Accepted, with no finding, no small correction and one format note carried over; two facts are left for the human reviewers.

## N01 — The *Origin* of 6.1 names Bloch and Kato (1990) with no locator

Unchanged (line 1517; the References entry has none either). The sections 6.1 rests on give one: PadicHodgeRegulators §1.6 cites §3.7, (3.7.1)–(3.7.3), and Proposition 3.8, and SelmerIwasawaCohomology §4.9 cites §3.7 and Proposition 3.8, pp. 352–359. Citing the same place in 6.1 (and Proposition 3.8 in 6.2) would let a reader find it.

## Previous findings

- N01 — not repaired: "*Origin:* adapted from the finite local condition `H¹_f` of Bloch and Kato (1990) and the Selmer groups it defines" (line 1517), still without a locator; written again above as N01.
- The previous report had no finding and no small correction.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Title, "in 22 roadmaps" | READMEs of the family at head with a layer "Comparison with the standard theory"; the same at the merge base | 22 at head, 0 at the merge base; 3 roadmaps of the family have none and are not claimed | true |
| Description, "122 sections in all" | subsections of the comparison layer, summed over the 22 | 12+8+2+9+1+9+6+1+8+10+3+9+2+4+4+4+3+5+6+3+9+4 = 122; this roadmap contributes 3 | true |
| Description, "243 in all" paragraphs *In standard terms* | lines opening with the bold label, over the family; merge base | 243 at head, 0 at the merge base; this roadmap has 6 (lines 653, 1106, 1252, 1283, 1328, 1472) | true |
| Description, bullet for this roadmap (Layer 6; 6.1, 6.2, 6.3) | headings at head against the merge base | 4 headings added (Layer 6, 6.1–6.3), 0 removed; subjects: Bloch–Kato Selmer groups, local Tate pairing, inertial types | true |
| Description, the three renamings, against this README | search of this README for the replaced names; headings of the sections it cites | "even classes", "sigma function", route "profinite": 0 uses here. Cited: Congruences §4.1 (auxiliary twists), Galois §5.3 (Hilbert 90, finite ideles), §9.2, §10.7: ids and subjects kept | no citation made wrong |
| Description, "changes … no section number" | sibling headings before and after the change | Congruences Layer 4, 4.1, 4.2, 8.6 and Galois 5.3, 10.8: same numbers, new words only | true for what this roadmap cites |
| 6.2 (a), (d), cited by the description's bullet | `m = 0`; `ψ` equivariant | `m = 0`: every `ψ` is a pairing, cocycle `gψ − ψ = g·y − y` with `y = 1 ⊗ ψ`, crystalline; target `ℤ/1 = 0`, so (d) holds. `ψ` equivariant: cocycle `0` | consistent |

The rows for the untouched statements stand as in the previous review, of `ec29acc`.

- Changed passages in the folder: 0. Files changed outside it since `ec29acc`: 7, all in sibling folders of the family or its index, all the pull request's own; read where this roadmap cites them.
- Cross-roadmap citations resolved again at this head: 13 (CongruencesOfTwistedThetaLifts §§1.1, 1.2, 1.3, 1.5, 3.1, 4.1, 8.4; GaloisRepresentationsOfUnitaryEigenforms §§5.3, 9.2, 10.7, Layer 10; DivisibilityOfThetaDerivatives §§1.5, 1.6).
- Merge base against head: 0 layers removed or retitled, 1 added (Layer 6); 0 Lean declarations changed.
- Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: no output, exit 0; it declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Automatic checks: every check passed on this head; the pull request changes no file outside the ShortGRH roadmap folders.
- The seeded sample does not fall in a changed passage (there is none); no source locator was added.
- Overlap check: read SelmerLengthBoundsAndLocalLifting, CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies (open, as in the previous review), CongruencesOfTwistedThetaLifts, CrystallineRepresentationsAndKisinModules and the ShortGRH index (on `main` and at this head). Comparison of crystalline relations with Bloch–Kato conditions and Selmer groups: owned here (6.1), cited by CongruencesOfTwistedThetaLifts §§1.1, 8.4. `Z_f` against `H¹_f`: CrystallineRepresentationsAndKisinModules §7.5, cited here. Nothing else shared.

Source independence: changed passages only; the folder has none, so 0 passages compared with 0 sources. Largest share [ShortProof], 38 of about 47 locator places; no layer was added, removed or reordered since `ec29acc`, so the arrangement was not compared again.

Research link: the bounds feed Ribet's method in CongruencesOfTwistedThetaLifts; Layer 6 restates them for Bloch–Kato Selmer groups (Bloch–Kato 1990). Nearest published results the README names: Bertolini–Darmon (1994), Mazur–Rubin (2005), Nekovář (2006), Caraiani–Emerton–Gee–Savitt (2022) §3.1. Rests on the README.

## Not verifiable

- Bloch–Kato (1990), named without locator in 6.1 and 4.4: not in the manifest and not opened; nothing changed rests on it.
- The description beyond its first 22,000 characters (from the middle of the bullet on CohomologyOfFunctorsOnTestRings onward, with the section **Follow-ups** and this roadmap's bullet on suppliers) was not read in this round; the previous review confirmed that bullet at `ec29acc`, and the folder has not changed since.

## Source issues

- none

## For the human reviewers

- Scope: about 38 of 47 locator places point to [ShortProof], an unpublished Lean repository at a pinned commit; the *Origin* lines mark most route results "particular to this proof", and no refereed source states them.
- Not tested: wording and arrangement were not compared with [ShortProof], the source with the largest share of locators, in this round; the folder did not change.
