# Review of CongruenceModulesOfThetaLifts (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/CongruenceModulesOfThetaLifts/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `2eed295`. The change rewrites one entry of the supplier contracts: the gloss of MetaplecticAutomorphicForms §3.14, which `main` called "unramified unitary theta correspondence" (the title of ThetaKernelsForUnitaryDualPairs §3.21a), now states what §3.14 states and sends the relation of the parameters at split places to §3.21a (iii). Both sections were opened on `main` and say what the new entry attributes to them, and the entry agrees with the route of 7.5 (1). Accepted with no finding; one small correction and one format note, both on untouched text and neither blocking. Three points of scope and licence are left for the human reviewers.

## C01 — Untouched text: the module docstring of `Suggested.lean` says the pinned Tau Ceti has no algebraic modular forms on adelic unitary groups, no Hecke algebras for them and no congruence modules, and it has all three

A reader who trusts the docstring would plan these carriers again. The sentence is in its second paragraph: "neither has algebraic modular forms on adelic unitary groups, their Hecke algebras, … or congruence modules of Hecke modules". At the Tau Ceti pin, `TauCeti.FramedHermitianSpace.algebraicModularForms` (`TauCeti/NumberTheory/NumberField/CMField/UnitaryGroup/AlgebraicModularForm.lean`) defines algebraic modular forms on a hermitian space over a CM field with an adelic frame, `Subgroup.heckeAlgebraAwayFromLevel` (`TauCeti/RepresentationTheory/HeckeAlgebra/AwayFromLevel.lean`) is the Hecke algebra acting on level spaces, and `AlgHom.congruenceModule` (`TauCeti/RingTheory/CongruenceModule/Basic.lean`) is the congruence module of a module over an augmented algebra.

The docstring's conclusion stands: the pin has no Galois representations attached to eigensystems of unitary groups, no crystalline or de Rham representations of local Galois groups and no Bloch–Kato finite classes, so none of the four headlines is statable. In a separate pull request, name the three declarations in that sentence and keep the remaining carriers as what the headlines lack.

## N01 — Untouched text: Layer 7, Dependencies, line 1771

"and on main" is process wording that dates; "and outside this family" says the same.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| New gloss of MetaplecticAutomorphicForms §3.14 (supplier contracts, line 2002) | §3.14 on `main` and at the merge base (identical text) | §3.14: oriented split pair `GL_m×GL_n`; small theta zero or irreducible, injective on nonzero domain; Mínguez's unequal-rank formula "an additional input". Gloss: same three clauses | holds | none |
| Negative control: the old gloss "unramified unitary theta correspondence" | headings of MetaplecticAutomorphicForms §3.14 and ThetaKernelsForUnitaryDualPairs §3.21a | §3.14 is titled "Type-II theta input"; the old words are the title of §3.21a | old gloss wrong, repaired | none |
| Mathematics of the gloss | `GL_1×GL_1` acting on `S(F)` | a character `χ` occurs as a quotient with one partner character determined by `χ` (Tate's local functional equation gives multiplicity one): nonzero, irreducible, injective | holds | none |
| "relation of the parameters is §3.21a (iii)" at a split place, `n = r`, `d = r + t` | general `t`; `t = 1`; `t = 0` | parameter `(cα_1,…,cα_r, χ_V(ϖ)q^{(t−1)/2},…,χ_V(ϖ)q^{−(t−1)/2})`: twist of `Σ` plus a `t`-segment; `t=1`: one entry `χ_V(ϖ)`; `t=0`: empty segment, `cα` only | holds; matches `Σ ⊞ μ[t]` of 7.5 (1) | none |
| 7.5 route, twists in rank `n = r + t` (untouched, uses the glossed sections) | `r=1,t=3,c=2`; `r=3,t=1,c=1` | `(t−1)/2−(c−1)−(n−1)/2`: `1−1−1.5=−1.5` vs `−r/2−(c−1)=−1.5`; `0−0−1.5=−1.5` vs `−1.5`; cuspidal block `−t/2` | holds | none |
| `Suggested.lean` docstring: carriers missing at the pin | Tau Ceti pin, three files opened | has `algebraicModularForms`, `heckeAlgebraAwayFromLevel`, `congruenceModule`; no automorphic Galois representations, crystalline representations or `H¹_f` | partly out of date; headlines still not statable | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, MetaplecticAutomorphicForms entry (line 2002) | MetaplecticAutomorphicForms §3.14 | yes, on `main` | yes: small theta zero or irreducible and injective for the oriented split pair; Mínguez formula named as a further input | changed line |
| Exact supplier contracts, MetaplecticAutomorphicForms entry (line 2005) | ThetaKernelsForUnitaryDualPairs §3.21a (iii) | yes, on `main` and at this head (lines 155–180 identical) | yes: split case in the type-II model of MetaplecticAutomorphicForms §3.14; parameter of `π′` is `cα_i` with a segment of length `d − n` | changed line; §3.21a already a supplier (line 1886) |
| 7.5 *Needs* (line 496, untouched, relies on the gloss) | MetaplecticAutomorphicForms §3.14, ThetaKernelsForUnitaryDualPairs §3.21a | yes, both | yes, as above; §3.21a (iv) gives that the lift is unramified | consistent with the new entry |

- Earlier review: it read this same head and had no finding. Its C01 and N01, both on untouched text, are not repaired (no commit since) and are repeated above as C01 and N01.
- Record: merge base against head, no layer, section, heading or Lean declaration removed, retitled, renumbered or added; `main` has not changed this folder or MetaplecticAutomorphicForms since the merge base.
- Headline theorems (README summary and the `Suggested.lean` docstring): 7.10c/7.11, 7.8 (2), 7.7b, 7.16. None statable at the pins; the file declares nothing, so there is no `#check` comparison and no one-tactic probe.
- Downstream use (review of a change; the clause the change glosses): 7.5 (1) at split places, 4 clauses: small theta zero or irreducible → MetaplecticAutomorphicForms §3.14; parameter relation → ThetaKernelsForUnitaryDualPairs §3.21a (iii); lift unramified → §3.21a (iv); Galois representation → 7.4 with BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1.
- Cross-roadmap citations resolved: 2 in the changed lines, plus lines 479, 496 and 1886 that cite the same sections. Library declarations opened at the Tau Ceti pin: 3 (C01); the pin was also searched for crystalline, de Rham and Bloch–Kato carriers of Galois representations (only prismatic and Hodge–Tate cocycle files match). Source locators checked against the text: 0, since the changed lines cite supplier sections only.
- Seeded sample: none of the fifteen sampled targets lies in the change or cites the changed entry (the change affects 7.5 only); none was re-read. The README flags no locator as unverified.
- Automatic checks: all passed. Dependency check output: `depcheck: 39 roadmaps, 151 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: exit 0, no output.
- Pull request text: the bullet "Glosses of cited sections made to match them: MetaplecticAutomorphicForms §3.14 (type-II theta input) in CongruenceModulesOfThetaLifts", "No section is added, renumbered or relabelled" and "the corrected text cites only sections that are on `main`" all hold for this folder; no supplier is added or dropped. Every file changed lies in a folder the pull request names as its own; no file of the family index changes.
- Other open pull requests: the one splitting the family's published theory carries the same four lines for this entry at its head, and the one dividing large layers into sections keeps `main`'s line; a trial merge with either head reports no conflict in this folder. The description states the order for both.
- Overlap check: read LengthBoundsInPadicFamilies, ThetaChainsOnDefiniteUnitaryGroups, RowTowerAndRallisIdentities, ThetaChainsAndFrobeniusPrimeSums, GluedTargetAndDivisionInequality; the change adds no object, nothing shared. The type-II correspondence is owned by MetaplecticAutomorphicForms §3.14 and the unramified unitary correspondence by ThetaKernelsForUnitaryDualPairs §3.21a; none of the five states either.
- Source independence: changed passages only; 1 passage (4 added lines) compared with 0 sources, none shared: it glosses two supplier sections of this project and contains no source text. Largest share [FormalProof], a Lean repository cited by file path, not read; contents not compared, no layer being added, removed or reordered.
- Research link: the targets bound congruence modules of theta lifts between definite unitary groups by Selmer groups, in the manner of Ribet and Hida with Bloch–Kato conditions, as steps of Alpöge's announced proof (2026) of the Riemann hypothesis for Dirichlet L-functions; rests on the README's summary and References.

## Not verifiable

- none in the changed lines; the sampled targets lie outside the change and were not re-read.

## Source issues

- none

## For the human reviewers

- Scope: the README's main references are [FormalProof] (a Lean repository) and [Announcement] (Alpöge, 2026); neither is refereed (README, References).
- Licence: [FormalProof] is a Lean repository whose licence was not read in this review.
- Not tested: wording and arrangement were not compared with [FormalProof], which carries most of the locators; the change adds no source-derived prose and no layer.
