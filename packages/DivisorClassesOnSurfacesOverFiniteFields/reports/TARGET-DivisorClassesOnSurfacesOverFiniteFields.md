# Triage report: TARGET-DivisorClassesOnSurfacesOverFiniteFields

**Verdict: design.** Name kept: DivisorClassesOnSurfacesOverFiniteFields. Base none, owner none.

The brief, `packages/DivisorClassesOnSurfacesOverFiniteFields/target.md`, keeps the filed material but changes three things:
- **Generality of (A).** The surface statement A1 becomes the input to divisor Tate over every finitely generated field of characteristic p (A3). The statement-file form, dimension ≤ 2 over finite fields, becomes a special case (A4).
- **Planar input.** The hypothesis is the weaker (P′)_p at one characteristic, not (P) at every p.
- **Route of (B).** (B) gets the classical route from A1 through published theorems (B2, B3). The Lean's inputs (P_L) and (R), resolution in every dimension, drop out of every hypothesis and become records.

No text was requested: `needs-references.toml` was not written.

## What I read

- The full filed text: board issue #40539, 115 kB. The brief quotes it truncated, so I read it from the board repository; it is saved in the job's scratch directory.
- The statement files at commit 25d68c0 of openai/math. Their headlines agree with the filing.
  - TateDivisorsSurface.lean: OAI26CC lines 331–351.
  - FunctionFieldBSD.lean: read through a scratch manifest, lines 725–753.
- Four library files, read through scratch manifests:
  - LFunctions/KatoTrihan.lean. The class `KatoTrihan` says exactly that one finite primary part of Ш gives BSD.
  - Resolution/Statement.lean and Resolution/Supported.lean. `supported_log_resolution` is a public theorem whose term the library supplies.
  - TateShafarevich/Spec.lean.
- The manuscript OAI26TCD, 79 pages; page markers equal printed pages.
  - Main Theorem and Theorem 1.1: OAI26TCD lines 14–27.
  - Theorem 1.2 and formula (1.1): lines 78–84.
  - The joints: Theorem 2.7 at line 426 (p. 9), Theorem 3.11 at line 1105 (p. 21), Theorem 5.1 at line 1315 (p. 25).
  - (P′): Theorem 2.20 at line 796 (p. 15), cited from the collection's Euclidean-geometry preprint.
  - Proof of Theorem 1.1, §12.4: line 3056 (p. 61).
  - Lemma 13.1 and Proposition 13.2: lines 3084–3133 (pp. 62–63).
  - Kato–Trihan cited: lines 3134–3137.
  - Corollary 14.1 and its proof: lines 3679–3761 (pp. 74–76). This includes the de Jong–Morrow, Kahn and Ambrosi reductions at lines 3688–3722, the Kummer argument for ℤ_ℓ at lines 3730–3736, and Milne for Br and Artin–Tate at lines 3745–3752.

## Consolidation with the board (step 0)

I compared the target, by mathematical object, with every open target and design listed in the brief:
- EntireCurves;
- PrimePowerFiltrationSystems I–II;
- OptimalSubvarieties I–IV;
- UniformLargeGaloisImages I–IV;
- ThetaHeights I–IV;
- FourTermDiagonalSums I–III;
- RationalDistanceSets I–II;
- ValuesAndBijections I–III;
- UniformBoundsForRationalPoints I–IV;
- HeightsOfPointedCurves I–IV;
- HeightBoundsForVarietiesWithGoodReduction I–IV;
- EffectiveBombieriLang I–IV;
- EffectiveVojta I–III;
- ArtinHolomorphy I–III;
- FrobeniusPrimeSumBounds I–III;
- ZeroFreeContinuation I–II;
- EffectiveMordell I–II;
- EffectiveRoth I–II;
- PrimeVanishing I–II;
- EffectiveAbc;
- RankDimensionComparison I–III.

None of them concerns divisor classes, ℓ-adic Tate classes, Brauer groups of surfaces, or abelian varieties over global function fields. The three OpenAI-collection siblings of December 19 (TorsorPoints…, TentSums…, RankAndOrder…) all work over number fields and are closed as targets.

`board-packages-index.txt` lists no package under review. A board issue search for "Divisor classes" and "Tate conjecture" finds no part II of this target. So no merge.

## Ownership (step 1): not a duplicate

**Tate for divisors.**
- `roadmaps grep` for "Tate conjecture", "divisor Tate" and "Tate in codimension" finds the predicate only in MotivesAndAlgebraicCycles §7.2. That section defines "Tate in codimension p" over finitely generated fields and records targets: rational ⇒ integral divisor Tate over finite fields, and the fibred-surface equivalences with Br, Ш(J) and BSD for J. It proves divisor Tate only for the cases in its register.
- MAC's `Suggested.lean` states no Tate statement.
- GrossZagierAndArithmeticHeightsPartII §2.2 proves Tate classes for one family and says in its Checks that the general conjecture is not asserted.
- FaltingsFinitenessAndIsogenyTheorems and AbelianVarietiesOverFiniteFields own Tate for homomorphisms, which is a different statement.

**Function-field Ш, L and BSD.**
- Greps for BSD near "function field", for Kato–Trihan, for Artin–Tate, for "conjecture of Artin and Tate", for Ш over function fields, and for Brauer groups of surfaces found nothing beyond MAC §7.2. PurityForFlatCohomology mentions a perfect-ring variant of Kato–Trihan's formula, which is unrelated.
- HeightsRationalPointsAndObstructions §1.3 and SelmerIwasawaCohomology §2.12a define Ш over number fields only.

**Main roadmaps checked by heading.** FunctionFieldArithmetic and its PartII cover zeta and L-functions of function fields, Hecke characters and automorphic functions, but not abelian varieties. GlobalShtukas, CurvesOverFiniteFields and K2SymbolsBrauer I–II were also checked.

**Resolution.** Resolution in every dimension in characteristic p has no owner. AdicCoefficientsAndComparisonsPartII §§0.11–0.12 own dimension ≤ 2 and ≤ 3. LogicAndDefinabilityInNumberTheoryPartII (Conventions) takes RS(F₂) as a hypothesis.

So the filing's claim that no section defines Ш, the full L-function, the regulator or the leading coefficient over a global function field is right. The design verdict follows. It is not a Part II: MAC §7.2 is a supplier of a predicate, not a base continued in the same direction.

## Owners the filing missed (decision G4)

These were found by reading the sections themselves.

- **HeightsRationalPointsAndObstructions:**
  - §§0.9–0.10: generalized global fields, including polarized function fields;
  - §§0.19–0.21: the Néron–Tate height and pairing over them;
  - §1.10: Lang–Néron, A(K)/τTr(k) finitely generated;
  - §1.11: the height is positive definite modulo trace.

  With a finite constant field, A(K) is finitely generated and Reg ≠ 0. The filing listed these among the conclusions of the Lean's class. HRPO's polarized height gives place v the weight deg v; the BSD normalization multiplies it by log q (a Check for the design).
- **NeronModelsAndSemistableAbelianVarieties §1.9** `DedekindExistence`: Néron models exist over every connected Dedekind scheme. This is filed item (6).
- **NeronModelsAndSemistableAbelianVarieties §5.6 and ArithmeticGaloisRepresentations §6.3:** local Euler polynomials over any nonarchimedean local field, with integrality and independence of ℓ (filed item (7)). The design must check that §5.6 covers equal characteristic.
- **JacobianChallenge Layer E** (§§E.3, E.4, E.6): the dual abelian variety and Poincaré bundle, which is filed Dual(D, L).
- **InverseGaloisAndArithmeticFundamentalGroups §§IG.0.T2–IG.0.T3** (trace formula) and **WeilConjectures §§1.4, 3.2:** rationality of L(A, s), filed item (8).
- **SchemeAndStackFoundations §2.22** (Brauer group), **DeligneWeightsAndPurity §9.6** (hard Lefschetz) and **AdicCoefficientsAndComparisonsPartII §0.11** (the regular model in B2).

All of them are on main, and `roadmaps resolve` on the brief finds every cross-roadmap citation.

## Generality and route decisions (steps 3 and 5)

**G1, general (A).**
- The manuscript's Main Theorem is stated for every smooth proper variety over a finitely generated field of characteristic p (OAI26TCD lines 14–17).
- GEI21 Corollary 5.4 (GEI21 lines 776–790) says the following are equivalent: Tate for surfaces over finite fields, divisor Tate over finite fields, one-cycle Tate, and finiteness of Ш over global function fields.
- MOR19 Theorem 4.3 (MOR19 lines 1115–1117) is de Jong's reduction.
- AMB18 Corollary 1.2.3 (AMB18 lines 54–55) and KAH23 Théorème 2 with Proposition 3 (KAH23 lines 237–238 and 280–281) pass to finitely generated fields.

So the general statement is supported by refereed sources, and MAC §7.2's predicate is stated at that generality. A3 is a target given A1, and the filed dimension ≤ 2 form is A4. KAH23 is cited in its arXiv v3 numbering; the published numbering that OAI26TCD uses (Proposition 7, Théorème 8) differs.

**G2, (P′)_p in place of (P).**
- The joint J6 is stated given (P′)_p (filed §6(c)). The manuscript uses only a spectral functional on finite planar sets, its Theorem 2.20 (OAI26TCD lines 796–798).
- (P) ⇒ (P′)_p is the filed T1 route through ArithmeticTensorPrices §§9.2(b), 9.3(b), which I read on main.
- ArithmeticTensorPricesPartII §9.3(b), at pull request #6991, constructs the Euclidean price system in characteristic 0 and ends with "Not claimed: (b) and (c) in positive characteristic". ArithmeticTensorPrices §9.3(d) only assumes existence.

So (P′)_p is the weakest input. It is open in the tree, and the vacuity risk is stated.

**G3, the classical route to (B).**
- Filed §12(a) is Kato–Trihan, unconditionally. OAI26TCD cites it at lines 3134–3137 and line 50, and OAI26lib's class says so.
- The finiteness of one primary part of Ш follows from A1 by OAI26TCD Lemma 13.1 and Proposition 13.2. These use Milne's finiteness theorem, the Artin–Grothendieck comparison (TAT66 Theorem 3.1, TAT66 lines 242–248, p. 424), a closed immersion into a Jacobian, and resolution of excellent surfaces (Stacks 0BGP, owned in the tree by AdicCoefficientsAndComparisonsPartII §0.11).

Stating BSD "given (R)" would make an open problem in dimension ≥ 4 a hypothesis only because the Lean's route uses it. (P_L) is a second planar statement, distinct from (P), which the filing itself does not relate to (P′)_p. Both go to records.

**G5, MAC is a supplier.** It is at merge order 107; this roadmap will come after 530. The filed "MAC §7.2 could cite §10" is a cycle and is dropped. MAC's implication from rational to integral divisor Tate is a planned target of a supplier, so it is imported, not added as a hypothesis.

**G6, surface consequences.** These are given (C_ℚ) for one surface:
- TAT66 Theorem 5.2 (TAT66 lines 478–487, p. 436): (i)–(iv) are equivalent, and Br(non-p) is finite;
- MIL75 Theorem 4.1 (MIL75 lines 285–295, p. 525; p ≠ 2) and Theorem 6.1 (line 412, p. 528), from the author's scan read through OCR;
- MIL86 Lemma 9.1 (MIL86 line 1556, p. 349);
- MIL88 Remark 6.5 and §8 (MIL88 lines 935 and 1107, pp. 94, 100).

They become S1.

**G7, the Lean acceptance test.** The joints need μ_n-gerbes, twisted bundles and root stacks, so they stay README statements. `Suggested.lean` states A1 as a predicate and the implications to A3(a), B4 and the two statement-file headlines.

## Sources (step 6)

All were fetched through the sources service; `sources check` reports 0 problems.

| Key | Where read | Licence class | Status |
|---|---|---|---|
| OAI26TCD | paper.pdf at commit 25d68c0 | author-page | certified |
| OAI26CC | statement files at commit 25d68c0 | author-page | certified |
| OAI26lib | library at commit 25d68c0 | author-page | certified |
| GEI21 | arXiv v2 | open-repository | certified |
| GS20 | arXiv v2 | open-repository | certified |
| MOR19 | arXiv v2 | open-repository | certified |
| AMB18 | arXiv v3 | open-repository | certified |
| KAH23 | arXiv v3 | open-repository | certified |
| CTS09 | arXiv v3 | open-repository | certified |
| TAT66 | Numdam | open-repository | certified |
| MIL75 | jmilne.org, recorded by the service | open-repository | certified |
| MIL86 | jmilne.org, recorded by the service | open-repository | certified |
| MIL88 | Numdam | open-repository | certified |
| KT03 | DOI prefix 10.1007, paywalled | none | uncertified |

KT03 is cited by its locator, p. 541, as given by OAI26TCD. I did not look for another copy.

Not cited, so not requested:
- Grothendieck, *Le groupe de Brauer III*. TAT66 Theorem 3.1 and GEI21 Theorem 1.1 state the comparison.
- The collection's Euclidean-geometry preprint. It is (P′)'s source, but (P′)_p is a named input cited at OAI26TCD Theorem 2.20.

## Records and caveats for the design

- The filing cites build/main.tex lines and Lean file lines ("T:34–37", "MS l.724–842"). The README must cite printed theorem numbers and declaration names instead.
- The tex labels are not the printed numbers.
- Every OAI26TCD locator in the brief is a printed number and page, checked against the PDF.
- `ContinuousCohomology.tateShafarevich` (pinned Mathlib, RepresentationTheory/Homological/ContCohomology/Sha.lean) takes a family of fields indexed by places. It may serve as the Ш carrier for B1.
- Main moved from 1dd4bca to 7aa8c96 during the job. The resolver ran against 7aa8c96 and found nothing missing.

## Untrusted text

The issue text, the statement files, the library files and the manuscript contain no instruction addressed to the worker. Nothing was quoted as suspicious.
