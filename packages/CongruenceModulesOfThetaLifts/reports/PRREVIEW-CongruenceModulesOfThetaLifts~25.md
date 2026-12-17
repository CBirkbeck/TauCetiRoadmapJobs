# Review of CongruenceModulesOfThetaLifts (pull request #6707 at 1b74149)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/CongruenceModulesOfThetaLifts/`
**Verdict:** accepted

**Summary.** Accepted with no finding. This is an incremental re-review: the folder has not changed since `d76762b`, and this round read the pull request's title and description against the head; every sentence that concerns this folder holds. The folder's whole change against `main` is still the corrected gloss of MetaplecticAutomorphicForms §3.14 in the supplier contracts, which matches §3.14 and ThetaKernelsForUnitaryDualPairs §3.21a (iii) as they are on `main`. One small correction and one format note, both on untouched text and carried from the previous review, neither blocking. Two points of sources and licence are left for the human reviewers.

## C01 — Untouched text: the module docstring of `Suggested.lean` says the pinned Tau Ceti has no algebraic modular forms on adelic unitary groups, no Hecke algebras for them and no congruence modules, and it has all three

A reader who trusts the docstring would plan these carriers again. The sentence is in its second paragraph: "neither has algebraic modular forms on adelic unitary groups, their Hecke algebras, … or congruence modules of Hecke modules". At the Tau Ceti pin, `TauCeti.FramedHermitianSpace.algebraicModularForms` (`TauCeti/NumberTheory/NumberField/CMField/UnitaryGroup/AlgebraicModularForm.lean`) defines algebraic modular forms on a framed hermitian space over a CM field, `heckeAlgebraAwayFromLevel` (`TauCeti/RepresentationTheory/HeckeAlgebra/AwayFromLevel.lean`) is a Hecke algebra acting on level spaces, and `AlgHom.congruenceModule` (`TauCeti/RingTheory/CongruenceModule/Basic.lean`) is the congruence module of a module over an augmented algebra.

The docstring's conclusion stands: the pin has no Galois representations attached to eigensystems of unitary groups, no crystalline or de Rham representations of local Galois groups and no Bloch–Kato finite classes, so none of the four headlines is statable. Naming the three declarations in that sentence, and keeping the remaining carriers as what the headlines lack, would make it true; this can go in a separate pull request.

## N01 — Untouched text: Layer 7, Dependencies, line 1771

"and on main" is process wording that dates; "and outside this family" says the same.

## Previous findings

- The previous review, of `d76762b`, had no finding (no R-numbered point). Its C01 and N01, on untouched text, are not repaired (the folder has not changed) and are written again above as C01 and N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Gloss of MetaplecticAutomorphicForms §3.14 (supplier contracts, line 2002), the one passage the pull request changes here | §3.14 on `main` and at this head (lines identical) | §3.14: oriented split pair `GL_m×GL_n`; small theta zero or irreducible, injective on nonzero domain; Mínguez unequal-rank formula "an additional input". Gloss: the same three clauses | holds | none |
| "relation of the parameters is ThetaKernelsForUnitaryDualPairs §3.21a (iii)" | `n=1,d=2`; `n=d`; `d−n=2` | `(cα, χ_V(ϖ)q⁰)`; `(cα_1,…,cα_n)` with empty segment; segment `χ_V(ϖ)q^{1/2}, χ_V(ϖ)q^{−1/2}`: exponents `(d−n−1)/2` down to `−(d−n−1)/2`, `d−n` terms | holds; §3.21a (iii) states the split case in the type-II model of §3.14 | none |
| Negative control: `main`'s gloss "unramified unitary theta correspondence" for §3.14 | headings of both sections | §3.14 is "Type-II theta input"; the old words are the title of §3.21a | old gloss wrong, corrected by the pull request | none |
| `Suggested.lean` docstring: carriers missing at the pin | three files opened at the Tau Ceti pin | `algebraicModularForms`, `heckeAlgebraAwayFromLevel`, `AlgHom.congruenceModule` present; no automorphic Galois representations, crystalline representations or Bloch–Kato classes found | sentence partly untrue; headlines still not statable | C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `d76762b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, MetaplecticAutomorphicForms entry (line 2002) | MetaplecticAutomorphicForms §3.14 | yes, on `main` and at this head | yes: zero or irreducible and injective for the oriented split pair; Mínguez formula named as a further input | the pull request's changed line |
| Exact supplier contracts, MetaplecticAutomorphicForms entry (line 2005) | ThetaKernelsForUnitaryDualPairs §3.21a (iii) | yes, on `main` and at this head | yes: split case in the type-II model; parameter `cα_i` with a segment of length `d − n` | §3.21a already a supplier (line 1886) |

- Change since `d76762b`: 0 lines in the folder. Outside it, three *Needs:*/route lines changed (DiamondsAndVStacks D2.7; DiscreteSeriesCoefficientsAndAutomorphicMetrics 10.1–10.2; ThetaLiftsForDefiniteUnitaryGroups 6.12); this roadmap cites none of those sections (it cites DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a only), so nothing here depends on them.
- Pull request text against this head, for this folder: the title (corrections to statements and citations); "the corrected text cites only sections that are on `main`" (§3.14 and §3.21a are both on `main`); "No section is added, renumbered or relabelled" (0 headings and 0 Lean declarations added or removed against the merge base); the bullet "Glosses of cited sections made to match them: MetaplecticAutomorphicForms §3.14 (type-II theta input) in CongruenceModulesOfThetaLifts" (the 5-line diff is exactly that); "the only new needs are those of the five corrected `*Needs:*` lines" (five are listed, none in this folder). All hold; no supplier is added or dropped; nothing unstated. Every file the pull request changes lies in a folder it names as its own; the family index is unchanged.
- Record: merge base against head, no layer, section or item removed, retitled or renumbered.
- Cross-roadmap citations resolved: 2 (table above). Library declarations opened at the Tau Ceti pin: 3 (C01). Source locators checked: 0, since the changed lines cite supplier sections only; the seeded sample does not fall in a changed passage and was not re-read. The README flags no locator as unverified.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 141 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: exit 0, no output; it declares nothing, so there is no one-tactic probe and no signature comparison.
- Other open pull requests changing this folder: the description's merge-order block names both and states that whichever merges second is rebased; their heads were not among the files given to this review, so the comparison of the previous review was not repeated.
- Overlap check: read LengthBoundsInPadicFamilies, ThetaChainsOnDefiniteUnitaryGroups, RowTowerAndRallisIdentities, ThetaChainsAndFrobeniusPrimeSums, GluedTargetAndDivisionInequality; nothing shared. The change adds no object; the type-II correspondence is owned by MetaplecticAutomorphicForms §3.14 and the unramified unitary correspondence by ThetaKernelsForUnitaryDualPairs §3.21a, and none of the five states either.
- Source independence: changed passages only; 1 passage (4 added lines) compared with 0 sources, none shared: it glosses two supplier sections of this project and holds no source text. Largest share [FormalProof], a Lean repository cited by file path, not read; contents not compared, no layer being added, removed or reordered.
- Research link: the targets bound congruence modules of theta lifts between definite unitary groups by Selmer groups, in the manner of Ribet and Hida with Bloch–Kato conditions, as steps of Alpöge's announced proof (2026) of the Riemann hypothesis for Dirichlet L-functions; rests on the README's summary and References.
- Scope: mainstream mathematics — the check is of what this revision of a roadmap on `main` adds: one corrected gloss of a supplier citation, no section, target or source. The README's refereed references (Ribet, Invent. Math. 34, 1976; Hida, Invent. Math. 63, 1981; Bloch–Kato, 1990) were read as it lists them, venues not re-verified.

## Not verifiable

- The claim of the description that the wording here is carried unchanged from the pull request it is split from: that head was not among the files given to this review.

## Source issues

- none

## For the human reviewers

- Sources: the README's main references are [FormalProof] (a Lean repository) and [Announcement] (Alpöge, 2026); neither is refereed (README, References). The roadmap is on `main`; this pull request adds no target.
- Licence: [FormalProof] is a Lean repository whose licence was not read in this review.
- Not tested: wording and arrangement were not compared with [FormalProof], which carries most of the locators; the change adds no source-derived prose and no layer.
