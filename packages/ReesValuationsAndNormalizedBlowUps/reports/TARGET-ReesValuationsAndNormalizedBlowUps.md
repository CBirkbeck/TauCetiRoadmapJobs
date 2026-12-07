# Triage report: TARGET-ReesValuationsAndNormalizedBlowUps

**Verdict:** part-ii of IntegralClosureOfIdealsAndReductions (roadmap pull request #4514). The name
is `IntegralClosureOfIdealsAndReductionsPartII`; the job's files stay in
`packages/ReesValuationsAndNormalizedBlowUps/` (`target.md`, `sources.toml`, this report). Every
text the target needs was read, so there is no `needs-references.toml`.

## What I read

- The full target: the brief truncates the issue text, so I read the whole of board issue #26489
  (103 KB: Layers 0–7, "Consumed from existing roadmaps", "Not in scope", "Why it matters", "Known
  sources"). It contains no instructions to the worker; nothing suspicious to quote.
- The eight other open targets on the board (#26490–#26497), in full, searched for integral
  closure, Rees valuations, normalized blow-ups, the valuative criterion, analytic spread, rational
  powers and the target's own name.
- The base README and `Suggested.lean` at the head of #4514 (`roadmaps show`), and its state (open,
  not draft, awaiting-review, created 2026-12-07T02:01Z); `roadmaps overlaps
  IntegralClosureOfIdealsAndReductions` (no other pull request changes it, no dropped ids, no close
  duplicate).
- `roadmaps resolve` on the target statement: every cited roadmap and section resolves except
  "WeightedBlowUps Layers 3", which is an open target, not yet a roadmap.
- The supplier sections the target names, on main: TorsionCohomologyInfrastructure §0.7,
  GroebnerGeometry §4.2, AdicSpacesPartII §R0.2 (it contains the `submoduleBlowup` target),
  PadicLocalLanglandsForGL2Qp §0.5, DeformationAndDerivedPatchingAlgebra §§3.11–3.13,
  DeformationAndDerivedPatchingAlgebraPartII §K3.5, AlgebraicModuliForArithmeticGeometry §5.4,
  LogicAndDefinabilityInNumberTheoryPartII §6.3, ClassicalAdicEtaleCohomology §5.3,
  SchemeAndStackFoundations §§0.3, 0.16, 0.20, 0.21, 0.30, 4.11, StableReduction §§0.1, 4.1, 4.4,
  ResolutionOfSingularitiesCharacteristicZero §7.0, LocalFieldsRamificationPartII Conventions.
- The merge order and the board's packages, with the precedents for a Part II whose base is
  another author's open pull request (CountableStructureSpacesPartII, VirtualFundamentalClassPartII,
  ModularCharactersAndBlocksPartII) and for the `<Base>PartII` renaming (LieGroupsPartII,
  EllipticCurveModularityImaginaryQuadraticPartII, SelmerIwasawaCohomologyPartII).

## Searches

`roadmaps grep -i` over main and the 374 open heads, by mathematical object:

| Pattern | Result |
|---|---|
| `Rees valuation` | only the base (its "Not treated") |
| `analytic spread`, `formally equidimensional`, `integral dependence`, `integral closure of (an) ideal` | the base; TorsionCohomologyInfrastructure §0.7 (relative closure in a finite algebra) |
| `B(ö\|o)ger`, `reduction number`, `normali[sz]ation of the blow` | no match |
| `Krull domain`, `Ratliff`, `j-multiplicit\|Flenner`, `equidimensional` | no owner of Krull domains, Mori–Nagata, formal equidimensionality or the j-multiplicity |
| `normali[sz]ed blow` | instances only: StableReduction §4.4 (closed points of arithmetic surfaces), AdicCoefficientsAndComparisonsPartII §§0.11, 4.2 (log regular schemes), ShimuraCompactifications §7.31 (Lan's toroidal models), HodgeTate roadmaps, RelativeJacobiansAndIntegralCurveModels, EllipticKTheory, NashBlowups Layer 6 (normalised Nash blow-up); no general definition or theory |
| `valuative criterion` | about 200 hits, all for properness or separatedness, none for integral closure |
| `contracted ideal\|complete ideal` | no Lipman-style theory |

Libraries at the pins: Mathlib and Tau Ceti have no integral closure of ideals, no reductions, no
Rees valuations, no normalized blow-up, no Krull domains, no formal equidimensionality.
Tau Ceti has universally catenary rings. All carriers the target names exist (`reesAlgebra`,
`Ideal.Filtration.Stable`, `submodule_fg_iff_stable`, `Valuation.leIdeal`,
`LocalSubring.exists_le_valuationSubring`, `Subring.eq_iInf_of_isIntegrallyClosedIn`,
`MvPolynomial.mem_ideal_span_monomial_image`, `TensorProduct.toIntegralClosure_bijective_of_smooth`,
`Scheme.Hom.normalization`; Tau Ceti `reesAlgebra.grade`, `Ideal.affineBlowup`,
`submoduleBlowup.gradedRing`, `Scheme.IdealSheafData.blowup`, `blowupToBase`, `IsNormalScheme`,
`Ring.IsNagata`, `Excellence.RegularAlgebraMap`, `IsIntegralClosure.isNoetherianRing`,
`Scheme.Hom.isFinite_fromNormalization_iff`) **except `Valuation.addValValueGroup`, which is found
nowhere**. Mathlib has `AddValuation` and `ValuationSubring.valuation`/`ValueGroup`.

## Why the verdict

1. *No merge.* The sibling targets do not plan this theory; they defer it to this target by name:
   WeightedBlowUps cites its filed Layer 0 (k), 1 (f), 3 (h), 4 (k), 4 (l) and the Layer 7
   definition and lists "integral closure of ideals and of Rees algebras, rational powers, normalised
   blow-ups" as not its own; NormalizedLinksAndModelFunctions takes "integral closures of ideals,
   Rees valuations and normalized blow-ups" as carriers from it; ConeComplexesAndSubdivisions cites
   its Newton polyhedron; AlgebraicFoliations names it as out of scope; LocalUniformization,
   DefectOfValuedFields, ToricWeakFactorization and AdditivePolynomialsAndWoundUnipotentGroups do not
   touch it. They share an area, not the objects.
2. *Not a duplicate.* The base explicitly does not treat Rees valuations, the valuative criterion,
   Rees's converse theorem or `ht I ≤ ℓ(I) ≤ dim R`; nothing else plans them. The normalized blow-ups
   on main are special cases built for their own roadmaps.
3. *Part II.* The target says it develops integral closure of ideals "beyond
   IntegralClosureOfIdealsAndReductions", cites the base's sections for everything the base owns,
   and is built from the base's "Not treated" list plus the graded, relative, scheme and blow-up
   forms of the same theory. That is the brief's definition of a Part II. Board precedent allows a
   Part II of another author's open pull request; the base must enter the merge order first.
4. *Name.* `<Base>PartII` per the board's convention; the name occurs nowhere on main, at the
   open heads, in the packages or in the merge order.

## Checks of the filing against the sources

The filing's locators and its own corrections hold on the sample I read (witnesses are lines of
the worker's extractions):

- HS 6.8.3 (huneke-swanson line 6256): (3) quantifies over discrete valuation rings between `R/P`
  and `κ(P)` only, so it fails for a field; the filing's correction (add `V = κ(P)`) is right. Same
  for 6.8.4 (line 6266).
- HS 5.2.4 (line 4652): stated for any ring; fails for `k[ε]/(ε²)`, `I = 0`, since the total ring of
  fractions of `R[0·t] = R` is `R` while the formula adds `εtⁿ`. Not in the errata. I generalise the
  filing's domain correction to reduced rings with finitely many minimal primes (the closure splits
  over the factors `(R/P)‾` of `R̄`), marked for the design to check.
- HS 8.4.3 (line 7396) is stated "for every ideal"; with the base's `ℓ(R) = 1` it fails for `I = R`
  when `dim R = 0`; the filing's "proper ideals" is right. HS 5.1.6 (line 4581) and the errata
  (huneke-swanson-errata line 263) agree.
- HS 10.1.1 (line 8580), 10.1.5 (line 8671), 10.1.6 (line 8700, Noetherian hypothesis dropped by the
  errata line 348), 10.2.2 (line 8796, uses Mori–Nagata at line 8833), 10.2.4 (line 8880), 10.3.5
  with the remark on coordinate hyperplanes (lines 9146–9176), 10.4.2 (line 9188), 10.5.5 (line
  9490), 10.5.6 (line 9503).
- HS 11.2.1 (line 10054), 11.2.2 (line 10064), 11.3.1 (line 10320), 11.3.2 (line 10392; the
  filing's `J ⊆ √I` only makes `e(J_P)` defined), 11.3.5 (line 10453): stated without proof ("beyond
  the scope of this book", line 10456), and `j(I) ≠ 0 ⇔ ℓ(I) = dim R` is only asserted (line 10449).
  Hence Risk 3.
- HS B.5.1 (line 18704) is the Dimension Formula theorem for Noetherian domains (universally
  catenary ⇔ dimension formula ⇔ locally formally equidimensional); its proof of (2)⇒(3) uses HS
  5.4.5 and Mori–Nagata (lines 18710–18725). B.4.1 (line 18598) defines formal equidimensionality
  through the minimal primes of the completion, weaker than DeformationAndDerivedPatchingAlgebra
  §3.13's `FormallyUnmixed`, which tests all associated primes.
- Online HS numbering: the text marks Theorem 8.3.5 and Corollary 8.3.6 with their exchanged print
  numbers (lines 7236–7266).
- IT: the Astérisque text (illusie-temkin-viii) states 2.2.1–2.2.4 for reduced schemes with finitely
  many irreducible components and finitely presented centres (lines 252, 266, 274), 2.2.9 (line 308),
  descent as 2.2.10 (line 327), associated points as 2.2.11 (line 333), and has no remark on normal
  morphisms. The arXiv copy of the same exposé assumes Noetherian schemes (line 3915), has Remark
  2.2.10 on normal morphisms (line 3969) and descent as 2.2.11 (line 3973). The filing uses the
  arXiv numbering; its "2.2.11" for descent and "2.2.10" for normal morphisms are right for arXiv
  only. One manifest key records both versions.
- Lipman (lipman-1969): §5 is free of Noetherian hypotheses (footnote, line 461); (5.1) line 488,
  (5.2) line 499, Remarks c)–f) lines 505–521, (5.3) line 522, (6.2) line 542, (6.3) and the formula
  `J‾ = f_*(J𝒪_X)` in its proof, lines 563–573.
- Ma–Schwede (ma-schwede): Setting A.1 (line 1257: reduced ring, finitely generated ideal), Lemma A.4
  (line 1289: `R` normal, normalization finite over the blow-up).
- LJT (lejeune-teissier): Lemme 0.2.1 for any ring and any ideal not containing 1 (line 235),
  Définition 0.2.3 (line 263), irrational example 0.2.4 (line 267).
- Stacks: 00PH (stacks-algebra line 13506), 03GG (line 18610; any `R → B`, smooth `R → S`), 03GH
  (line 20932), 032Y (line 20995), 0331 (line 21059), 0334 (line 21107); 035N (stacks-morphisms line
  6498: any scheme whose quasi-compact opens have finitely many irreducible components), 035S (line
  6651); 080A (stacks-divisors line 3819); 07TD (stacks-more-morphisms line 2744); 0BBS
  (stacks-resolve line 488, same generality as 035N, no reducedness).

## What triage settled, and generalised

- **Settled** (proofs from cited results, sketched in `target.md`): the multi-Rees closure (Das–Roy
  Lemma 3.1, das-roy line 167; HS 2.3.2 at line 1846 and the argument of HS 5.2.1 at line 4616); the
  relative closure of a submodule of an algebra; the all-homomorphisms and scheme forms of the
  valuative criterion; smooth base change for any rings (Stacks 03GG over `R[It]`, base §1.4);
  Temkin Lemma A.1.1 (temkin-2023-relative-log line 2885; a two-line proof from HS 1.5.2, line 995,
  and the base's radical bound; Temkin's minimality argument, lines 2893–2897, does not cover a
  unit last coefficient, where the shorter equation it invokes has the same degree; the proof here
  avoids that case) and Corollary A.1.2 (line 2902; from IT 2.2.4 (i) and A.1.1).
- **Generalised**: normalized blow-ups to the Stacks and Astérisque setting (quasi-compact opens with
  finitely many irreducible components; finite type ideals; reduced with finite presentation for
  the universal property) instead of reduced Noetherian schemes; HS 5.2.4 to reduced rings with
  finitely many minimal primes.
- **Kept marked**: the non-integral scheme forms of the Rees algebra description, composition of
  normalized blow-ups, regular ⇒ normal, the generic-rank multiplicity, the Kodiyalam–Verma
  finiteness (kodiyalam-verma line 16), the Flenner–Manaresi criterion.

## Ownership corrections to the filing

- The filing names StableReduction §4.4, AdicCoefficientsAndComparisonsPartII §§0.11, 4.2,
  TorsionCohomologyInfrastructure §0.7 and the normalised Nash blow-up as users "without an owner"
  that this roadmap serves. They are on main and earlier; StableReduction (§§0.1, 4.1) and
  TorsionCohomologyInfrastructure (§0.7) supply this roadmap, so listing them as consumers would be
  a cycle. They are listed as non-consumers.
- Krull domains and formal equidimensionality were to come from SchemeAndStackFoundations "once
  amended"; no amendment exists, so the Part II owns them (Scope 10).

## Sources

All read from legal places: the Stacks project directly, the other texts from copies the operator
holds (Numdam and arXiv originals, the authors' book page for HS). The HS author URL was refused by
the service (its path spells no author's name); the operator's copy of the same file was used. Flenner–Manaresi
is recorded `uncertified` (paywalled DOI). The service had written a `[[missing]]` entry for HS when
it refused the URL; I removed `needs-references.toml` once the local copy was read, since nothing
remains missing.

## Not done here

No design, no `Suggested.lean`, no edit to the merge order (the worker places the base and this Part
II after LogicAndDefinabilityInNumberTheoryPartII, position 426).
