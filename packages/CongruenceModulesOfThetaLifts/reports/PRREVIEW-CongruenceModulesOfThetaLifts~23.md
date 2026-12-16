# Review of CongruenceModulesOfThetaLifts (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/CongruenceModulesOfThetaLifts/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `2eed295`. The pull request rewrites one line of the supplier contracts. The old line called MetaplecticAutomorphicForms §3.14 "unramified unitary theta correspondence", but that is the title of ThetaKernelsForUnitaryDualPairs §3.21a. The new text gives the actual content of §3.14 (the small theta lift for the type-II pair `GL_m × GL_n` is zero or irreducible, and injective where it is nonzero) and sends the parameter relation at split places to §3.21a (iii). Both sections say this on `main`, and it matches how 7.5 (1) uses them. Accepted with no finding. There is one small correction and one format note, both about untouched text and neither blocking. The human reviewers have three points to look at, all about scope and licence.

## C01 — Untouched text: the module docstring of `Suggested.lean` says the pinned Tau Ceti lacks algebraic modular forms on adelic unitary groups, their Hecke algebras and congruence modules, but it has all three

A reader who trusts the docstring will rebuild carriers that the pinned library already has. The sentence in question is in the second paragraph of the docstring: "neither has algebraic modular forms on adelic unitary groups, their Hecke algebras, … or congruence modules of Hecke modules". At the Tau Ceti pin:

- `TauCeti.FramedHermitianSpace.algebraicModularForms` (`TauCeti/NumberTheory/NumberField/CMField/UnitaryGroup/AlgebraicModularForm.lean`) defines algebraic modular forms on a hermitian space over a CM field with an adelic frame. For a definite frame these are Gross's forms.
- `Subgroup.heckeAlgebraAwayFromLevel` (`TauCeti/RepresentationTheory/HeckeAlgebra/AwayFromLevel.lean`) is the Hecke algebra acting on the level spaces.
- `AlgHom.congruenceModule` (`TauCeti/RingTheory/CongruenceModule/Basic.lean`) is the congruence module of a module over an augmented algebra. Its docstring names Hecke modules as the intended use.

The conclusion of the docstring still holds. The pin has no Galois representations attached to eigensystems of unitary groups, no crystalline representations and no Bloch–Kato finite classes, so none of the four headlines can be stated. The fix is in a separate pull request: name these three declarations in that sentence, and say that the headlines still lack the Galois representations, the Bloch–Kato local conditions, `Ш¹(E, ℓ, e)` and the chain data.

## N01 — Untouched text: Layer 7, Dependencies, line 1771

"and on main" is process wording that will go out of date. "and outside this family" says the same thing.

<details><summary>What was checked</summary>

- Automatic checks: all passed on this head. The check that every supplier comes earlier in the merge order and that no two roadmaps supply each other read 38 roadmaps and 158 supplier edges and found no problem, so this roadmap cites no later supplier and sits in no cycle. `Suggested.lean` is unchanged and declares nothing. It elaborates with exit 0 and no output.
- Previous review: it reviewed this folder as changed by another open pull request, and had no finding. Its C01 is not applicable here. It was about how that pull request re-pointed the AutomorphicGaloisRepresentationsPartII citations and about its description. At this head those lines (451, 1982–1984) are `main`'s text, untouched, and a layer citation still reaches its sections. Its N01 (untouched text, "and on main") is not repaired and is N01 above.
- Record: no heading, layer, section or Lean declaration is removed, added or renumbered.
- Pull request text: the description's entry for this roadmap ("Glosses of cited sections made to match them: MetaplecticAutomorphicForms §3.14 (type-II theta input)"), its statement that no section is added, renumbered or relabelled, and its statement that the corrected text cites only sections on `main` all hold for this folder. ThetaKernelsForUnitaryDualPairs is already a supplier (line 1886), so no supplier is added.
- Outside the folder: every file the pull request changes lies in a folder it names as its own. No file of the family index changes.
- Other open pull requests: the one splitting the family's published theory into general roadmaps has the same new line at its head. The one dividing large layers into sections keeps `main`'s old line and changes only lines 1982–1984 of this README, so the two heads do not conflict in this file.
- Seeded sample: none of the sampled targets falls in the change, which affects only 7.5 (1). None was re-read. The README flags no locator as unverified.
</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| New gloss of MetaplecticAutomorphicForms §3.14 (line 2002) | §3.14 on `main`, at the merge base and at this head (identical) | §3.14: `GL_m×GL_n`; small theta is zero or irreducible, injective where nonzero; Mínguez's unequal-rank formula is "an additional input". Gloss: the same three clauses | holds | none |
| Negative control: the old gloss "§3.14 (unramified unitary theta correspondence)" | titles of MetaplecticAutomorphicForms §§3.14, 3.20–3.22 and ThetaKernelsForUnitaryDualPairs §3.21a | §3.14 is "Type-II theta input"; "unramified unitary theta correspondence" is the title of ThetaKernelsForUnitaryDualPairs §3.21a | old gloss was wrong; repaired | none |
| Mathematics of §3.14 as glossed | `GL_1 × GL_1` on `S(F)`; Howe duality for type II (Mínguez 2008) | lift of a character `χ` is a character again: nonzero, irreducible, and determines `χ` | holds | none |
| 7.5 (1) at an unramified split place via §3.21a (iii), `n = r`, `d = r+t` | general `t`; `t = 1` | lift has parameter `(cα_1…cα_r, χ_V(ϖ)q^{(t−1)/2},…,χ_V(ϖ)q^{−(t−1)/2})`: a twist of `Σ` plus a length-`t` segment, i.e. `Σ ⊞ μ[t]` up to twist; `t=1` gives `χ_V(ϖ)` alone | holds | none |
| 7.5 route: twists in rank `n = r+t` | `r=1, t=3, c=2` | `(t−1)/2−(c−1)−(n−1)/2 = 1−1−1.5 = −1.5`; `−r/2−(c−1) = −0.5−1 = −1.5`; cuspidal block `−(n−r)/2 = −t/2` | holds | none |
| `Suggested.lean` docstring: carriers missing at the pin | Tau Ceti pin `f98bd9c` | has `FramedHermitianSpace.algebraicModularForms`, `Subgroup.heckeAlgebraAwayFromLevel`, `AlgHom.congruenceModule`; no Galois representations of eigensystems, crystalline representations or `H¹_f` | partly out of date; headlines still not statable | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, MetaplecticAutomorphicForms entry (line 2002) | MetaplecticAutomorphicForms §3.14 | yes, on `main` (same at the merge base) | yes: zero-or-irreducible and injective small theta for the oriented split pair | changed line |
| Exact supplier contracts, MetaplecticAutomorphicForms entry (line 2005) | ThetaKernelsForUnitaryDualPairs §3.21a (iii) | yes, on `main` and at this head (the pull request changes that README only at line 1528) | yes: split case through the type-II model of MetaplecticAutomorphicForms §3.14; parameter of `π′` given by `c α_i` and a segment of length `d − n` | changed line |
| 7.5 *Needs* (line 496, unchanged, uses the changed gloss) | MetaplecticAutomorphicForms §3.14 and ThetaKernelsForUnitaryDualPairs §3.21a | yes, both | yes, as above; §3.21a (iv) supplies that the lift is unramified | consistent with the new gloss |

- Headline theorems (from the `Suggested.lean` docstring and the README summary): 7.10c/7.11, 7.8 (2), 7.7b, 7.16. None can be stated at the pins (see C01 for what is still missing), and the file states nothing. It has no declarations, so there was no `#check` comparison and no one-tactic probe.
- Downstream use (incremental review, so only the clause the change glosses): 7.5 (1) at split places. Small theta zero or irreducible → MetaplecticAutomorphicForms §3.14. Unramified parameter relation → ThetaKernelsForUnitaryDualPairs §3.21a (iii). Lift unramified → §3.21a (iv). Galois representation → 7.4 with BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1.
- Cross-roadmap citations resolved: 2 in the changed lines (MetaplecticAutomorphicForms §3.14, ThetaKernelsForUnitaryDualPairs §3.21a (iii)), plus the matching entry for §3.21a at line 1886.
- Library declarations opened at the Tau Ceti pin: 3 (C01), in the three files named there. Also searched the pin for crystalline, de Rham and Bloch–Kato carriers, and for Galois representations of unitary eigensystems: none found.
- Source locators checked against the text: 0. The changed lines cite only supplier sections.
- Automatic checks: all passed. Dependency check: `depcheck: 38 roadmaps, 158 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: exit 0, no output.
- Overlap check: read the scope of LengthBoundsInPadicFamilies, ThetaChainsOnDefiniteUnitaryGroups, RowTowerAndRallisIdentities, ThetaChainsAndFrobeniusPrimeSums and GluedTargetAndDivisionInequality. The change adds no object, so nothing new is shared. The type-II correspondence stays with MetaplecticAutomorphicForms §3.14 and the unramified unitary correspondence with ThetaKernelsForUnitaryDualPairs §3.21a. No open pull request drops an id this README cites.
- Source independence: changed passages only. 4 added lines compared with 0 sources: they gloss two supplier sections of this project and contain no source text, so nothing is shared. Largest share [FormalProof], 88 bracketed citations against 2 for [Announcement]; [FormalProof] is a Lean repository cited by file path. Contents not compared, since no layer is added, removed or reordered.
- Research link: the targets bound congruence modules of theta lifts between definite unitary groups, in the line of Ribet (1976) and Hida (1981), with Bloch–Kato (1990) and Bellaïche–Chenevier (2009), as steps of Alpöge's announced proof (2026) of the Riemann hypothesis for Dirichlet L-functions. This rests on the README's summary and References.

## Not verifiable

- none in the changed lines. The sampled targets lie outside the change and were not re-read.

## Source issues

- none

## For the human reviewers

- Scope: the README's main references are [FormalProof] (a Lean repository) and [Announcement] (Alpöge, 2026); neither is refereed (README, References).
- Licence: [FormalProof] is a Lean repository whose licence was not read; the copy consulted is the one the operator holds.
- Not tested: wording and arrangement were not compared with [FormalProof], which holds most of the locators. The change adds no source-derived prose and no layer.
