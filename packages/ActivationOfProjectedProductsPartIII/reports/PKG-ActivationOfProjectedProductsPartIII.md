# Report: PKG-ActivationOfProjectedProductsPartIII

Package of ActivationOfProjectedProductsPartIII from the accepted design (3 layers, 17 sections, 30 Checks). Files written: `packages/ActivationOfProjectedProductsPartIII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`), `additions.json` and three units under `additions/` (one with a `.lean`). `sources.toml` is unchanged; `design/plan.json` is unchanged.

## Headline theorems

| Headline | README | Lean | Status at the pins |
| --- | --- | --- | --- |
| The hydro theorem: the engine E_r of every representative of a nominal inner datum (every fin(v), v : K → ℂ_p, every field K and prime p) is a hydro engine | 3.16(a), (b) | none | not statable: scenes, frames and Λ (PressureLawsAndTaggedPackets §§1.1–1.2), configurations, signals, tapes, splits, engines, inner data and representatives (PressureLawsAndTaggedPacketsPartII §§1.2, 1.5, 2.6, 3.10), fleets, Wet and payoffs (ActivationOfProjectedProductsPartII §4.14(d)) are carriers of open roadmaps, not of Mathlib or Tau Ceti |
| The yield estimate | 3.14(f) | none | not statable: prices at a width, sector prices, devices, readers and bills (ArithmeticTensorProductFormulaPartII Layers 3, 5, 6) and fleets/Wet/payoffs |
| Averaging under two spins | 1.3(d) | `exists_le_of_two_spins` (with `IsBoundedAtDepth`, `Spin`, `Spin.Leads`, `Spin.IsPivotStep`, `Spin.IsStable`) | stated |
| The multinomial loss | 1.5(b) | `eventually_exp_neg_le_registerMult` (with `register`, `registerMult`) | stated |
| The storm estimate | 2.10(b) | `storm_estimate` (with `Route`, `Packs`, `bonus`, `Patch`, `Patch.win`, `geomRatio`, `iidMass`, `StormCondition`) | stated |

Both unstatable headlines are named in the module docstring with what they lack. Following note N01 of the design review, the Lean file states only these three theorems; the design's wider list (1.1(c), (d), 1.2(a), 1.3(c), 1.5(a), 2.6, 2.9, 2.11(a), 2.12(a)) stays in the README as targets.

## Elaboration

`lake env lean <abs>/packages/ActivationOfProjectedProductsPartIII/Suggested.lean`, run from the content checkout: exactly **3** warnings, all `declaration uses 'sorry'` (lines 101, 129, 205), no other message. The header (`module`, four `public import Mathlib.…` lines) is the `#min_imports` suggestion; the file elaborates with it.

Binder check: a scratch copy with `#check @name` for all 18 declarations was elaborated once. Every elaborated type carries the binders of its README statement (`IsNonarchimedean ⇑v` in both Layer 1 theorems, `CharZero K` in the loss, `Fintype`/`DecidableEq ι` in the spins, `0 ≤ A i` and `StormCondition` in the storm). Nothing changed after the check.

Supplier Lean: QueueingNetworksAndReversibility's `Suggested.lean` with `additions/geometric-exchanges-and-sweeps.lean` appended (as `apply_package` writes it) elaborates with 14 `sorry` warnings (13 old, the new one at line 410) and no other message.

## Supplier additions

Every `gaps` entry of the plan is written as a unit; no entry turned out to be stated already, so the plan is unchanged.

| Slug | Supplier, layer | Id | Title | Lean |
| --- | --- | --- | --- | --- |
| weighted-max-norm-distance-attainment | PadicFunctionalAnalysis, Layer 1: Bounded operators and finite modules | 1.5 | Distances for weighted max-norms | none (the supplier's `Suggested.lean` signs Layers 4–5 headlines only) |
| weighted-determinant-bound | CompactOperators, Layer 1: Fredholm determinants | 1.8 | Determinant bounds with weights | none (its row and column bound in §1.1 is unsigned; the file states headlines) |
| geometric-exchanges-and-sweeps | QueueingNetworksAndReversibility, Layer 3: uniformized time and output theorems | 3.5 | Exchanges of geometric variables and stationary sweeps | `geometricExchange`, `geometricExchange_involutive_map_pi` (every section of that roadmap names its declaration) |

- **Ids.** The design expected PadicFunctionalAnalysis §1.6, after the §1.5 that ArithmeticTensorProductFormulaPartIII's open pull request adds. The worker's rule takes the next free id on main, where Layer 1 ends at §1.4, so the unit carries §1.5 and the README cites §1.5. **Two adders of one id: ArithmeticTensorProductFormulaPartIII (its board package and pull request) also adds PadicFunctionalAnalysis §1.5 (descent of max-norm distances); the second to merge renumbers its addition and its citations.** `roadmaps resolve` already reads `PadicFunctionalAnalysis §1.5` against that pull request's head. CompactOperators §1.8 and QueueingNetworksAndReversibility §3.5 are free; no open pull request changes either roadmap and no board package adds to them.
- **Checks of the units** (worker python, `-I`): `additions.package_problems` → 0; `apply_package` → `[]`; `supplier_addition` → `[]` for all three suppliers; `lean_addition_problems` and `lean_gate_problems` → `[]` for QueueingNetworksAndReversibility.
- **Sources in the units.** The QueueingNetworksAndReversibility unit cites Seppäläinen's notes (Lemma 2.3, p. 11; (2.19)–(2.21), pp. 10–11), the locators this README gives, with author and title written out, because a package unit cannot add a line to the supplier's References. The other two units cite no source: their routes are complete from Mathlib.
- **Comparison carried from the filed text.** The filed §3 says the weighted statement over F ⊇ K contains, for c ≡ 1, ArithmeticTensorProductFormulaPartIII's descent of max-norm distances. The unit states that special case as mathematics (the max-norm distance from a K-rational vector to a K-rational span does not drop over F) and does not name the other pull request's section, which main does not have.

## What the README could not support; departures recorded

- **Needs lines for the three added sections.** `gate --sections` reads the suppliers on main and applies no addition: exact ids on the Needs lines of 1.3 and 2.8 gave `UNRESOLVED: … CompactOperators §1.8: not in the README` (also PadicFunctionalAnalysis §1.5, QueueingNetworksAndReversibility §3.5). Those two Needs lines therefore cite `<Supplier> Layer N (<layer title>: its last section, on …)`. The exact ids stand in the routes, the Dependencies paragraphs, Scope and the supplier contracts (which `package_problems` requires), and the full gate on a clone with the units applied passes.
- **ActivationOfProjectedProductsPartII §4.14(d)** (review C01). That roadmap's design was reviewed `needs_changes` (REV-DESIGN-ActivationOfProjectedProductsPartII, F01 P1); it is not in the merge order and has no content pull request. As the review asked, the citation stays in the sentence after the Needs lines of 2.7, 2.11, 2.12, 3.14 and 3.15 and in the Dependencies paragraphs. **The maintainer should add `ActivationOfProjectedProductsPartII §4.14(d)` to those five Needs lines once that roadmap is in the merge order, and place this roadmap after it.**
- **Notions moved down from later roadmaps:** none.

## Review notes applied

| Note | What was done |
| --- | --- |
| C01 (Part II on Needs lines) | kept as the review says, until Part II is in the merge order (above) |
| C02 (scene with modular prices) | Downstream consumers now cites ArithmeticTensorProductFormulaPartX §2.5 (read at its head: "Scenes with modular prices"); depcheck shows no UPWARD for it |
| C03 (which ultrafilter) | 3.16, The board: E_r is the limit along the ultrafilter that takes, for most levels of an ultrafilter on ℕ finer than n → ∞, most states of r; the library fixes one; (a) holds for every choice. Checked in OAI26lib RC/Aero/Spin.lean (`spin` binds `Ultrafilter.of atTop`; `eventually_spin`, `fare_eq`, `fare_le`, `fare_charge` use only `Ultrafilter.of_le`) |
| N01 (Lean list) | Formal statements bullet and `Suggested.lean` reduced to the three headlines |
| N02 (3.17 Needs) | `*Needs:* nothing beyond the libraries.`, with a separate sentence naming the sections it compares; Dependencies updated |
| N03 (2.12(a) routes) | a sentence after the Needs line: the StochasticOrders sections serve only the second route |

## Duplication sweep and removals

- **Removed and cited:** the definition of a stock in 3.13 (coin(0) ≤ x, x + x ≤ x) is now "the class of a stock device of ArithmeticTensorProductFormulaPartII §6.2 (pure(1) ≤ D, D·D ≤ D)", listed in Scope.
- **Moved, not removed:** the full statements of the three planned sections left the supplier contracts (they are the units under `additions/`); each contract now states what is used. The "Compared only" subsection of the contracts moved into Scope's boundaries (GroebnerGeometry §1.9, KPZUniversalityClassDictionary §3.2, SubspaceTheorem §9.2).
- **Cited instead of rederived:** Tau Ceti `Matrix.abv_det_eq_one_of_mul_eq_one` in the route of 1.3(b) (details below the ownership greps).
- **Searched, nothing else to remove:** pinned Tau Ceti (grep for last passage, corner growth, Burke, `geometricMeasure` users, determinant bounds in `LinearAlgebra/Matrix/AbsoluteValue.lean`, `Analysis/Matrix/DeterminantBound.lean` (archimedean factorial forms) and `Analysis/Normed/Operator/Nonarchimedean/FredholmDet.lean`, `Finsupp.weight`, `Nat.multinomial`); pinned Mathlib (`Matrix.det_le` in `LinearAlgebra/Matrix/AbsoluteValue.lean` is the archimedean bound n!·xⁿ, not the weighted ultrametric one; `ProbabilityTheory.geometricMeasure` has no exchange lemma). Roadmaps on main and open heads: see the ownership greps below. Objects the Conventions recall (chunks, frames, configurations, prices, assets) are cited, not restated.
- **Ownership against open work:** checked against the 111 open roadmap pull requests listed for this job and the board packages (all `additions.json`). Owners cited: PressureLawsAndTaggedPacketsPartII (engines, inner data, assets, E_r), PressureLawsAndTaggedPacketsPartIII (windows, row names), ArithmeticTensorProductFormulaPartII (prices, devices, stocks, thermal values), PressureLawsAndTaggedPackets (frames, Λ). The Lean names of `Suggested.lean` are in the namespace `TauCetiRoadmap.ActivationOfProjectedProductsPartIII` and copy no fully qualified name of another roadmap.

Ownership greps (`roadmaps grep -i --readme-only`, main and the open heads; this roadmap's family filtered out), by object:

| Pattern | Hits | Verdict |
| --- | --- | --- |
| `weighted max-norm` | none | PadicFunctionalAnalysis §1.5 is new |
| `last[- ]passage` | KPZUniversalityClassDictionary §3.2 (Brownian last passage values) | compared only (Scope) |
| `corner growth\|Burke property` | none | QueueingNetworksAndReversibility §3.5 is new |
| `geometric variables` | FactorizationStatisticsOfRandomPolynomials, PopulationDynamics (laws of multiplicities and of segregating sites) | other objects |
| `ultrametric … determinant` | ArithmeticTensorPrices 11.2 (uses "the Tau Ceti ultrametric determinant bound"), LocallyAnalyticDistributions (column bound, supplied by CompactOperators), RestrictedPowerSeries, ExponentialSumsAndCircleMethodPartII, DiophantineApproximationAndTranscendence | the row and column forms only; the weighted form is stated nowhere. Led to the Tau Ceti citation below |
| `weak composition` | CertifiedModularFunctionComputation, MatricesOverFiniteFields, ModularSchurWeyl (counts and flags) | other uses; the count is Mathlib's |
| `weight-initial\|initial form` | BernsteinKushnirenkoRootCounts §2.1 (initial forms along branches), AdicSpacesPartIV, GroebnerGeometry §1.9 | 1.1 is the coefficient-1 single-monomial form over any commutative semiring; compared with GroebnerGeometry §1.9 only |
| `is a stock` | none outside ArithmeticTensorProductFormulaPartII | cited |

**Tau Ceti citation added (duplication by object).** Pinned Tau Ceti `TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean` has, for a nonarchimedean absolute value on a commutative ring, the row and column Hadamard bounds `Matrix.abv_det_le_prod_of_le`, `Matrix.abv_det_le_prod_of_le'`, `Matrix.abv_det_le_one_of_isNonarchimedean` and `Matrix.abv_det_eq_one_of_mul_eq_one` (A·B = 1 with integral entries gives |det A| = 1), all checked with `#check` at the pin. The route of 1.3(b) used |det A| = 1, rederived from the determinant bound; it now cites `Matrix.abv_det_eq_one_of_mul_eq_one` on its Needs line and under a new `### From Tau Ceti` contract, and Scope lists the three bounds as already in the library. The weighted bound itself (‖M_ij‖ ≤ a_i·b_j) is not in Tau Ceti or Mathlib and cannot be derived from the row form over a ring whose value group misses the a_i; CompactOperators §1.8 stays and names the two Tau Ceti forms as its absolute-value cases.

## Adversarial pass

Statements written or changed at this stage, with values computed (scratch `tools/adv.py`, exact rationals where possible).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| PadicFunctionalAnalysis §1.5, K-attainment | ℚ trivial, line x₀ + x₁ = 1, c = (1, 2); ι empty; a one-point subspace | norms 1, 2, 2 (a = 1/2, 3); min 1 at (1, 0); K^∅ = {0} attains | true | none |
| §1.5, descent to K | ℝ ⊇ ℚ usual, c = (1, √2) | max(\|x₀\|, √2\|1 − x₀\|) least at x₀ = 2 − √2 = 0.585786 (grid min 0.58579), irrational | ultrametric needed (also for the K-statement over ℚ with the usual value) | Check kept |
| §1.5, elimination step | general | c_i\|x_i − λ(y_i − z_i)\| ≤ max(c_i\|x_i\|, \|λ\|·‖y − z‖_c) = max(‖x‖_c, c_k\|x_k\|) = ‖x‖_c, using \|λ\|·\|y_k − z_k\| = \|x_k\| | true | none |
| CompactOperators §1.8 | ℚ_p, [[1, 1], [p, 2p]], a = (1, 1/p), b = (1, 1), p = 2, 3, 5 | hypothesis holds (\|4\|₂ = 1/4 ≤ 1/2); \|det\| = 1/2, 1/3, 1/5 = bound | attained | none |
| §1.8, hypotheses | ℝ, [[1, 1], [−1, 1]], a = b = 1; empty matrix; a normed ring with ‖1‖ > 1 | det 2 > 1; det 1 = ‖1‖ = empty product; the empty matrix would break it | ultrametric and ‖1‖ = 1 needed | none |
| §1.8, minor form | σ = 1/2, w = (0, 1), w′ = (0, 0), N = diag(1, 2) over ℚ₂ | hypothesis holds; \|det N\|₂ = 1/2 = σ^(Σ(w − w′)) | attained | none |
| QueueingNetworksAndReversibility §3.5, exchange | ρ = (1/2, 1/2, 1/4), (2, 0, 1); ρ = (1/2, 1/2, 1/2); box {0..6}³ with ρ = (1/3, 3/5, 1/5) | (2, 0, 1) ↦ (3, 1, 0) ↦ (2, 0, 1); masses 3/256 = 3/256; 1/64 ≠ 1/128; 0 failures of involution or mass in 343 states | rate condition needed | none |
| §3.5, degenerate rates | ρ_i = ρ_k = 0 | positive-mass states have z_i = z_k = 0 and are fixed; null states go to null states (z_i + z_k kept) | true | Check added |
| §3.5, heights | l = m = 1, all z ∈ {0..3}³, both sweeps | rain L(1, 1) = P − z(v) + min(z(v), z(b)) = min(L(0, 0), L(0, 1) + z(b)); drain L(1, 1) = P − max(z(v), z(h)) − z(b) | true in all 64 cases | none |
| §3.5 Lean: `geometricExchange_involutive_map_pi` | success probabilities p = 1 − ρ; p i = 0 | with p i = 0 (Mathlib's convention geometricMeasure 0 = dirac 0) and 1 − p k = 1 − p j, the image's i-coordinate is z_k, not 0 | hypothesis `p l ≠ 0` needed | kept |
| `exists_le_of_two_spins` (1.3(d)) | ι = {o}; ι = {0, 1} with A = [[1, 1], [0, 1]] (design Check) | ι = {o}: \|B_t(o, o)\| ≤ 1 forces e ≥ 0, r = p works; two-point: steps computed in the README Check | true; context: `IsNonarchimedean v` in the signature | none |
| `eventually_exp_neg_le_registerMult` (1.5(b)) | I empty; k = 0; 𝔽_p(T); archimedean value on ℚ | I empty: D = 0, mult = 1, w(1) = 1 = exp(0); k = 0: w trivial, mult ≠ 0 in char 0; 𝔽_p(T), D = p, m = (1, p − 1): mult = p = 0; ℚ usual: w(n) = n^(k/t) ≥ 1 | true; char 0 needed; the nonarchimedean hypothesis is not needed for truth (Doubts) | none |
| `storm_estimate` (2.10(b)) | q = 1/10, a = 10, b = 1; instance l = 100, m = 1100, n = 1 | C = 11, D = 11/13, U = 120, ρ(C)ρ(b) = ρ(D), ρ(C)ρ(U) = ρ(a); at q = 1/10 the bound is −l·n·a ≤ p; the condition is satisfiable | true, not vacuous | none |
| 3.13 stock (now cited) | the asset form | coin(0) = [pure(1)], x + x = [D·D]; ≤ on classes is ≤ on devices | equivalent to ArithmeticTensorProductFormulaPartII §6.2 | cited |
| 3.16 ultrafilter clause (C03) | library `spin`, `eventually_spin` | the only property of `Ultrafilter.of atTop` used is `Ultrafilter.of_le` | (a) for every choice | clause added |
| 1.3 Needs, 2.8 Needs (layer form) | gate --sections | exact ids: 3 UNRESOLVED; layer form: 0 | — | layer form |
| 1.3(b) route, \|det A\| = 1 | A = [[1, 1], [0, 1]], B = A⁻¹ (design Check); Tau Ceti `Matrix.abv_det_eq_one_of_mul_eq_one` | det A = 1; the Tau Ceti hypotheses (nonarchimedean, A·B = 1, entries ≤ 1) are the spin's axioms, and K is nontrivial as a field | the route closes as before: \|det C\| = 1 ≤ exp(Σp − Σq) and 1 = \|det C⁻¹\| ≤ exp(Σq − Σp) | cites Tau Ceti |

## Dependency check

```
$ tauceti-roadmap … gate --depcheck packages/ActivationOfProjectedProductsPartIII/README.md --name ActivationOfProjectedProductsPartIII --order merge-order/ORDER.txt --movable --content <content>
depcheck: 110 roadmaps, 505 edges, 0 problem(s)
```

(The counts drift between runs as the open-head index refreshes; an earlier run of the same README gave 109 roadmaps, 501 edges, 0 problems.)

No UPWARD, CYCLE or `moved:` line. The roadmap is at line 537 of the merge order, after PressureLawsAndTaggedPacketsPartIII (536).

## Section check

```
$ tauceti-roadmap … gate --sections packages/ActivationOfProjectedProductsPartIII/README.md --name ActivationOfProjectedProductsPartIII --content <content>
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Full gate (scratch clone of content at 5006ff2, units applied with `apply_package`)

```
gate ActivationOfProjectedProductsPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

`sources check` on `sources.toml`: 0 problems. `roadmaps resolve` lists ActivationOfProjectedProductsPartII §4.14 (board design only), CompactOperators §1.8 and QueueingNetworksAndReversibility §3.5 (the units of this package); no Lean name found nowhere.

## Supplier citations checked at their heads

Read today: PressureLawsAndTaggedPackets (#7656) §§1.1 (scenes, frames, cells, cut with c ≠ 0 when 0 ∈ U, bands 0 < a < b), 1.2 (Λ, mass, Λ({⟨x, ·⟩ > c}) = 1/c), 2.1 (WAPI); PressureLawsAndTaggedPacketsPartII (#8410) §§1.1, 1.2, 1.5, 2.6, 3.10 (inner data, fin(v), price of a state, assets, ledgers, statement (a) existence of E_r over any R at v); PressureLawsAndTaggedPacketsPartIII (#8415) §1.2(a) (windows), §1.3 (row names); ArithmeticTensorProductFormulaPartII (#7877) §3.2(b), §5.1, §5.2(d) (degeneration), §5.3(e) (products), §6.1, §6.2 (≤, ≡, stocks), §6.3(a) (finite sums), (c), (d), §6.7; ArithmeticTensorProductFormulaPartX (#8408) §2.5; StochasticOrders §§2.1, 2.3 on main. Each exists and states what is used. CompactOperators, QueueingNetworksAndReversibility and StochasticOrders are unchanged between the pinned content checkout and main at cd6d21a; PadicFunctionalAnalysis on main still ends at §1.4.

## Sources

No source added; `sources.toml` unchanged (OAI26TSF, OAI26lib, Sep09, all certified). No `needs-references.toml`: every cited text was read legally. Read for this package: OAI26lib RC/Aero/Chipped.lean (`engine`, `engine_empty`), RC/Aero/Spin.lean (`spin`, `fare`), EllipticRank/Apex/Burn/Hot.lean (`hydro`, line 82); Sep09 Lemma 2.3 (printed p. 11; Sep09 line 555) and (2.19)–(2.21) (Sep09 lines 530–551). Classical facts keep their Mathlib citations (stars and bars, multinomial theorem, Legendre's formula, the geometric law, Bernoulli); the geometric exchange and the last-passage recursion keep Sep09. New with the source collection, as far as this package sees: the pivot-step averaging (1.3–1.4), route determinants and fuels (2.7), the storm estimate (2.10), the survey (2.12) and Layer 3; the three supplier units are elementary, with complete routes.

## Filed text

| Filed section | Here | Row |
| --- | --- | --- |
| Scope, statuses, Owned elsewhere, Notation | Summary, Conventions, Scope and ownership | reworded; family § numbers follow the suppliers' numbering (PressureLawsAndTaggedPacketsPartII §§1, 2, 5, 6, 10 → §§1.1, 1.2, 1.5, 2.6, 3.10; PressureLawsAndTaggedPacketsPartIII §2(a) → §1.2(a); PressureLawsAndTaggedPackets §1(a) → §§1.1–1.2, §4 → §2.1; ArithmeticTensorProductFormulaPartII §§3(b), 5, 6 → §3.2(b), §§5.1–5.4, §§6.1–6.3; ArithmeticTensorProductFormulaPartX §5 → §2.5; Part II §14(d) → ActivationOfProjectedProductsPartII §4.14(d), its design's numbering) |
| §1 | 1.1(a)–(c) | same |
| §2 | 1.2 | same |
| §3 | 1.3 | reworded ("step" is "pivot step"); its two filed additions are moved to new sections at the ends of their layers, PadicFunctionalAnalysis §1.5 (filed as an addition to its §1.3) and CompactOperators §1.8 (filed as an addition to its §1.1), statements as filed, with the comparisons to CompactOperators §§1.1, 4.4 and SubspaceTheorem §9.2 and the c ≡ 1 descent kept |
| §4 | 1.4 | same |
| §5 | 1.5 | same |
| §6 | 2.6 | same |
| §7 | 2.7 | same; Part II §14(d) cited in prose and Dependencies only, as the section check refuses that supplier on Needs lines while it has no content pull request (recorded as a supplier gap would be: the maintainer adds it to the Needs line once Part II is in the merge order) |
| §8 | 2.8 | same; its filed addition is moved to QueueingNetworksAndReversibility §3.5 (clauses (i)–(iv) as filed: (i)–(ii) as the statement with its Lean declaration, (iii) sweeps, (iv) heights), with the Lindley sentence |
| §9 | 2.9 | same |
| §10 | 2.10 | reworded: Wet(l, m, n, a, b, q) is the storm condition |
| §11 | 2.11 | same; Part II §14(d) as for §7 |
| §12 | 2.12 | same; StochasticOrders §§2.1, 2.3 kept on the Needs line, with a sentence that they serve the second route |
| §13 | 3.13 | reworded (scene(p, b) → gbill(p, b), bank → bundle asset, payoff of a trial → its value; filed "§6(c)" for ≤, ≡ → ArithmeticTensorProductFormulaPartII §6.2); the stock of assets is cited: ArithmeticTensorProductFormulaPartII §6.2 |
| §14 | 3.14 | reworded: shift(β, s, η) written β + η·1_s |
| §15 | 3.15 | same |
| §16 | 3.16(a) | same (both forms), with the board recalled and one clause on the ultrafilter of the levels (review C03) |
| §17 | 3.17 | reworded: printed pages for build/main.tex lines; Needs "nothing beyond the libraries" (review N02) |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References, sources.toml | same |

## Beyond the filed text

- 1.1(d) (any linearly ordered cancellative commutative monoid) and 3.16(b) (existence form), from the design.
- The Checks of every section, the witnesses of the Conventions, and the Checks of the three units (one added in QueueingNetworksAndReversibility §3.5: ρ_i = ρ_k = 0).
- The comparisons of 1.1 with `MonomialOrder.degree_mul` and GroebnerGeometry §1.9; Sep09 for the exchange and the last-passage recursion.
- The Lean declarations: the three headlines with their definitions, and `geometricExchange`, `geometricExchange_involutive_map_pi` in QueueingNetworksAndReversibility.
- The sentence that 3.13(f) belongs to ArithmeticTensorProductFormulaPartII Layer 5; Downstream consumers.
- The citation of Tau Ceti `Matrix.abv_det_eq_one_of_mul_eq_one` in the route of 1.3(b), and the pointer in CompactOperators §1.8 to Tau Ceti's row and column forms.

## Doubts about the filed text

1. **E_r as an object.** PressureLawsAndTaggedPacketsPartII §3.10(a) states that an engine E_r exists and gives its construction (the board limit) in its route. 3.16(a) carries the filed statement about the constructed engine, recalls the construction, and now says that it holds for every choice of the ultrafilter on the levels (checked in the library); 3.16(b) rests only on what §3.10(a) states.
2. **QueueingNetworksAndReversibility's scope** leaves out "the duality between queues and random walks (Lindley's recursion …)". The unit's height recursion is a last-passage recursion, not Lindley's, and the unit says so; the placement is the filer's.
3. **T2 statuses** (3.13, 3.14, 3.16) rest on library files not all read; statements and statuses stay as filed.
4. **The storm at q = 1/10** has factor 1 − 20q = −1, so 2.10(b) has content only for q < 1/20; its use in 2.11(b) is at q ≤ 1/100.
5. **1.5(b) without the nonarchimedean hypothesis.** The loss bound also holds for an archimedean absolute value on a field of characteristic 0: restricted to ℚ it is a power n ↦ n^α of the usual one, so w(n) ≥ 1 for every integer n ≥ 1 and w(mult(m)) ≥ 1. The hypothesis stays, as filed: the route uses it and the consumer 3.16 applies it to the norm of L, which is nonarchimedean.

## Suspicious text

None. The filed text, the design, the review and the supplier READMEs contain no instruction addressed to an agent.
