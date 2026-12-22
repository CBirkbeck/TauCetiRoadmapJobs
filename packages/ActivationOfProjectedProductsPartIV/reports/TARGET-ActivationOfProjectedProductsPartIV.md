# Triage report: TARGET-ActivationOfProjectedProductsPartIV

**Verdict: `part-ii`.** Name ActivationOfProjectedProductsPartIV, Base ActivationOfProjectedProducts.
The brief is `packages/ActivationOfProjectedProductsPartIV/target.md`. The binding items are G1–G10
there.

## What I read

- The whole filed text (`packages/ActivationOfProjectedProductsPartIV/filed.md`, §§1–17, Why it
  matters, Known sources, licence).
- The sibling filings of the family, read-only with `gh issue view` on the board's jobs
  repository: #41530 (Part I), #41536 (Part II), #41537 (Part III), #41539 (Part V).
- The family's triage files:
  - Part I: board pull request #42695 (verdict `design`; its G1 maps Part I's ids);
  - Part II: board commit e664c87 (verdict `part-ii`; its G1 gives §14 → 4.14 and §15 → 4.15).
  - Part III is claimed and has no triage file yet.
- The board triage files of the suppliers: PressureLawsAndTaggedPacketsPartII, PartIII, PartIV and
  PartV, and ArithmeticTensorProductFormulaPartX.
- The READMEs of PressureLawsAndTaggedPackets (#7656, head 4300cfd) and
  ArithmeticTensorProductFormulaPartII (#7877, head b5ce270), through `roadmaps show`.
- 72 other open target filings, fetched read-only to look for overlap and for citations of this
  part.
- `merge-order/ORDER.txt`, `board-packages-index.txt` (no package under review) and the list of open
  roadmap pull requests.

## Consolidation and duplication

**Search by object.**
- *Library paths.* I grepped every open filing for `Apex/{Chorus, Bank, Weave, Prism, Mist,
  Hoist, Radar}`. Only Parts I, II, V and SimultaneousFeasibilityOfPrices I matched. The SFP I hit
  says the bank of an arena "does not occur" there.
- *Main and the open heads* (`roadmaps grep`):
  - beacon, `\bradar\b`, `halo\(`, literal bit, momentum cell, activation inequality,
    `is a bank|bank inequality`: no match;
  - "stencil": only the finite-difference stencil (FiniteDifferenceStabilityAndMethodOfLines,
    LaxEquivalenceAndFiniteDifferenceSchemes);
  - lexicographic positivity: only lexicographic orders of other kinds (LocalFieldsRamificationPartII,
    FreeGroupsAndLimitGroups, ResolutionOfSingularitiesCharacteristicZero), none separating a
    compact set by a linear form;
  - Wishart: only the Wishart laws of StandardDistributions and its consumers, which this part does
    not use (its credit is the scalar bound in the regime of `Wet`);
  - "evaluation algebra" and "local world": homonyms only (ArithmeticDynamics and others,
    PrismaticCohomology).
- *Other filings that name this part:*
  - SimultaneousFeasibilityOfPrices I–IV (#41540–#41543) and SimultaneousArithmeticRealization III
    (#41549) name §1(d) only to say that their wallet bank is another object.
  - SAR V's voices, choruses and quotes (§§21–23) are `Gate/Encore` objects, not `Apex/Chorus`.
  - ObstructionToMixing I's "lexicographic scores" belong to its decoder.
  - ExtractionOfGaussianFlagsPartV's "glass" (LB/Glass.lean) is another object.
- *Supplier designs:*
  - PressureLawsAndTaggedPacketsPartIII's triage owns pools, quotes and the arena of a pool, and
    says in its Boundaries that local worlds and evaluation algebras are stated in this part's §5.
    Its G5 names this part's §8(a) as the theorem that the arena of a pool is a bank.
  - PressureLawsAndTaggedPacketsPartII's triage names `Apex/Bank/FromScene.lean` as a consumer of
    its §§9–11.
  - PressureLawsAndTaggedPacketsPartV's G6 owns actions over a commutative ring
    (`Spectrum/Action.lean`). The library's `Weave/Miss.lean` takes an `Action` (OAI26lib line 21
    of that file's extraction), so §2(b) cites PL V (target G4).
  - PressureLawsAndTaggedPacketsPartIV §10 owns sectors, cones, Λ in polar form and charts. Its
    "boxes of slopes" are not the boxes in Mom of §10(b) here.

**Conclusion.** No open target or design plans banks, stencils, lenses, Chorus stages and dials,
prisms of this kind, beacons, halos, literal bits or the radar. So there is no merge. Nothing on
main, at an open head or in Tau Ceti owns them, so this is no duplicate. The target is one part of
the family that Part I opens, and it continues in the family's direction: it takes Part II's
fleets and tangents and Part III's hydro engines, and Part V consumes it. That makes it `part-ii`
with Base ActivationOfProjectedProducts, as for Part II of this family.

## Citations of this part by other filings (G1)

- ActivationOfProjectedProductsPartV (#41539) cites, by filed number: §§1(d), 2(a), 8(b), 9,
  9(c), 9(e), 10(a), 10(b), 11, 13, 13(a), 13(b), 14(a), 14(c), 16, 17. I disambiguated each
  "Part IV §" by context: "PL Part IV §§2, 10(c), 10(f), 11" are PressureLawsAndTaggedPacketsPartIV.
- Parts I, II and III cite §§1(d), 8(b), 13(b), 17 in their Scope chains. In comparisons, Part II
  §17(10) cites §9 and Part III §17(1) cites §1(d). These are forward pointers. If a design puts
  one on a *Needs:* line, the family has a supply cycle (target R2).
  - **Note for Part III's triage, still open:** keep "the inequality that defines a bank (Part IV
    §1(d))" as prose.

## Checks of the filed statements against the sources

**Library (OAI26lib at 25d68c0, read through the sources service).** Witness lines are lines of
the worker's extraction, which are the file's lines + 4. Each locator matches the filed one.

| Declaration | File | Extraction line | File line | Filed locator |
| --- | --- | --- | --- | --- |
| `structure Bank` | `Bank/API.lean` | 24 | 20 | `Bank/API.lean:20` |
| `from_scene` | `Bank/FromScene.lean` | 26 | 22 | 22–36 |
| `earn_literal` | `Bank/Earn.lean` | 36 | 32 | 32–51 |
| `pool_bank` | `Bank/Earn.lean` | 58 | 54 | 54–68 |

- The bank class is exactly filed §1(d). `earn_literal` takes any `NormedField P`, so filed §7(f)
  holds at any normed field.
- `from_scene` builds the pool from `PF.exists_formula`, then `AeroCost.costs F` and
  `(fin v).engine`. So modular prices enter only through the formula: this is target G6(d).
- `Radar/API.lean`: `Radar` at line 38 of the extraction (file 34) is stated for
  `v : FinEmb K two`, and `toll` uses `Real.log 2`.
- `Radar/Rate.lean`: `theorem radar [WAPI]` at line 103 (file 99).
- `Radar/Surface.lean`: the cabins take values in `ZMod 2`.
- `Hoist/Bool.lean`: `lit` at line 25 (file 21) is over every `p : Nat.Primes` with `Bool`
  literals. So §15 is at every prime, as filed.
- `Prism/Beacon.lean`: `beat := Real.log 2 / 8` at line 44 (file 40); Beacon and Good at lines
  53 and 65. The beacon is linear in the beat: G6(b).
- `Mist/Halo.lean`: `tip := d • dir k.solid.choose` at line 30 (file 26) is a choice of an
  interior slope (G5); `dab` with `Real.log 2` is at line 71.
- `Prism/Height.lean`: lexicographic positivity is on `ℝ × ℝ × ℝ` (`Tone`, line 15). It is the
  case n = 3 of G6(a).
- `RankCircuits/Virtual/Acquire.lean`: the local world is `structure World` at line 42 (file 38;
  the locator PL III's filing gives), with `Tap` at line 208.
- `RankCircuits/Virtual/Evaluation.lean`: `A` at line 47 is a `SeparationQuotient`, not a
  completion. So the filed "completeness apart" in §5 is right (G3).
- `RankCircuits/Virtual/Pool.lean` was also read.

**Manuscript (OAI26TSF, `paper.pdf` at 25d68c0).** Printed pages equal page positions. The running
heads were checked at OAI26TSF lines 10084 (p. 203), 10133 (p. 204), 10288 (p. 207), 10580
(p. 213), 11057 (p. 222) and 11105 (p. 223).
- Proposition 8.43: line 10117, p. 203.
- Definition 8.44: line 10134, p. 204.
- Theorem 8.45: line 10139, p. 204. It is stated modulo a prime p, with input cells in bands of
  ratio p (lines 10141–10142).
- §8.6.2: line 10306, p. 207, with `s = log(p)/(2p²)` at line 10308.
- §8.6.3 starts at line 10610 (p. 213).
- Definition 8.61: line 11061, p. 222.
- Assumption 8.62: line 11094, p. 222, inside §8.7.3 (line 11050).

The filing cites these by lines of `build/main.tex`. The README must use these printed numbers
(G10).

**Mathlib at the pin.** The filing names, all present:
- `geometric_hahn_banach_open` (Analysis/LocallyConvex/Separation.lean);
- `lebesgue_number_lemma_of_metric` (Topology/MetricSpace/Pseudo/Lemmas.lean);
- `MeasureTheory.tendsto_integral_of_dominated_convergence`;
- `Convex.addHaar_frontier` (Analysis/Convex/Measure.lean);
- `PadicComplex`;
- `SeparationQuotient` (Topology/Defs/Filter.lean), for §5.

**Supplier ids at the heads.**
- PressureLawsAndTaggedPackets: Conventions (bands, `ℓ_b`), 1.1 (cells, slabs), 1.2 (Λ, mass,
  moment, with `mass(slab) = μ_b`), 1.3, 1.4, 1.5 (Forward), 2.1 (world rules, WAPI).
- ArithmeticTensorProductFormulaPartII: 1.4(c) (the image of Λ under a dilation by a is a·Λ) and
  1.4(d) (the tail bound).
- The filing's "ATPF II §1(c), (d)" are these. Its "ATPF II §1 (Λ)" is PL 1.2.

## Why the generality items

- **G6(a).** The lexicographic separation holds in every dimension by the same induction. It is
  a cheap general statement, and the ℝ³ form stays a target.
- **G6(b).** The beacon and the shine theorem are linear in the beat.
- **G6(d).** The library's route uses modular prices only to get a formula. So banks exist for
  the costs of every formula.
- **G6(c), the radar at every prime, is conditional.**
  - For: the manuscript states the comparison modulo every prime (Theorem 8.45, §8.6.2), and the
    banks of §8(b) exist at every prime.
  - Against: the arena clause copy_bit reads only `{0, 1}`-valued functions (PL III filed §2(b)).
  - So the general form must keep bit wires and let echoes and air take values in ℤ/p.
  - I checked by hand that the constraints of §17's route, `2b ≤ log p`,
    `2b ≤ depth·minima` and `depth·p·minima ≤ log p`, are met by the manuscript's `s` with
    `depth = p·s/minima`. These reduce to the filed constants at p = 2.
  - I did not check every step. The design does, and keeps the filed radar either way (R4).

## Sources

`sources.toml` records OAI26TSF and OAI26lib, both certified (author-page, Apache-2.0). They have
the keys and files that Parts I and II use. `sources check` reports 0 problems. No text was
missing, so I wrote no `needs-references.toml`.

## Untrusted text

Nothing I read (filings, triage files, library files, the manuscript) asked me to run commands,
change files or contact services. Nothing suspicious to report.

## Notes for other jobs

- **Part III's triage** (claimed): keep §1(d) of this part as prose in its §17(1) comparison. Its
  §15 should own the row set `R(S, L)` (this part's §4 cites it), and should keep fences and cages
  with their filed numbers. This part cites §§15, 15(a) and 16.
- **PressureLawsAndTaggedPacketsPartIII's design:**
  - local worlds stay here (§5);
  - its pool and arena of a pool are cited by §8(a);
  - its filing calls the evaluation algebra "completed", while the library's `A` is a separation
    quotient; one sentence there should say which.
- **PressureLawsAndTaggedPacketsPartV's design:** this part becomes a consumer of its §3(b), the
  definition of an action.
