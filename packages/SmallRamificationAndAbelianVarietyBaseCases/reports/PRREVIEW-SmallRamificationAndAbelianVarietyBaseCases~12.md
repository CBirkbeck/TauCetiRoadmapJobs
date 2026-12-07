# Review of SmallRamificationAndAbelianVarietyBaseCases (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `f141f54`. The one changed line, the `ModularCurves` row of the supplier table, now also cites ModularCurves §0.10. That is right: this pull request moves the fppf quotient by a closed finite locally free subgroup, with its exactness, out of ModularCurves §0.2 into a new §0.10, and without the new citation the row's “exactness” would have no provider. No untouched passage of the README points at the quotient's old place. There is no finding and no small correction. There are three format notes, none blocking: one on the mixed numbering in the edited row, and two on untouched text carried over from the earlier review. The licence question from earlier reviews is still open for a human.

## N01 — The edited row names ModularCurves' sections in two numberings

“Layers 0B–0C and 0.10” (supplier table, line 150) mixes former labels with a current section number. In ModularCurves, 0B and 0C now survive only in its table of former labels (0B is §0.2, 0C is §0.3), and §0.10 is a section, not a layer. Writing “`ModularCurves`, §§0.2, 0.3 and 0.10” would use the numbering of ModularCurves' own headings throughout.

## N02 — Untouched text: three names in code font that nothing declares

`RankTwoOrdinaryEndpoints` (lines 169, 2133, 2646) is the title of LocalGaloisDeformationRings §0.3, not an identifier. `TateModule.lambdaTateModule` (lines 140, 2186, 2192, 2241, 2256) is an intended signature written in italics in ArithmeticGaloisRepresentations §6.4. `VanishingCycles.curveEndomorphismTrace` (lines 166, 1962) is a proposed name in InverseGaloisAndArithmeticFundamentalGroups IG.0.T1. None of the three is declared in the pinned Mathlib or Tau Ceti, or in any `Suggested.lean` on `main`. A reader who searches for them finds nothing. Writing them in prose or italics, as their owners do, would mark them as proposals.

## N03 — Untouched text: three wording slips

- “by §5.0d and §5.0d” (§5.11, line 2557) repeats one reference.
- “ClassicalArithmeticCompletion ClassicalArithmeticCompletion §5.1” (Dependencies of Layer 4, lines 1830–1831) repeats the name.
- The *Needs:* line of the quaternionic Jacobian target runs into the last Check bullet of §5.0c (line 1998).

## Previous review

The previous review of this folder (of another pull request's head, `30bbd1b`) had no finding and no small correction. Its format notes:

- N01, on `ContinuousRep.IsAbsolutelyIrreducible` (line 218 there): does not apply here. That sentence belongs to the other pull request's change and is not in `main`'s text or in this head (lines 214–216 here read “For `IsAbsolutelyIrreducible`, first extend the matrices …”).
- N02 and N03: not repaired. They lie in untouched text that this change does not affect, and are N02 and N03 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Line 150 (edited): ModularCurves “Layers 0B–0C and 0.10” supply closed subgroups, representable fppf quotients, exactness | ModularCurves at this head: former-label table, §§0.2, 0.3, 0.10; at merge base: §0.2 | Head: 0B=§0.2 (subgroups, kernels; “quotient … is §0.10's”); 0C=§0.3 (representable quotients); §0.10 (quotient, fppf exactness; *Needs:* §§0.2, 0.3). Base: §0.2 held both | Each object has a provider; without 0.10, exactness would have none |
| ModularCurves §0.10, now cited: `0 → C → G → G/C → 0` exact as fppf sheaves | `C = μ₂ ⊂ G = μ₄` over `Spec ℤ`, quotient by squaring | Kernel of squaring is `μ₂`. On ℤ-points `{±1} ↦ {1} ≠ μ₂(ℤ) = {±1}`; `−1` lifts over finite flat `ℤ[i]` | Exact as fppf sheaves, not on points: §0.10's sheaf-level wording is the needed one |
| Same, degenerate cases | `C` trivial; `C = G` with `G` finite locally free over `S` | `G/1 = G`; `G/G = S` via the structure map, `0 → G → G → S → 0` | Consistent |
| §3.3, a “finite-flat filtration” the row serves (quotients via R07.1.20) | Nonsplit Katz–Mazur group for `−1` over `ℤ`; `μ₄`; trivial `G` | `M₂ ≅ μ₂`, `C₂ ≅ ℤ/2ℤ`: `2·2 = 4`; `μ₄`: `4·1 = 4`; trivial: `1·1 = 1` | Rank equalities hold; text untouched |
| ModularCurves Layer 10 citations (lines 2007, 2234, 2259, 2647), affected by the move of smoothness to §10.5 | ModularCurves headings at this head | §10.5 lies inside Layer 10; this README cites Layer 10 whole, never §10.1 for smoothness | Citations still hold |
| LFunctions Layer 3 / Layer 5 citation (line 137), affected by the new §§3.8, 5.5 | LFunctions headings at this head | Continued Dedekind zeta in §3.5; Hecke continuation and functional equation in §§5.4–5.5, still Layer 5 | Citation still holds |
| N02: three code-font names | Pinned Mathlib, Tau Ceti; `Suggested.lean` files on `main`; owners' READMEs | 0 declarations each; LocalGaloisDeformationRings §0.3 heading; ArithmeticGaloisRepresentations README line 3853 italic; IG README line 138 undeclared | Form only |
| Description: “Eighteen other READMEs: a citation follows the material it uses to its new number”; “no mathematical statement is added or dropped” | Folder diff `f141f54..1218a13` | 1 line: the row follows the quotient to §0.10; 0 headings, 0 layers, 0 Lean declarations changed | Agrees with this folder |

- Source locators checked against the text: none. No seeded target lies in changed or affected text, and the README flags no locator as unverified.
- Library declarations opened at the pin: none needed for the change, and `Suggested.lean` is unchanged. Three predicates flagged for dropped binders (`IsUnramifiedAt`, `IsOdd`, `IsLevelOneResidual`, lines 128–139) keep only `[Field F] [TopologicalSpace F]`, while every theorem that uses them carries `[Finite F] [DiscreteTopology F]` (lines 143–156). This is harmless.
- Cross-roadmap citations resolved: 9. ModularCurves §§0.2, 0.3, 0.10, its former-label table and Layer 10 at this head; LFunctions Layers 3 and 5; ClassFieldTheory Layers 7 and 11–13 (this pull request only splits a paragraph there); the FiniteFlatGroupsAndIntegralPadicHodgeTheory ids (none renumbered); AlgebraicModularFormsAndSerreWeights R15.4, through that README's R15.1–R15.5 mapping on `main`.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 51 roadmaps, 256 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `declaration uses sorry` warnings (lines 61, 72, 98, 143, 148, 153, 188, 209, 233, 236, 239, 242, 245) and nothing else.
- Record: against the merge base, no heading, layer, item or Lean declaration is removed, retitled or renumbered, and the six layers are kept. The folder's only changed file is `README.md`, and every other changed file lies in a folder this pull request owns.
- Other open pull requests that change this roadmap: four carry this same line (they are stacked on this one), and one changes lines 214–219 only. None conflicts in this folder. No open pull request drops an id this README cites.

Overlap check: the scope of SerreModularityByCompatibleSystems (on `main`), ClassicalSerreModularity and PotentialModularityAndCompatibleSystems was read in earlier reviews; this round read FiniteFlatGroupsAndIntegralPadicHodgeTheory's citations of the same ModularCurves sections. The one object the change touches, the fppf quotient by a closed finite locally free subgroup, is owned by ModularCurves §0.10 and cited both here and by FiniteFlatGroupsAndIntegralPadicHodgeTheory (which this pull request repoints the same way). Nothing else is shared.

Source independence: changed passages only. 1 passage compared (the table row, a citation and a list of objects, with no source wording) with 0 sources. The largest share of locators is schoof's, about 33 of roughly 170 (count carried from earlier reviews). No layer is added, removed or reordered, so the arrangement was not compared again: independent.

Research link: Layers 2–5 prove the base cases of Tate (1994), Serre, Fontaine (1985) and Schoof (2005), and Snowden's weight-two realisation (2009). Khare–Wintenberger (2009) and Dieulefait–Pacetti rest their proofs of Serre's modularity conjecture on these. This line rests on README §§2.5, 5.12 and 6.1.

## Not verifiable

- Several description sentences concern roadmaps this head does not change: AdelicAlgebraicGroups §§1.6 and 5.4, CotangentLagrangian §2.4, BelyiMaps, FuchsianOrbifolds, KleinianGroups, and the paragraph on “109 groups in 79 roadmaps”. The pull request's head on GitHub has moved past `1218a13`, so these could not be read against the head they describe. This folder's README is identical at the newer indexed head.

## Source issues

- none

## For the human reviewers

- Licence, open from earlier reviews and unaffected by this change: schoof was read from the author's page in a copy that bears the publisher's download stamp, and Fontaine's paper from the scan the README links. Whether these hosts are legal copies is for a human to decide.
