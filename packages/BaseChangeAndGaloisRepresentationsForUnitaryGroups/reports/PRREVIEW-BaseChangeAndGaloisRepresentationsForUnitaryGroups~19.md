# Review of BaseChangeAndGaloisRepresentationsForUnitaryGroups (pull request #4880 at e0cd262)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `a7c9b7b`. Accepted, with no finding: the change re-points four citations of NoncommutativeAndEquivariantIwasawa from §F.6 to §F.6.3, and that subsection, as this pull request writes it, states that a de Rham representation is potentially semistable over every complete discretely valued field of mixed characteristic with perfect residue field, which covers the finite extensions of `ℚ_p` that 15.1 uses. There is one small correction (another open revision edits the adjacent lines and no order is stated) and one format note, neither blocking; one point is left for the human reviewers.

## C01 — This change and the open revision "Divide the remaining large layers into sections" (#4629) edit adjacent lines of 15.1, and neither says which goes first

Whichever merges second meets a conflict in this README, and a mechanical resolution could lose the new §F.6.3 citation. In the Route of 15.1 the other revision rewrites line 871 (the citation of AG2.6 *Polarized admissibility at the coefficient prime* becomes §AG2.6.3) while this change rewrites line 872 (§F.6 → §F.6.3); in the *Needs* line of 15.1 the other rewrites line 925 and this one line 926. The other head still reads "§F.6" and "§F.6, stage 3" at all four places. The two changes are compatible in content: each keeps the other's citation. Would the description say which of the two is rebased on the other (for instance "merge before #4629, which then takes §F.6.3 at its four citations of NoncommutativeAndEquivariantIwasawa")?

## N01 — The *Needs* line of 15.1 (line 927) keeps "stage 3:" after the new §F.6.3

The supplier contract (line 1165) dropped "stage 3" when it took the subsection number; the *Needs* line now gives both. The supplier still speaks of "stages 1–3" for §§F.6.1–F.6.3, so nothing is wrong; "(a de Rham representation is potentially semistable)" alone would match the contract.

## Previous findings

- none: the previous report raised no finding. Its two format notes and its question concern passages that are not in this head's text (the declaration names it cites and the sentence of 14.2 it quotes do not occur in this README); nothing is carried.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 15.1 Route, first sentence: de Rham ⇒ potentially semistable (§F.6.3), then `N = 0` ⇒ potentially crystalline (lines 869–872) | `V = ℚ_p(1)`; `V_p` of a Tate curve over `ℚ_p`; `K = E_w` finite over `ℚ_ℓ` | `ℚ_p(1)`: de Rham, semistable, `N = 0`, crystalline. Tate curve: de Rham, semistable, `N ≠ 0`, not potentially crystalline, so `N = 0` is needed. Finite `K/ℚ_ℓ` has perfect residue field | §F.6.3 at this head proves the equivalence for every finite-dimensional representation over every such `K`, `p = 2` included; step holds | none |
| Supplier contract, NoncommutativeAndEquivariantIwasawa (line 1165) | README sentence against §F.6.3 at this head | README: finite extension of `ℚ_p`. Supplier: complete discretely valued, mixed characteristic, perfect residue field. First is a case of the second | contract is a special case of what is supplied | none |
| §F.6 against §F.6.3 as the place of the statement | §F.6.1, F.6.2, F.6.3, F.6.4 at this head | F.6.1 field Robba and étale realization; F.6.2 slopes and monodromy; F.6.3 differential lattice and semistabilization; F.6.4 assumes potential semistability | F.6.3 is the only subsection that proves it | none |
| 15.1, `N = 0` and potentially crystalline via PadicHodgeTheory §5.3 (lines 881, 913, 926; untouched, supplier changed by this pull request) | §5.3 at this head | §5.3: for potentially semistable `V`, potentially crystalline iff `N = 0`; restriction and tensor compatibility of `D_pst` imported from §F.6.4 | still supplies what 15.1 cites | none |
| Layer 15 Dependencies (line 970) against the *Needs* line of 15.1 | the supplier ids of both lines | both list AG2.0, AG2.2, AG2.3, AG2.6, §2.43, §5.3, §F.6.3, §R02.4.6, §§6.24, 10.20, §6.3, SR.5.2, §§2.4–2.6, InductionRestriction 3 and 5 | agree | N01 |

- **Source locators checked against the text: 0.** The changed passages carry no source locator; the sampled target 15.1 is the only one that falls in the change, and its changed part is the supplier citation.
- **Cross-roadmap citations resolved: 2**, at this head: NoncommutativeAndEquivariantIwasawa §F.6.3 (heading "Embedded differential lattice and semistabilization", four citations, all re-pointed; no bare "§F.6" remains in this README); PadicHodgeTheory §5.3 (heading "Potentially semistable periods and Fontaine's recipe"). On `main` the supplier has §F.6 only, with the statement as its "stage 3": the new id is this pull request's own.
- **Library declarations opened at the pin: 0**; the change names none.
- **Record:** against the merge base no heading is removed or retitled and no layer is added, removed or reordered; `Suggested.lean` is unchanged.
- **Pull request text:** the title and description describe the change to the p-adic Hodge theory roadmaps; no sentence concerns this folder and none is contradicted by it. The folder's change is a consequence of the new subsections of §F.6, which the description names by "NoncommutativeAndEquivariantIwasawa §F.6".
- **Outside the folder:** 19 files, all in the roadmap folders the pull request revises; none elsewhere.
- **Dependency check:** `depcheck: 36 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Elaboration and automatic checks:** `lake env lean` on `Suggested.lean` exits 0 with no message (a module docstring only: no declaration, so no one-tactic probe and no signature comparison); every automatic check passed.

Overlap check: read LocalFactorsOfTwistsAndTypes, FiniteReductiveGroups, CongruenceModulesOfThetaLifts (as listed closest; the change adds no object and no statement); nothing shared. Two other open pull requests change this roadmap: one merges cleanly with this head, the other conflicts (C01). No open pull request drops an id this README cites.

Source independence: changed passages only; 4 passages (the four citations of §F.6.3) compared with 0 sources: they are citation strings and one contract sentence of the roadmap's own, with no source wording to compare; largest share [FormalProof], 32 file-path locators; contents not compared: the change adds, removes and reorders no layer.

Research link: Layers 10 and 14–16 state the explicit depth-zero local Langlands correspondence for `GL_n` (Henniart 1992; Bushnell–Henniart 2005; Harris–Taylor 2001) and properties of the Galois representations of polarized cuspidal representations and definite unitary groups (Caraiani–Scholze 2017; Harris–Lan–Taylor–Thorne 2016; Labesse 2011). Rests on the README's Summary and References.

## Not verifiable

- [FormalProof], the form of 15.1 the family uses (`UpperTheory.GalStar.AboveB`, lines 862–864): not reread; the change does not touch it.
- Berger's theorem that de Rham representations are potentially semistable, at the generality of §F.6.3: the supplier's locators were not opened; they belong to the review of that folder.

## Source issues

- none

## For the human reviewers

- Not tested: [FormalProof], the source with the largest share of the README's locators (32 file paths), was not read in this round; the 8 changed lines cite no source, so wording and arrangement were not compared with it.
