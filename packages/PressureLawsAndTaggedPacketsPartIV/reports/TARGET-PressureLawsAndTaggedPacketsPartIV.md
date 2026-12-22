# Triage report: TARGET-PressureLawsAndTaggedPacketsPartIV (board issue #40900)

**Verdict.** `part-ii`, name `PressureLawsAndTaggedPacketsPartIV`, base PressureLawsAndTaggedPackets.
- The brief is `packages/PressureLawsAndTaggedPacketsPartIV/target.md`.
- The manifest `packages/PressureLawsAndTaggedPacketsPartIV/sources.toml` has two certified
  entries, OAI26RHE and OAI26lib, the keys Parts I and II use. `sources check` reports 0 problems.
- I filed no references request: every text was readable.

## What I read

- **The filing.** All of `packages/PressureLawsAndTaggedPacketsPartIV/filed.md`: §§1–11, Why it
  matters, Known sources and Licence class.
- **Part I.**
  - The README and `Suggested.lean` at the head of roadmap pull request #7656 (`roadmaps show`).
    The README numbers its sections 1.1–5.8.
  - The board package `packages/PressureLawsAndTaggedPackets/target.md`, for the filed numbering
    §§1–16 (issue #40642) and its G3/G4. G3: no addition to IRC §1.1; the Frobenius facts are
    Mathlib and Tau Ceti. G4: the qualitative PNT is Mathlib `Chebyshev.tendsto_theta_div_atTop`.
- **Part II.** `packages/PressureLawsAndTaggedPacketsPartII/target.md` (part-ii, claimed design
  #42128) and its report. I followed the same conventions: filed-number ids (G1) and a table for
  Part I's citations (G2).
- **Board issue bodies** (read-only `gh issue view`, saved in scratch).
  - PressureLawsAndTaggedPackets Parts II, III and V–XII.
  - The open targets of these families:
    - ActivationOfProjectedProducts I–V;
    - SimultaneousArithmeticRealization I–V;
    - SimultaneousFeasibilityOfPrices I–IV;
    - InterpolationAtRetainedPlaces I–V;
    - GlobalAndLocalRegisters I–V;
    - RestrictionSpacesOfStations I–VI;
    - SamplingFromExpandingNets I–II;
    - HyperfiniteLengthCategories I–VI;
    - ObstructionToMixing I–III;
    - SimultaneousNearMinimizers;
    - ExtractionOfGaussianFlags I–VI;
    - VerticalFluxReduction I–III;
    - RestrictionToSynchronizedIntervals I–VIII;
    - NoPatchRuleByDiagonalization IX–X.
- **Open roadmap pull requests, at their heads.**
  - ArithmeticTensorProductFormula #7719: Layer 1.
  - MetricUltraproductsOfNormedRings #7675: Layer 4.
  - SpectralPointsOfPlacedTensors #6836: 8.1.
- **Board designs.** ArithmeticTensorProductFormulaPartII `design/README.md`: 1.1, 1.4 and the
  Layer 5 headings.
- **On main.**
  - DiophantineApproximationAndTranscendence 0.4;
  - SieveMethodsAndPrimePatterns 0.11 and 0.11a;
  - GeometryOfNumbersAndQuadraticArithmetic 4.1 and its Scope;
  - LowRankRandomizedAndTensorApproximation 3.1;
  - StandardDistributions 10.4 and 11.1;
  - ConvexAnalysisAndDuality 1.4;
  - the ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups 1.1 heading;
  - AnalyticNumberTheoryPartI 0.8 and 0.11;
  - ExplicitPrimeCounting 4.1 and Layer 7 headings.
- **Merge order.**
  - Present: PressureLawsAndTaggedPackets (61), MetricUltraproductsOfNormedRings (512),
    SpectralPointsOfPlacedTensors (519), ArithmeticTensorProductFormula (522) and
    ArithmeticTensorProductFormulaPartII (527).
  - Absent: PressureLawsAndTaggedPacketsPartII and PartIII (R1).
  - The board package index lists no package under review.
- **Mathlib at the pin.** Names checked:
  - `ZSpan.fundamentalDomain`, `ZSpan.exist_unique_vadd_mem_fundamentalDomain`,
    `ZSpan.volume_fundamentalDomain`, `ZSpan.isAddFundamentalDomain`;
  - `ZLattice.covolume_eq_measure_fundamentalDomain`, and the asymptotic counts
    `ZLattice.covolume.tendsto_card_*`;
  - `NumberField.mixedEmbedding.covolume_integerLattice`, `Convex.addHaar_frontier`;
  - `Chebyshev.tendsto_theta_div_atTop` (in `NumberTheory/LSeries/WeakPNT.lean`);
  - `zorn_le_nonempty₀`, `AddSubgroup.relIndex` (through `to_additive`);
  - `ProbabilityTheory.stdGaussian`, `Complex.Gamma`, `Real.eulerMascheroniConstant`.

  No Mathlib lemma gives the packing or covering inequality of A1; Mathlib has only the covolume
  identity and asymptotic counts.

## Consolidation (step 0)

No open target or design plans the same theory, so the verdict is not a merge.

- **PressureLawsAndTaggedPacketsPart V (#40909).**
  - Its §§1–2 (decks, rank, ent, data processing, Ruzsa) list "Part IV §1 (the consequences of the
    flow laws)" under Owned elsewhere. Its route cites Part IV §1(a)–(c), (d), (e) and (f).
  - It is a consumer. It also restates "additive" and "bounded by d" (its §2(a)), which this part
    owns (G9).
- **PressureLawsAndTaggedPacketsPart III (#40895).**
  - It proves arenas (§§1–3), the world rules (§5), Frobenius elements and places (§6), prisms and
    PrismAPI (§§7–8), and WAPI (§9). It names Part IV §2(b) as the consumer of arenas and §§6, 7
    as the consumers of prisms.
  - So it is a supplier, and it discharges this part's PrismAPI and WAPI hypotheses (G7).
- **PressureLawsAndTaggedPacketsPart II (#42128, design).** It supplies configurations and costs
  (filed §§2–3). Its own brief lists this part as a consumer of those sections.
- **SimultaneousArithmeticRealization II (#41548).**
  - It defines "traffic of a kit" (inlet, residual, flight; `DeskTheory/Traffic.lean`) and notes
    that "the route of PL-IV §3(a) names this class without stating it".
  - The library's Grading for a kit is `Traffic.grading`, and an estate gives traffic. SAR cites
    PL-IV, so PL-IV is earlier in the order of supply. G5 therefore makes this part own the
    definition, and SAR II's design cites it.
  - That is one definition, not a second plan of the theory, so it is not a merge.
  - SAR III's filing describes PL-IV §2 as giving clocks, shots, reels, prices, stocks, ready reels,
    stations, kits, heights, credits and estates "in outline". This led to G4: exact definitions.
- **ActivationOfProjectedProducts I–V, InterpolationAtRetainedPlaces I–V,
  RestrictionSpacesOfStations IV–V, GlobalAndLocalRegisters I/III/IV, ObstructionToMixing II and
  SimultaneousFeasibilityOfPrices I.** They cite "PL-IV §n" or "PressureLawsAndTaggedPacketsPartIV
  §n" as suppliers. G1 lists them.
  - The files they share with this filing by name only are different files: `Sweep.lean` in
    EN/, F/, D/ and the hydro sweeps of APP III; `Motion.lean` in EN/.
  - APP II restates the library's ANG sector-type calculus, which this filing explicitly leaves
    out.
- **ArithmeticTensorProductFormulaPartII (design).** Its 1.4(g) states the density of Λ in every
  dimension. Filed §10(c) has the same density on `Mom`, as its first clause, and G3 makes it a
  citation. The rest of §10 (sectors, the angular measure, mass) is not there.
- **ArithmeticTensorProductFormula (#7719).** 1.2(c) is the one-direction case of addition A2.
  That is a special case, not an overlap.

## Ownership elsewhere (step 1)

Nothing in the tree owns kits, estates, the four instances, the harvest, the rebates, the Gaussian
coupons or slope sectors in this sense. Searches by object:
- `roadmaps grep` for primes in short windows, fundamental-domain counts and the width increment;
- the board issues;
- the library file names.

The only prior owners found are of pieces, and the brief cites them:
- **Λ's density:** ArithmeticTensorProductFormulaPartII 1.4(g).
- **Calculus of `≤` and nonnegativity:** Part I 1.6 and 1.8.
- **§4(b):** AnalyticNumberTheoryPartI 0.8 gives a one-line route.
- **Short-interval primes:** ExplicitPrimeCounting Layer 7 has explicit forms. That is a
  comparison only.

So the verdict is not `duplicate`.

## Why part-ii

The target continues PressureLawsAndTaggedPackets in its own direction: it states the instances of
the interfaces Part I 2.2–2.8 states. It is the fourth of the twelve parts the filing names. Part
II's triage used the same verdict and base.

## Findings and checks

**Part I citations (G2).** The filing cites Part I's filed numbering (issue #40642), not the README.

| Filed | README id | How I located it |
| --- | --- | --- |
| §§1–7 | 1.1–2.8 | Section by section |
| §10 | 2.12 | `r_F` |
| §15(b) | Mathlib `Chebyshev.tendsto_theta_div_atTop` | Recorded in Part I's Scope and ownership |
| §16 | 5.8 | |
| §13's "addition to IRC §1.1" | none | Part I's design dropped it (G3 of its brief) |

**MUNR (G3).** The filed "MetricUltraproductsOfNormedRings §5" is Layer 4 at #7675 (4.3,
compactness). This part uses it only through Part III §1(c).

**Library locators.** All checked at commit 25d68c0 through the sources service. An OAI26lib
extraction has four header lines, so file line = extraction line − 4.

| Declaration | Witness (extraction line) | File line |
| --- | --- | --- |
| `exists_laws` | OAI26lib `DeskTheory/Laws.lean` line 19 | 15 (filed :15) |
| `harvest` | `DeskTheory/Bloom.lean` line 22 | 18 |
| `bloom` | `DeskTheory/Bloom.lean` line 32 | 28 |
| `rebates` | `Rectangle/Probe/Rebate.lean` line 119 | 115 |
| `gaussian_of_place` | `Analytic/Gaussian.lean` line 41 | 37 |
| `analyticStep` | `Analytic/Step.lean` line 21 | 17 |
| `Estate` | `DeskTheory/Estate.lean` line 32 | 28 |
| `exists_estate` | `DeskTheory/Estate.lean` line 38 | 34 |
| `Estate.traffic` | `DeskTheory/Estate.lean` line 58 | 54 |
| `Traffic` | `DeskTheory/Traffic.lean` line 83 | 79 |
| `Traffic.grading` | `DeskTheory/Grading.lean` line 223 | 219 |
| `probing` | `DeskTheory/Probing.lean` line 106 | 102 |
| `Estate.angular` | `DeskTheory/Crown.lean` line 271 | 267 |
| `sensors` | `DeskTheory/Sensors.lean` line 74 | 70 |
| `weight_eq_mass` | `EllipticRank/Apex/Wind/Fresh.lean` line 24 | 20 |
| `sectorChamber` | `EllipticRank/Apex/Wind/Fresh.lean` line 57 | 53 |
| `sectorWall` | `EllipticRank/Apex/Wind/Fresh.lean` line 73 | 69 |
| `recur`, `Source`, `next`, `dense_fin`, `monochrome`, `cover`, `prime` | `DeskTheory/Sweep.lean` lines 48, 71, 76, 90, 139, 155, 185 | 44, 67, 72, 86, 135, 151, 181 |

**Hypotheses** (they fix G6 and G7):
- `exists_laws`: `[WAPI]`, `K` Galois, `Arenas C`.
- `harvest`: `[PrismAPI]`, a `PNT.Basic` argument, `[Laws P]`, `K` Galois.
- `rebates`: `[PrismAPI] [Flow.Laws G.flow] [Probing G]` (Rebate.lean line 89), for any number
  field.
- `gaussian_of_place`: `[Sensors P]`, a place and a residue map, for any number field.
- `analyticStep`: `[WAPI]`, `F` Galois. It finds a place through `pad_exists_split`, which G8
  replaces by Part III §6(b), first clause, valid for every number field.
- Grading needs only traffic. Probing and Angular take `[WAPI]` and an estate; Sensors also takes
  `K` Galois.

**Manuscript locators.** OAI26RHE extraction; printed pages equal page markers, checked on the
running heads (OAI26RHE lines 10223 and 14688).

| Item | Page | Witness (OAI26RHE line) |
| --- | --- | --- |
| Theorem 3.24 | p. 122 | 6194 |
| 3.4.18 | p. 200 | 10224 |
| 3.4.24 | p. 209 | 10711 |
| 3.4.30 | p. 222 | 11361 |
| 3.4.31 | p. 223 | 11406 |
| 3.4.34 | p. 228 | 11707 |
| §3.5 | p. 231 | 11837 |
| §3.9 | p. 288 | 14691 |
| Definition 3.141 | p. 288 | 14721 |
| 3.9.2.1 | p. 288 | 14711 |
| 3.9.2.4 | p. 290 | 14787 |
| Definition 3.144 | p. 290 | 14825 |
| Definition 3.145 | p. 291 | 14838 |
| 3.9.2.5 | p. 293 | 14955 |
| 3.9.2.6 | p. 295 | 15064 |
| 3.9.2.7 | p. 297 | 15172 |
| 3.9.2.8 | p. 300 | 15282 |

The manuscript's 3.4.24 uses Chebotarev's density theorem (OAI26RHE line 10733). The library and
this filing replace it with a pigeonhole over the Galois group, so the theorem is a comparison
only and no text was requested for it.

**The constant `c` of §10 (G3).** From ATPF II 1.4(g) with `n = d + 1`,
`c = Γ((d+2)/2)/π^(d/2)`. Checks:
- `d = 0` gives 1;
- `d = 1` gives 1/2;
- the minimum over `d` is about 0.190, at `d = 5` (`Γ(3.5)/π^2.5 ≈ 0.190`; `d = 6` gives `6/π³ ≈ 0.194`).

So the library's bounds `(1/10)^(d+2) ≤ c ≤ (d+1)^(d+2)` follow from the closed form.

**The §11 comparison paragraph.** Its file census (which EllipticRank folders import WI; the nine
files of C14) belongs in reports, per G12. I did not re-verify the counts. The design should
recount them if it keeps any number.

## Sequencing (R1)

This part's suppliers Part II (claimed design) and Part III (claimed target, no triage yet) are not
in the merge order or in any pull request. Part II itself waits for
ArithmeticTensorProductFormulaPartX (its R1).

The design of this part cannot fix the ids it cites until both are designed. ATPF II is a board
package with no content pull request yet, so its ids are UNRESOLVED at the section check until it
is ported.

## Notes for other jobs

Data for maintainers, not instructions.
- **SimultaneousArithmeticRealization II's triage or design:** cite PL-IV for traffic (G5).
- **PressureLawsAndTaggedPacketsPartV's design:** cite PL-IV §1 for "additive" and "bounded by
  d", rather than restating them.
- **Part I (#7656):** its Downstream consumers and Scope still describe the three-part plan (R2).
  Its 2.12 definition of `r_F` should not depend on this part's §8(c) (R4).
- **PressureLawsAndTaggedPacketsPartIII's triage:** its filing cites "MUNR §5" (Layer 4 at #7675)
  and "the addition that Part I §13 carries", which Part I dropped.

## Suspicious passages

None. The filing and the issue bodies I read contain no instructions to the reader beyond their
mathematical content.
