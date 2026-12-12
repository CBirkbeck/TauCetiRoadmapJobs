# Review of BaseChangeAndGaloisRepresentationsForUnitaryGroups (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `f0da4ff`: accepted, with no finding. The change narrows one supplier citation in four places (the Route, the Needs line and the layer Dependencies of 15.1, and the supplier contracts) from NoncommutativeAndEquivariantIwasawa §F.6 to §F.6.3, and that subsection is the one that states that a de Rham representation is potentially semistable. Two format notes are carried from the previous review, neither blocking; four points are left for the human reviewers.

## N01 — Two citations of [FormalProof] give a declaration name without its file

In 10.27 (line 178) `GlobalTheory.T.tateLocalEpsilonFactor_mul_tameChar` and in 14.1 (line 955) `GlobalTheory.Published.GaloisRepOfPolarizedPair` are cited by name only, while every other citation gives the path. The second is in `Development/AbelianVarietyTheory/PublishedTheorems/GaloisGeometry₂/GaloisRepOfPolarizedPair.lean`.

## N02 — In 14.2 (line 1011) "its supercuspidal support" has lost its referent

After "the Weil–Deligne image of 10.29a has `N = 0`", "its" reads as the support of that image. The source's condition is on the support of `π_w`. Would "the supercuspidal support of `π_w`" do?

## Questions for the author

- The Origin label of 13.8a (line 749) still credits the comparison of simple trace formulas for inner forms of unitary groups to "Kottwitz, Clozel, Harris and Taylor, Labesse" with no works and no locators. Which works and statements are meant? There was nothing to open.

## Previous findings

- none: the previous report (of `f0da4ff`) raised no finding. Its two format notes are accounted for as follows.
- N01 — not repaired: lines 178 and 955 still give the declaration name alone; carried above.
- N02 — not repaired: line 1011 still reads "either its supercuspidal support consists of pairwise unlinked characters"; carried above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 15.1 Route, the step "de Rham, hence potentially semistable, with `N = 0`, is potentially crystalline" (lines 1131–1135) | `n = 1`, `r` a de Rham character; `n = 2`, `π_w` a twist of Steinberg; `ℓ = 2` | Character: de Rham, potentially semistable, `N = 0` on a line, potentially crystalline. Steinberg: `N ≠ 0` in `rec^T(π_w)`, hypothesis fails, no claim. `ℓ = 2`: §F.6.3 includes `p = 2` | holds; §F.6.3 is stated for every finite-dimensional continuous representation over every `p`-adic field, which covers `E_w` | none |
| Supplier contract, NoncommutativeAndEquivariantIwasawa §F.6.3 (line 1465) | `K = E_w` finite over `ℚ_ℓ`; arbitrary Hodge–Tate weights | README: de Rham representation of `G_K`, `K/ℚ_p` finite, is potentially semistable. Supplier: the equivalence de Rham ⇔ potentially semistable over every `p`-adic field | the README uses one direction of the supplier's equivalence, in less generality | none |
| "stage 3" in the Needs gloss (line 1189) | supplier's own wording | §F.6.3 is the third of §§F.6.1–F.6.3, which the supplier itself calls "Stages 1–3" | consistent | none |

The rows for the untouched statements stand as in the previous review, of `f0da4ff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 15.1 | NoncommutativeAndEquivariantIwasawa §F.6.3 | yes, heading "F.6.3 Embedded differential lattice and semistabilization", same text on main and at this head | yes: de Rham ⇔ potentially semistable over every `p`-adic field, `p = 2` included | the citation changed here |
| 15.1 | AutomorphicGaloisRepresentationsPartII AG2.6 *Full polarized local–global compatibility at `ℓ`* | yes | yes | untouched |
| 15.1 | AutomorphicGaloisRepresentationsPartII AG2.6 *Polarized admissibility at the coefficient prime* | yes | yes: `r_{π,λ}` restricted to `G_{F_v}`, `v ∣ ℓ`, is de Rham | untouched; the input of the changed sentence |
| 15.1 | AutomorphicGaloisRepresentationsPartII AG2.2 *Twisting an essentially self-dual form into unitary type*, *Attachment under cuspidal solvable base change* | yes, both headings | yes | untouched |
| 15.1 | AutomorphicGaloisRepresentationsPartII AG2.3 *The automorphic S-general extension family* | yes | yes | untouched |
| 15.1 | AutomorphicGaloisRepresentationsPartII AG2.0 *The `l`-adic character `r_{l,ι}(χ)`* | yes | yes | untouched |
| 15.1 | ModularityAndLanglandsExtensions §2.43 | yes, irreducibility of `r_{l,ι}(π)` | as the README says of it | untouched |
| 15.1 | PadicHodgeTheory §5.3 | yes, potentially semistable periods and Fontaine's recipe | yes | untouched |
| 15.1 | ArithmeticGaloisDuality §R02.4.6 | yes, all-place kernels, Grunwald–Wang and character roots | yes | untouched |
| 15.1 | EndoscopicTransferAndUnitaryTraceComparison §§6.24, 10.20 | yes, both headings | yes | untouched |
| 15.1 | LocalFactorsOfTwistsAndTypes §6.3 | yes | yes | untouched |
| 15.1 | SmoothRepresentationsOfLocalGroups SR.5.2 (*modular-generic-segments*) | yes | yes | untouched |
| 15.1 | ArithmeticGaloisRepresentations §§2.4–2.6 | yes, three headings | yes | untouched |
| 15.1 | InductionRestriction Layers 3 and 5 | yes, Mackey decomposition and Clifford theory | yes | untouched |

- **Source locators checked against the text: 0.** The change touches no source locator; of the seeded sample only 15.1 falls in the changed passages, and what changed in it is a supplier citation.
- **Cross-roadmap citations resolved: 14** (the table), each opened at this head; NoncommutativeAndEquivariantIwasawa has no difference between main and this head.
- **Library declarations opened at the pin:** none; the change names no library declaration.
- **Record:** against the merge base no heading is removed or retitled and no layer is added, removed or reordered; `Suggested.lean` and the family index are unchanged since `f0da4ff`.
- **Pull request text:** the sentences on this roadmap (two new suppliers, DeligneLusztigTheory §§2.6 (d), 2.9 and AnabelianGeometryAndNonabelianChabauty §2.0a; 16.1 as a remark) hold at this head. The narrowing of §F.6 to §F.6.3 changes no supplier and needs no sentence. The description's merge-order list gives this roadmap's order against the other open pull request that changes its README (this pull request first).
- **Dependency check:** `depcheck: 37 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Elaboration and automatic checks:** `lake env lean` on `Suggested.lean` prints nothing (a docstring and an empty namespace, so no one-tactic probe or signature comparison applies). The automatic checks all passed at this head; a run by hand gave zero for every count on this folder.

Overlap check: read LocalFactorsOfTwistsAndTypes, FiniteReductiveGroups, CongruenceModulesOfThetaLifts (scope sections, as in the previous review); nothing shared: the change adds no object. One other open pull request changes this README and conflicts with it; the description states the order. No open pull request drops an id this roadmap cites.

Source independence: changed passages only; 4 passages (the four lines citing §F.6.3) compared with 0 sources, none shared: they are a supplier citation, compared with the supplier's §F.6.3, whose wording they do not take; largest share [FormalProof], 32 file-path locators; contents not compared: the change adds, removes and reorders no layer.

Research link: Layers 10 and 14–16 state the explicit depth-zero local Langlands correspondence (Henniart 1992; Bushnell–Henniart 2005; Scholze 2013) and properties of the Galois representations of polarized cuspidal representations and of definite unitary groups (Shin 2011; Caraiani 2012; BLGGT 2014; Guerberoff 2011). Rests on the README's Summary and References and on Scholze Thm 1.2, BLGGT Thm 2.1.1, Guerberoff Thm 2.3.

## Not verifiable

- [FormalProof]: no file path, declaration name or *Method of the formal proof* label was reread in this round; the change touches none.
- DeBacker–Reeder 2009, Henniart 1992, Bushnell–Henniart 2005, Deligne–Henniart 1981, Kottwitz 1986, Caraiani 2012, Kudla 1994, Harris–Kudla–Sweet 1996 and Radford 1979 (uncertified): no text read, as in the previous review; the change touches none of their locators.
- The comparison of 13.8a with published simple trace formulas: the Origin label gives no work to open (the question above).

Automatic checks set aside as false positives: a run by hand of the check for changes outside the roadmap folder lists the pull request's other roadmap folders, which are the pull request's own and have reviews of their own.

## Source issues

- none

## For the human reviewers

- Scope: the statements of 10.27, 10.29a and 16.1 (README lines 172, 220, 1269) are forms particular to [FormalProof], a Lean formalization announced on 20 November 2026; published or general forms stand beside them as remarks or in EndoscopicTransferAndUnitaryTraceComparison.
- Licence: [FormalProof], the source with the largest share of locators (32), was not reread in this round; its public repository states no licence; the README cites names and paths only. Arrangement was not compared with it.
- Supplier: this roadmap, on `main`, cites DeligneLusztigTheory (§§2.6 (d), 2.9), a roadmap this same pull request adds and the merge order does not list; the dependency check reports no problem.
- Decisions: no section leaves this folder (no heading removed against the merge base), so neither recorded decision was needed here.
