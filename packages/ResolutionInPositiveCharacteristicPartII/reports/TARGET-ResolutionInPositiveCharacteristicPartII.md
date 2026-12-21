# TARGET-ResolutionInPositiveCharacteristicPartII — triage report

**Verdict:** part-ii. Name ResolutionInPositiveCharacteristicPartII, base ResolutionInPositiveCharacteristic, no owner.

The roadmap proves, for every perfect field k of prime characteristic, SR_k ∧ RC_k ⇒ GAR_k.
- GAR_k is the named input of Part I §4.2.
- SR_k (simultaneous refinement) and RC_k (resolving centres from a finitely covered valuation family) are named statements defined here.

It owns the vocabulary shared by Parts II–VII: weights, marked algebras, centred valuations, Cartier frames, tropical bound pairs, valuation families, formal motions, words and orbits, and ideal values. The decisions G1–G12 are in `packages/ResolutionInPositiveCharacteristicPartII/target.md`.

## What was read

- **The filing.** `packages/ResolutionInPositiveCharacteristicPartII/filed.md`, read whole. It is the text of board issue #40703; the issue adds only the job data. It has 11 sections in 4 layers and four additions for suppliers (A-LFR, A-SQE, A-DDR, A-DVF). Its only source is the openai/math Lean library.
- **The family's filings**, read from TauCetiProject/TauCetiRoadmapJobs with read-only `gh issue view`:
  - Part I #40622 (closed; now a package);
  - Part III #40707;
  - Part IV #40713;
  - Part V #40705;
  - Part VI #40830;
  - Part VII #40831.
- **Part I**, in two places:
  - its triage `packages/ResolutionInPositiveCharacteristic/target.md` and its design README;
  - its package at board pull request #41400 (branch chris-x23/PKG-ResolutionInPositiveCharacteristic, head 6db56a8): README and Suggested.lean.

  Part I's `GAR` is a Prop over K, J in Part I's universe, with `IsGrading`, `IsFiniteHomogeneousSpan`, `IsSmoothOff` and `Resolves`.
- **The two open board targets nearest in subject:** ValuationsOfOrderedFields (#41518) and NonstandardExtensionsAndTransfer (#41519).
- **The open board items** in the board packages index. None besides the family and DivisorClassesOnSurfacesOverFiniteFields concerns valuations of function fields, resolution or p-bases.

## Searches

`roadmaps grep -i --limit 60` over main and every open pull-request head, one pattern at a time. Results, with the roadmaps hit:

| Pattern | Hits | Where | Relevant? |
|---|---|---|---|
| `marked algebra` | 12 | PeriodsAndSpecialValues, GrossZagierAndArithmeticHeights, AbelianSurfacesModularity, RelativeFarguesFontainePartII, ChromaticHomotopyTheory | no ("unmarked algebra", period maps) |
| `cent(r\|er)ed valuation` | 6 | AdicCoefficientsAndComparisonsPartII | no (centres of adic valuations) |
| `Cartier frame` | 2 | GaussManinAndKatzPCurvature | no (a different sense) |
| `valuation famil` | 16 | DGFloer, LanglandsParameterStacks, ArcTopologyAndDescent | no |
| `tropical bound` | 0 | — | — |
| `common.maximum` | 10 | LocallyAnalyticDistributions, VectorBundlesAndIsocrystals, AlgebraicModuliForArithmeticGeometry | no |
| `formal motion` | 0 | — | — |
| `multigrading` | 17 | AbelianSchemesAndArithmeticModuliPartII, AutomorphicPadicLFunctionsPartII, SchubertGeometry, HeegaardFloer, GroebnerGeometry, BeilinsonFlach | no |
| `graded affine` | 10 | SmoothRepresentationsOfLocalGroupsPartII, VirtualFundamentalClass | no |
| p-bases of rings (three phrasings) | 0 | — | — |
| `Gauss valuation` | 59 | AdicSpacesPartII, ClassicalArithmeticCompletion, AdicEtaleGeometry, LocalFieldsRamificationPartII, ClassicalAdicEtaleCohomology, … | one-variable or rank-one Gauss norms only |
| graded ring of a valuation / `gr_v` | 17 | EndoscopicTransferAndUnitaryTraceComparison, SelmerIwasawaCohomology, … | no |
| `ideal values` | 13 | AutomorphicPadicLFunctionsPartII, StableReductionPartII, … | no |
| `Hasse.Schmidt` | 38 | JetSchemesAndArcSpaces (23), VertexOperatorAlgebrasAndTensorCategories, AlgebraicFoliations, AlgebraicCurves | JSA §0.2 is the supplier |
| `valuation p-basis` | 14 | PadicDifferentialEquationsAndRigidCohomology | PDERC §RD.0.48 (height one), a comparison |
| `simultaneous refinement` | 7 | AdicSpacesPartII, TriangulineVarietyAndItsLocalModel, DiamondsAndVStacks | no (covers) |
| `log valuation` | 1 | EffectiveDiophantineMethods | no |
| `GAR_k` | 0 | — | — |
| `resolving cent` | 0 | — | — |
| `ultrapower of` | 51 | MeasurableCardinalsAndUltrapowers, SaturationAndQuantifierElimination, … | SQE §0.4 is the supplier |
| `p-basis` | 52 | PDERC, DerivedDeRhamCohomology, KatoEulerSystems, … | fields only; DDR §0.23 is the supplier |
| `Kunz` | 46 | EnhancedDerivedSheaves (32), PseudoFrobeniusNumbersAndKunzsTheorem, … | EDS §E1.6, a comparison |
| `relatively perfect` | 43 | RefinedTraceMethodsPartII, HabiroCohomologyFoundations, … | no |
| `p-independen` | 5 | AlgebraicModuliForArithmeticGeometry, AutomorphicGaloisRepresentationsPartII | no |
| `Cartier coefficient\|Cartier operator` | 46 | ClassicalArithmeticCompletion, PadicMeasuresIwasawaAlgebras, … | no (Cartier operators on differentials) |
| `Hahn series` (and Hahn embedding) | 53 | FormalLaurentPuiseux, MorseNovikov, … | carriers only |
| `rational rank` | 55 | LocalFieldsRamificationPartII, … | LFR-II §5.3 is the supplier |
| `valuation basis` | 57 | PDERC (24), DefectOfValuedFields (22), … | DVF §0.3 is the supplier |

`roadmaps overlaps` on the suppliers:
- DVF, DDR, SQE, JSA: no open pull request changes them.
- LFR-II: open pull requests #1813 and #7662 change it. Both merge cleanly and add no Layer 5 id.
- LU: the output was empty.

Library carriers:
- Mathlib:
  - `Hyperreal` (the germ ultrapower along `hyperfilter ℕ`), the same construction as the Lean's value field;
  - `HahnSeries`;
  - `LocalSubring.exists_le_valuationSubring`;
  - `Algebra.trdeg`;
  - `Algebra.FormallySmooth.of_perfectField`;
  - `IsRegularLocalRing`;
  - the standard part.
- Tau Ceti:
  - `IsRegularLocalRing.of_formallySmooth` and `formallySmooth_of_isRegularLocalRing`;
  - `AddMonoidAlgebra.gaussNorm` (real-valued);
  - `closedDiscGaussValuation` (one variable).
- Neither library has p-bases of rings or Hasse–Schmidt motions.

## Supplier sections read (content main)

Each section below was read, along with its layer's last id, to fix the ids of the additions:
- LFR-II §5.3: Abhyankar's inequality, `algebraicIndependent_of_valuation_independent`. Layer 5 ends at §5.4, so A-LFR becomes §5.5.
- LU §0.1 (domination, centres and composites) and §1.2 (monomial valuations).
- SQE:
  - §0.2: universality and homogeneity. A κ-saturated structure receives an elementary embedding of every elementarily equivalent structure of cardinality at most κ.
  - §0.4: Keisler.
  - §3.2: divisible ordered abelian groups.
  - Layer 3 ends at §3.4, so A-SQE becomes §3.5.
  - A-SQE's embedding clause follows from §§0.2 and 3.2 applied to the divisible hull (target.md G9).
- DDR §0.23: p-bases of fields, `DerivedDeRham.IsPBasis`. Layer 0 ends at §0.26, so A-DDR becomes §0.27.
- DVF §0.3 (valuation bases), §2.5 (inseparable defect), §8.1 (transcendence defect). Layer 2 ends at §2.6, so A-DVF becomes §2.7.
- PDERC §RD.0.48 (valuation p-basis, height one).
- JSA §0.2: Hasse–Schmidt derivations; infinite order means maps into B⟦u⟧.
- CAEC §5.3 (Gauss extensions).
- NashBlowups §§5.1–5.3 (p-monomial operators, generic Frobenius basis, freeness of Frobenius).
- EDS §E1.6 (perfect 𝔽_p-algebras, Kunz and its converse).

Merge order (merge-order/ORDER.txt):
- DDR 33, NashBlowups 47, CAEC 91, PDERC 142;
- LFR-II 452, DVF 454, LU 460;
- Part I 461.
- SQE, JSA and EDS are on main and not listed.

So two comparisons inside the additions point forward and move to this roadmap's README: A-LFR's to LU §1.2 and A-DDR's to NashBlowups. A-LFR's clause citing DVF §8.1 moves to DVF's addition or to the README (target.md G9).

## Why part-ii

- **Not a duplicate.** None of the objects or statements is stated anywhere in the tree (table above). The neighbours are the suppliers, at the sections listed.
- **Not a merge.** The only real overlap of objects is with Part III, whose filing restates this part's vocabulary "in the source's form" (its §§1, 3, 5, 7, 8) and proves SR_k (its §18).
  - The family is filed as a chain with named-input interfaces. A merge would make one roadmap of about 29 sections and lose the interface.
  - Ownership fixes the overlap instead. This part owns the vocabulary at its general form (G6), and Part III's triage should import it.
  - Part V adds different theory (presentations, Cox frames, rays, ample presentations).
  - Parts IV, VI and VII cite only the additions.
  - #41518 and #41519 do not state the embedding of countable ordered groups into saturated groups (checked on their full issue texts), so they are comparisons, not merges.
- **Part II of Part I.** Part I keeps GAR_k as its named input and names this part as GAR_k's home. All of Part I's vocabulary is imported by its package ids (G4).

## Direction

- Part I < Part II < Parts III, V < Parts IV, VI, VII.
- SR_k and RC_k are named statements; RG7 and RG10 are "given" them, so nothing here cites Parts III–VII.
- The filing gives Part III the routes of seven statements of its §6. Each gets one owner (G5):
  - by default, named statements here at the Lean's generality, proved by Part III under this part's ids;
  - or, where the prerequisites here suffice, routes here that Part III cites.

## Sources

- **OAI26lib.** openai/math at commit 25d68c0, the head when read. It is the merge of the update of December 19, 2026; history.md lists family 386.
  - Apache-2.0, author-page, certified.
  - The filing cites 39 files. Each was fetched through `sources fetch` into a scratch manifest, then read as text. 37 were accepted.
  - Two were refused with "returned an unrecognised file, not a document": Simultaneous/Extension.lean and Simultaneous/CartierFrame/Jacobian.lean. My notes record the same refusal earlier for another file of this repository.
  - They are files of the same work under the settled key, so no second key and no references request was made. The filing restates their definitions in full (filed §4(a), (b)), and Part III's filing restates extension data and log volume.
  - The package manifest records the folder-level locator and one fetched file. The roadmap cites files and declarations, never lines.
- **Optional references** for the additions, tried through `sources fetch` (none is cited by the filing):
  - Tyc88: A. Tyc, *Differential basis, p-basis, and smoothness in characteristic p > 0*, DOI 10.2307/2047146. Only a JSTOR landing page, in no licence class; not pursued.
  - KN82: T. Kimura and H. Niitsuma, *On Kunz's conjecture*, J. Math. Soc. Japan 34 (1982), DOI 10.2969/jmsj/03420371. Project Euclid landing page with no PDF link; not pursued.
  - Neither is needed: A-DDR's clauses are the design's to prove or cite. No references request was filed.
  - Tei03: B. Teissier, *Valuations, deformations, and toric geometry*, arXiv:math/0303200v1. Fetched and certified, open repository.
    - Tei03 line 497 begins §2.3, on the graded algebra of a valuation.
    - Tei03 line 929 is Proposition 3.5 (Spivakovsky, Piltant): the transcendence degree of gr_ν R over k_R is r(ν) + t_{k_R}(ν), on printed page 19.
    - It is recorded for A-LFR (c).
- `sources check` on the package manifest reports 0 problems.

## Notes for maintainers

- **Part I's downstream sentence (for Part I's package review, #41400).** Part I's README says that with Part II its Layers 7–9 give (R)_k, (R₀)_k and the consequences without hypothesis. Part II, as filed and as triaged here, proves GAR_k only given SR_k and RC_k (and, by default, seven named statements of its §6). The chain becomes unconditional only with Parts III and V and the named inputs of Parts III–VII. This report does not edit Part I.
- **Part III's triage** should import this part's vocabulary (target.md G6) and prove the named RG6 statements under this part's ids (G5), rather than restating them.
- **Universes.** SR_k quantifies over index sets X; as a Prop it fixes X's universe. RG7 uses X = the centred valuations of K, in K's universe.

## Untrusted text

Nothing in the issues, pull-request texts, fetched Lean files or the arXiv text asked for any action. No passage is quoted as suspicious.

## Deliverables

- `packages/ResolutionInPositiveCharacteristicPartII/target.md`
- `packages/ResolutionInPositiveCharacteristicPartII/sources.toml`: OAI26lib, finalised; Tei03, added.
- This report.
- No needs-references.toml: no needed text is missing.
