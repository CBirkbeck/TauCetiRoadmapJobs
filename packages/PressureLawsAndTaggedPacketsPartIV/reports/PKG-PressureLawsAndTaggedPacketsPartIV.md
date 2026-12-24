# Package report: PKG-PressureLawsAndTaggedPacketsPartIV

Deliverables written: `packages/PressureLawsAndTaggedPacketsPartIV/README.md`, `Suggested.lean`,
`metadata.toml` (`topic = "math.NT"`, `core = true`, as the base roadmap's package and SieveMethodsAndPrimePatterns on main), `sources.toml` (one correction, below), `additions.json`, and
`additions/tiling-counts.{md,lean}`, `additions/width-increment-cone.{md,lean}`.
`design/plan.json` is unchanged: both `gaps` entries are realised as supplier sections, none was
stated already, so no entry was removed.

The README is the accepted design written out in package form. The changes from the design are
listed under "Changes from the accepted design" below; nothing was re-planned.

## Headline theorems

| Headline | Where | Lean |
| --- | --- | --- |
| The pressure laws: for K Galois, a scene S and costs C over (S, K) with Arenas for C, some setup over (K, S) has Laws (the setup of a kit with an estate); the four classes for the setup of a kit with an estate | 2.12(b), 2.3, 2.2(c) | not statable: setups, desks, flows, the interface classes (PressureLawsAndTaggedPackets Layers 1–2), configurations and costs (PressureLawsAndTaggedPacketsPartII §§1.2–1.3), arenas and WAPI (PressureLawsAndTaggedPacketsPartIII) are in neither Mathlib nor Tau Ceti, nor are the reels, stations, kits and estates built on them |
| The harvest: every setup over a Galois field with Laws has Harvest | 3.6(c) | not statable: same carriers, and the prism statement |
| The rebates: every setup with the flow laws and Probing has Rebates | 3.7(b) | not statable: same carriers |
| The Gaussian coupons: every setup with Sensors over a number field has Gaussian (constant 2(r_K + p)) | 4.9(b) | not statable: same carriers, and r_K (PressureLawsAndTaggedPackets §2.12) |
| Every interface for the setup of a kit, Destruction included | 4.12 | not statable: same carriers |
| Fresh sector desks: height 0, entropy mass(K)·log#α | 5.11 | not statable: kits, stations, desks |
| Mass as the chamber weight of the normals in the momentum space of a frame | 5.10(f) | not statable in that form (frames, charts, weight of PressureLawsAndTaggedPackets §§1.1, 2.4); its content in Mom is stated as `angular_cutOut` (5.10(h)) |
| The recurrence over periods (the step of the harvest that replaces Chebotarev's density theorem), with prime periods as a source | 3.5(e), 3.5(b) | stated: `exists_colour_period_cover`, `isPeriodSource_mul_log` (definition `IsPeriodSource`) |
| The angular measure is the slope law of the tilted Gaussian | 5.10(b) | stated: `lintegral_angular` |
| The angular measure is the multivariate t law (ν = 2, S = I/2), c_d = Γ((d+2)/2)/π^(d/2) | 5.10(g) | stated: `angular_eq_multivariateT` |
| The angular measure of every polyhedral set of slopes is the Gaussian chamber integral | 5.10(h) | stated: `angular_cutOut` |

Definitions in `Suggested.lean`, each needed by a stated headline and each with a real body:
`IsPeriodSource`, `Mom` (an abbreviation of `EuclideanSpace ℝ (Option ι)`), `dir`, `slopeOf`,
`angularConst` (the filed integral), `angular` (`volume.withDensity`), `cutOut`. Every name is
backticked in the README at the clause it states; every backticked name of the README's own is
declared (12 of 12).

## Elaboration

`lake env lean packages/PressureLawsAndTaggedPacketsPartIV/Suggested.lean`, run from the content
checkout after building `TauCeti.Probability.Distributions.MultivariateT.Basic` (missing object file;
built with `lake build` of that module): **5 warnings, all `declaration uses 'sorry'`** (lines 77,
87, 129, 138, 148); no other message. Header: `module`, eight Mathlib modules and one Tau Ceti
module; no `set_option`, no sorry'd data, `theorem` only. `#min_imports` reported that the Tau Ceti
module alone suffices; the Mathlib modules that define what the file uses are kept explicitly.

Mechanical binder check: a scratch copy with `#check @name` for all 12 declarations was elaborated.
Every declaration carries its binders (`[Fintype ι]` on `angularConst`, `angular` and the three
Layer 5 theorems; `[DecidableEq ι]` on `angular_eq_multivariateT`, which `multivariateTMeasure`
needs; `[Finite I]` on the recurrence) and each elaborated type matches its README clause. One
change came of it: the slope map was named `slope`, which is ambiguous with Mathlib's root
`slope` (the difference quotient) once the namespace is opened; it is now `slopeOf`.

## Supplier additions

Both `gaps` entries of the plan are written as units for suppliers on main:

| slug | supplier, layer | id | why this id |
| --- | --- | --- | --- |
| tiling-counts | SieveMethodsAndPrimePatterns, Layer 0: finite weighted sieves and local data | 0.12 | last unit `### 0.11a`; next number 12; the README mentions no "0.12"; heading form and lower-case title of 0.11a |
| width-increment-cone | LowRankRandomizedAndTensorApproximation, Layer 3: Gaussian widths and Gaussian embeddings | 3.6 | last unit `### 3.5`; the README mentions no "3.6"; heading and bullet form of 3.1–3.5 |

- Step 1 (stated already?) checked by object: Mathlib has asymptotic lattice counts
  (`ZLattice.covolume.tendsto_card_div_pow`) and fundamental domains, not the packing and covering
  inequalities for a bounded tile; Tau Ceti has packing bounds for balls in other settings
  (Fuchsian covolume, hard spheres), not for tiles; `roadmaps grep` over main and the open heads for
  counts by translates of a tile, width increments or far-point limits, sources of periods and the
  angular measure found only ArithmeticTensorProductFormula §1.2(c), the case N = {e} of 3.6, which
  both texts cite. MeanWidthAndCauchyFormulas (main) has no Gaussian width increment.
- Both suppliers carry signatures for their sections in `Suggested.lean`, so each unit has a
  declaration file. The declarations use `_root_`-qualified names and fully qualified constants so
  that they elaborate at the end of the file or of a namespace body. Each was elaborated appended
  to the supplier's `Suggested.lean` at the pins: SieveMethodsAndPrimePatterns 43 → 45 `sorry`
  warnings, no error (a first attempt failed because `μ` is the Möbius notation opened in that
  file; the measure is named `vol`); LowRankRandomizedAndTensorApproximation 42 → 43 `sorry`
  warnings, no error (a first attempt failed on `t • N` for sets, whose instance is scoped to
  `Pointwise`; the image under `a ↦ t • a` is written instead). The four Tau Ceti modules that
  LowRank imports and whose object files were missing were built with `lake build` first.
- The width unit is stated on ℝⁿ, where §3.1 defines `gaussianWidth`, with a second bullet giving
  the form on a finite-dimensional inner product space V (the accepted design's V form, by a linear
  isometry and Mathlib `ProbabilityTheory.stdGaussian_map`); 5.10(e) uses that form on Mom.
- The tiling unit carries the filed lattice statement as its second paragraph ("Lattice tiles") and
  the general family-of-points form, which 4.8(a) uses, as its first. The lattice covolume clause
  has no declaration: it is `ZLattice.covolume_eq_measure_fundamentalDomain` in one step.
- No list lines of the suppliers (consumers, references, dependencies) are part of the units; the
  units cite no source.
- Section check simulation: in a scratch clone of the content checkout with both units inserted at
  the ends of their layers, the section check of this README reports 0 findings (below).

## Changes from the accepted design

- **Review note C01 (applied).** 3.6's `*Needs:*` line and the Layer 3 Dependencies now list
  PressureLawsAndTaggedPackets §2.3 (Grading's image desk, used in the route of 3.6(b)).
  `design/plan.json` was not edited (the brief allows only the gaps change there).
- **Review note N01 (not applied, form only).** The Part II and Part III citations stay in the form
  `PressureLawsAndTaggedPacketsPartIII 4.9`, full name before every id. Neither roadmap has a
  roadmap pull request yet (absent from the 98 open pull requests listed for this job; both are
  accepted board designs). A scratch copy with all 48 such ids signed gave 24 blocking UNRESOLVED
  lines ("no roadmap has that name") in the section check; the unsigned form gives none, and the
  dependency check places this roadmap after Part III (merge order: Parts II, III, IV at lines
  535–537). Signing is mechanical once those roadmaps can be resolved.
- **Review note N02 (applied).** IdelicReciprocityCountsAndCyclotomicClassGroups has its own
  subsection under Exact supplier contracts saying it is nested under ShortGRH, and Scope says so.
- Supplier sections cited by id: 4.8 cites SieveMethodsAndPrimePatterns §0.12, 5.10(e) cites
  LowRankRandomizedAndTensorApproximation §3.6, in the routes, in Dependencies, in Scope and
  in Exact supplier contracts (each with a short statement of what is used). The two `*Needs:*`
  lines (4.8, 5.10) cite the layers, SieveMethodsAndPrimePatterns Layer 0 and
  LowRankRandomizedAndTensorApproximation Layer 3, because the section check reads the suppliers on
  main, where the two units are not yet applied (see the section check below). The design's
  "section this roadmap adds" wording and Scope's sentence about additions are gone.
- 5.10: the definitions carry their Lean names; (b) and (g) name `lintegral_angular` and
  `angular_eq_multivariateT`; (g) now reads "the multivariate t law on ℝ^ι" (slopes are the
  Euclidean space ℝ^ι, so no identification is needed); new clause **(h)** with route and status
  T1 (the angular measure of cutOut(A) for every finite A is the Gaussian chamber integral); the
  status line now reads (a)–(h) T1, since §3.6 is written.
- 3.5: `IsPeriodSource`, `isPeriodSource_mul_log`, `exists_colour_period_cover` named at (b), (e).
- New Checks: 3.5 "Unbounded is not enough"; 5.10 "The zero form in (h)".
- Summary: the sector headline states the angular law, the tilted-Gaussian representation and the
  chamber integral with their hypotheses. Conventions: 5.10(h) added to the clauses without a
  counterpart in the family's numbering.
- Downstream consumers: Part XI's use is what its design on the board cites (§1.1 with 1.1(a) and
  1.1(f), §2.2, §4.8 and 4.8(c)), where the design had 1.1(a), (d), (e), (f) and 4.8(c); the other family parts and the other families are worded as
  "builds on" / "are written on" without "planned"; the bullet about other roadmaps citing the
  additions was dropped (the additions are now supplier sections). The Boundaries bullet on decks
  says which parts own them, without "planned".
- Contracts from Mathlib: one bullet for the carriers of `Suggested.lean` (`EuclideanSpace`,
  `WithLp.toLp`, `StrongDual`, `Real.Gamma`, `Filter.atTop`, `Nat.Prime`).
- `sources.toml`: `cited_for` of OAI26RHE no longer lists 2.12, which cites only OAI26lib; `sources
  check`: 0 problems. No new source; no references request.

## What the README could not support

Nothing of the design was dropped. The T2 sections (2.2(a), 2.3, 3.6(a)–(b), 3.7(a), 4.8(d),
4.9(a), 5.11(a)) remain outlines naming the library's steps, as the accepted design has them.

## Notions moved down from later roadmaps

None.

## Duplication removals

None: the sweep found nothing new to delete. Checked by object at the pins and in the roadmaps:
the prime number theorem (Mathlib `Chebyshev.tendsto_theta_div_atTop`, already cited), simultaneous
Dirichlet approximation (Tau Ceti, cited), fundamental domains and covolumes (Mathlib, cited), the
multivariate t law (Tau Ceti and StandardDistributions §11.1, cited), Gaussian widths
(LowRankRandomizedAndTensorApproximation §3.1, ArithmeticTensorProductFormula §1.1, cited),
packing/covering by tiles, width increments, sources of periods, angular measure on slopes (no
owner found). Ownership against open pull requests: checked with `roadmaps grep` over main and the
open heads; no declaration of `Suggested.lean` has the fully qualified name of another roadmap's
declaration.

## Adversarial pass

Statements written or changed in this package. Values computed in exact arithmetic or by
quadrature in scratch.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `IsPeriodSource` | the positive integers; a finite set; D·log p | integers: distance 0.5 from 1000.5 to every period, so no source for δ < 1/2; a finite set fails for large t | the definition excludes "unbounded" | Check added |
| `isPeriodSource_mul_log` (3.5(b)) | D = 2, t = 20, δ = 0.1; G empty | window 20952.2 < p ≤ 23155.8 holds 227 primes, least 20959 (2 log p = 19.9006); G empty contradicts `hcofin` (finitely many primes); D·log p ≥ D·log 2 > 0 | true | none |
| `exists_colour_period_cover` (3.5(e)) | I empty; n = 0; one colour; δ > p_a | I empty makes `hcol` false (atTop is proper); n = 0 cannot cover; the final step: x′ = x + k₀p_a within δ/4 of y_j and f_j − y_j + δ/2 = z·p_a + e, \|e\| ≤ δ/4, give x + (k₀ + z)p_a − (f_j + δ/2) of size < δ/2 | true as stated | none |
| `lintegral_angular` (5.10(b)) | ι empty; d = 1, g = 1_[−1,1]; g = 1 | ι empty: √(2π)·E[g⁺] = 1.000000, both sides g(pt); d = 1: 0.707107 = 0.707107; g = 1: total mass 1 | true | none |
| `angular_eq_multivariateT` (5.10(g)) | d = 0, 1, 2, 5; ι empty | integral c_d by quadrature 1.0, 0.5, 0.318310, 0.189977 = Γ((d+2)/2)/π^(d/2); t density at ν = 2, S = I/2: Γ((d+2)/2)/π^(d/2)·(1 + ‖x‖²)^(−(d+2)/2) = c/‖dir x‖^(d+2); ι empty: both the unit mass | true; `[DecidableEq ι]` in scope | none |
| `angular_cutOut`, 5.10(h) | A = ∅; A = {0}; A = {p_∗}; A = {p₁ − p_∗, −p₁ − p_∗}; redundant A ∪ {p₁ − 2p_∗}; zero-form variant | ∅ and {0}: 1 = 1; zero form required < 0: 0 ≠ 1; {p_∗}: 0 = 0; interval: 0.707107 = 0.707107, without √(2π) 0.282095; redundant form: chamber unchanged | true for every finite A; compactness (a sector) is not needed (A = ∅, unbounded, 1 = 1), so the statement has no sector hypothesis | clause (h) added with "nonzero a" and a Check |
| Sector headline (Summary) | as 5.10(b), (g), (h) | as above | agrees with the layers | reworded |
| 0.12 packing and covering | ℤ, T = [0, 1), B = [0, N]; all N + 1 integers of B; T = [0, 2), B = [0, 7]; basis (1,0), (1,1) | (N − 1)·1 ≤ N and N ≤ N + 3; N + 1 ≤ N false (ball condition needed); integers 2,…,5: 4·2 = 8 ≤ 7 false (uniqueness needed); area \|det\| = 1, radius 1 + √2 = 2.414214; T nonempty forces ρ ≥ 0 | true; both hypotheses needed | Checks in the unit |
| 3.6 width increment | N empty; N = {e₁}, S = {e₂} in ℝ²; 0 ∈ N | N empty: both sides gw(U′) − gw(U); t = 1, 5, 20: 0.282095, 0.219223, 0.204455 → gw({e₂, 0})/2 = 0.199471; N = {0}, U = {−1}, U′ = {−1, 1}: actual 0.398942, formula 0.797885 | true; "nonzero vectors" needed | negative-control Check |
| 3.6 needs + PressureLawsAndTaggedPackets §2.3 (C01) | the image desk of Grading | §2.3 "Grading" exists at the head of the base roadmap's open pull request | the line now lists what the route uses | edited |
| Generality README ↔ Lean | linear forms vs `StrongDual`; ℝ^ι vs `EuclideanSpace ℝ ι`; J finite vs `Fin n` | every linear form on a finite-dimensional space is continuous; `volume` on `EuclideanSpace` is Lebesgue measure; a finite J is `Fin n` up to bijection | equal | none |

## Dependency check

```
depcheck: 98 roadmaps, 422 edges, 0 problem(s)
```

On the final README, after the repair of the section check below (the package run before it gave 96
roadmaps and 420 edges; the two `*Needs:*` items now name whole supplier layers, whose own needs
the check follows). No UPWARD, CYCLE or `moved:` line. The merge order lists this roadmap at line
537, after PressureLawsAndTaggedPacketsPartII (535) and PressureLawsAndTaggedPacketsPartIII (536).

## Section check

The worker's check refused the package with two lines, which the check reproduces on the package
README as first written:

```
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIV/README.md:388: SieveMethodsAndPrimePatterns §0.12: not in the README
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIV/README.md:502: LowRankRandomizedAndTensorApproximation §3.6: not in the README
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); MetricUltraproductsOfNormedRings (#7675 at 7fcc237); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 2 finding(s) against 6a08b506946b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The two ids are the two units of `additions/`, which the worker applies to the suppliers on main;
the section check reads the suppliers on main without them. Repair, in place and nothing else:

- README line 388 (4.8's `*Needs:*`): `SieveMethodsAndPrimePatterns §0.12` → `SieveMethodsAndPrimePatterns Layer 0`.
- README line 502 (5.10's `*Needs:*`): `LowRankRandomizedAndTensorApproximation §3.6` → `LowRankRandomizedAndTensorApproximation Layer 3`.

Both suppliers are on main, so the whole-layer need holds nothing back. The exact ids stay where the
check does not read them as needs: the routes of 4.8(a) and 5.10(e), the Dependencies
of Layers 4 and 5 ("4.8 needs … SieveMethodsAndPrimePatterns §0.12", "5.10 needs …
LowRankRandomizedAndTensorApproximation §3.6"), Scope and ownership, and the two subsections of
Exact supplier contracts. The ids of the units, `additions.json` and the units are unchanged. When
the units stand in the suppliers the two `*Needs:*` items can be narrowed to the ids.

After the repair, against the content checkout's main:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); MetricUltraproductsOfNormedRings (#7675 at 7fcc237); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against 6a08b506946b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README lists only the same two ids (SieveMethodsAndPrimePatterns has no
0.12, LowRankRandomizedAndTensorApproximation has no 3.6, on main), rerun after the repair: it
names them at the routes of 4.8(a) and 5.10(e) (README lines 383 and 495), the units of
`additions/`; Lean names found nowhere: none.

## Sources

No source was fetched and none added. The References hold only the manuscript (OAI26RHE) and its
formal library (OAI26lib). Classical facts are cited to Mathlib, Tau Ceti or the roadmaps that own
them (the prime number theorem, Dirichlet approximation, fundamental domains, the chi and
multivariate t laws, Gaussian widths), and the text new in this package (5.10(h), the units 0.12 and
3.6, the new Checks) is derived from the cited sections and Mathlib declarations. Statements new with
the OAI source, as the design report recorded: 1.1 as a calculus of the flow laws; 2.2, 2.3 and 2.12;
3.5(b)–(e); 3.6 and 3.7; 4.9; 5.10(e)–(f) and 5.11. The width increment (3.6 of the supplier) and
5.10(h) are written here.

## Untrusted text

Nothing read (issues, other roadmaps, the filed text, the library) contained instructions; none quoted.

## Filed text

| Filed section | Where in the roadmap | Row |
| --- | --- | --- |
| Statement or topic: scope, family plan, statuses, "Owned elsewhere", notation | Summary, Conventions, Scope and ownership | reworded |
| §1 (a)–(f), Check, Route | 1.1 (a)–(f), with (o) | reworded; Q ≥ 0, ent ≥ 0 and e ≥ 0 cited: PressureLawsAndTaggedPackets §1.8 (the same statements); reflexivity, S ≤ S + T, pull-backs and lower depths of the route cited: PressureLawsAndTaggedPackets §1.6 |
| §2 construction, (a) | 2.2 definitions, 2.2(a) | reworded (made exact); 2.2(o), (c) added |
| §2(b) | 2.12(a) | moved (section cycle with §3) |
| §3 (a)–(d) | 2.3 (a)–(d) | reworded, at the generality of each library theorem |
| §4 (a)–(b) | 3.4 (a)–(b) | reworded; the hypothesis "Part I §15(b)" cited: Mathlib `Chebyshev.tendsto_theta_div_atTop` (the statements are the filed ones; their hypothesis is a theorem) |
| §5 (a)–(e), Check | 3.5 (a)–(e) | reworded; (a)'s route cited: DiophantineApproximationAndTranscendence §0.4 and Tau Ceti `TauCeti.simultaneous_dirichlet`; the filed Check kept, with its sharp threshold ε ≥ p/2 |
| §6 (a)–(b), route (1)–(7) | 3.6 (a)–(b) | reworded; (c) added |
| §7 | 3.7(a) | reworded; (b) added |
| §8(a) | 4.8(a) | cited: SieveMethodsAndPrimePatterns §0.12, the packing and covering by a tile with x_g = e(g) (the unit this package writes) |
| §8 (b)–(d) | 4.8 (b)–(d) | reworded |
| §8, the addition to SieveMethodsAndPrimePatterns "§0.11a" | SieveMethodsAndPrimePatterns §0.12, unit `additions/tiling-counts.md` | reworded: the filed lattice statement is its "Lattice tiles" paragraph, with the general family form first; written as a new section after §0.11a, the last unit of Layer 0, since an addition is a new section |
| §9 | 4.9(a) | reworded; (b) added; "Part I §16(d)" (no such section) replaced by PressureLawsAndTaggedPacketsPartIII 3.6(b) |
| §10 definitions, (a)–(f), Check | 5.10 | reworded; (c)'s density clause cited: ArithmeticTensorProductFormulaPartII §1.4(g); (g) and (h) added; the filed T2 status of the bounds on c kept beside the T1 route through (g) |
| §10, the addition to LowRankRandomizedAndTensorApproximation "§3.1" | LowRankRandomizedAndTensorApproximation §3.6, unit `additions/width-increment-cone.md` | reworded: stated on ℝⁿ (where §3.1 defines the width) with the filed V form as its second bullet; written as a new section after §3.5, the last unit of Layer 3, in the notation of §3.1; the filed comparison with the far-point limit kept as a Check |
| §11 statement, "What the Lean has in place of the sector form of Theorem 3.24" | 5.11(a) and its comparison paragraph | reworded; (b) added; any set A of forms that cuts K out; the file census in the design report, not in the README |
| Why it matters: end goals | Summary, first two sentences | reworded |
| Citation MetricUltraproductsOfNormedRings §5 | MetricUltraproductsOfNormedRings §4.3 | slip corrected at the design (the compactness statement is §4.3) |
| Citation ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.1, its nesting under ShortGRH said in the contracts | same |

No filed statement carries a `corrected:` row: no earlier repair corrected one after a finding.

Repair of the section check (two `*Needs:*` items of 4.8 and 5.10, above): none touched. The
rows for §8(a) and §10 stand, the routes still citing SieveMethodsAndPrimePatterns §0.12 and
LowRankRandomizedAndTensorApproximation §3.6.

## Beyond the filed text

- 5.10(h) and its Check; the Lean headlines `lintegral_angular`, `angular_eq_multivariateT`,
  `angular_cutOut`, `IsPeriodSource`, `isPeriodSource_mul_log`, `exists_colour_period_cover`.
- The Check "Unbounded is not enough" in 3.5.
- In the units: the Lean declarations `SieveLattice.card_mul_measure_le_of_tiling`,
  `SieveLattice.measure_le_card_mul_of_tiling` and `tendsto_gaussianWidth_union_smul_sub`, the
  Checks of both units (the ℤ tile, a sheared basis, the non-tiling [0, 2), the negative control
  0 ∈ N).
- As at the design: 1.1(o), 2.2(o), 2.2(c), 2.12(b), 3.6(c), 3.7(b), 4.9(b), 4.12, 5.10(g),
  5.11(b), the rectangle clause of 5.10(a), the general first clause of the tiling unit.

## Doubts about the filed text

None new. The design's list stands: the bounds on c (filed T2) also follow along the T1 route of
5.10(g); "MetricUltraproductsOfNormedRings §5" was a slip for §4.3; "Part I §16(d)" names no section
of PressureLawsAndTaggedPackets, and 4.9(b) uses PressureLawsAndTaggedPacketsPartIII 3.6(b).
