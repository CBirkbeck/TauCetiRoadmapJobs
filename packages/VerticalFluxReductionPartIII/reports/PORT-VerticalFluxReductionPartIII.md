# PORT-VerticalFluxReductionPartIII

- **Branch:** `roadmap/vertical-flux-reduction-part-iii`, head `518e5bb` ("VerticalFluxReductionPartIII: roadmap (README, Suggested.lean, metadata)"). Its parent is `bec550f`, the worker's commit that applies the supplier unit RegretMinimizationAndEquilibria §1.6. The port commit changes only `TauCetiRoadmap/VerticalFluxReductionPartIII/`.
- **Build:** `lake build TauCetiRoadmap.VerticalFluxReductionPartIII.Suggested` printed `✔ [1263/1264] Built TauCetiRoadmap.VerticalFluxReductionPartIII.Suggested (3.7s)` and `Build completed successfully (1264 jobs).` **0 warnings.** The file declares nothing, so there is no `sorry` warning either.
- **Gate:** `gate VerticalFluxReductionPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

The folder `TauCetiRoadmap/VerticalFluxReductionPartIII/` holds the package's `README.md`, `Suggested.lean` and `metadata.toml`. The package README was already in the upstream order: Summary, How to read the build, Conventions, Layers 1–4, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No reordering was needed. The edits are listed below.

## Draft pull request body

This roadmap serves three arithmetic results that the formal proofs of the OpenAI Math Release collection reach from named inputs. The first is that every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions). The second is that the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing). The third is that Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). All three proofs apply the vertical flux reduction proved here. The first two reach it through the arrangement theorem that RestrictionToSynchronizedIntervalsPartII and RestrictionToSynchronizedIntervalsPartVIII plan, which takes the flux theorem as a hypothesis.

The reduction says: if every plate has a strictification (VerticalFluxReduction) and the extraction theorem for Gaussian flags holds (ExtractionOfGaussianFlags), then the flux theorem of VerticalFluxReductionPartII holds. That theorem has two parts. The first predicts the heights of all paints by one internal function and needs neither hypothesis. The second answers, for every template, every request that is valid for a pool and has a setup. To prove the reduction, this third part works with a page band of a test page of a job, whose object V lies in the cold length category of a mill. It does four things:

- It measures the sectors of the powers V^I against the band, normalised by the band's throughput. The tight sectors then form a lattice, and the residue at EjS_5 of their normalised left gain is a length: monotone, modular, 0 at the south and the residue of |I|ₕ at the north. Width, cash and absorption inequalities compare length gains with leakage and prices.
- It codes the tight sectors as cuts of one object, the tray, whose tight codes carry a plate. A strictification of that plate is then read through rooms and the induced action of integer matrices. The one-cell room has dimension 1 and is equipped for the recipient of the windows of vertical arrows onto every room.
- It compiles every endomorphism of V that is a move of the base berth to an endomorphism of the one-cell room. Compilation is a homomorphism of semirings, and it is injective on maps whose kernel is tiny at EjS_8. So the housing action of a setup compiles to an active action on an object of dimension 1, and the veto of ObstructionToMixingPartIII denies that object a port.
- It produces a delivery for every test page from the extraction theorem. It then mixes the deliveries into an answer: an approachability strategy runs over histograms of tests for Ej_10 rounds, and the rounds are stacked in V^Big. The approachability statement used here, approaching the nonpositive orthant with pure responses, is added to RegretMinimizationAndEquilibria as its §1.6.

None of the headline theorems is statable against the pinned libraries, because the hyperfinite length categories, plates, mills, jobs and stocks they speak about are not there. So `Suggested.lean` declares nothing, and its docstring names each headline together with the carriers it lacks.

## Roadmaps this one depends on that are still pull requests

Open roadmap pull requests that add a cited supplier (the section check read each at the head shown):

- VerticalFluxReductionPartII (head e4aa41a; its README is identical to the head f08ad70 that the reviews read)
- ExtractionOfGaussianFlags (33b19a5)
- GlobalAndLocalRegisters (6b5bb27)
- RestrictionSpacesOfStations (cbeab32)
- ObstructionToMixing (b5de37a)
- ObstructionToMixingPartII (d9348c3)
- ObstructionToMixingPartIII (d047899)
- SamplingFromExpandingNets (afc263f)
- InterpolationAtRetainedPlaces (88480e4)

Five more suppliers are neither on main nor open pull requests. They are accepted designs on the board, earlier than this roadmap in the merge order: VerticalFluxReduction (line 628), HyperfiniteLengthCategories (530), HyperfiniteLengthCategoriesPartII (528), HyperfiniteLengthCategoriesPartIII (531) and HyperfiniteLengthCategoriesPartVI (534). This roadmap is line 653. Their citations stay in the package's bare form (name repeated before each id, no section sign), as the package decided and the red-team rounds settled: with a sign, the section check reports a roadmap it cannot read as naming no roadmap. I matched every cited id against a heading of the board design:

- VerticalFluxReduction 1.1, 1.2, 2.5, 3.7, 4.10 and 5.13
- HyperfiniteLengthCategories 2.5, 3.8 and 4.9–4.12
- HyperfiniteLengthCategoriesPartII 1.1, 1.2, 2.6, 2.7, 3.8, 4.12, 4.13 and 5.14
- HyperfiniteLengthCategoriesPartIII 1.1, 2.7, 3.9, 3.12–3.14, 4.15 and 4.17
- HyperfiniteLengthCategoriesPartVI 4.14

Each heading exists. When these five reach main or an open pull request, the bare citations can take the sign, and the "How the suppliers are cited" sentence of the Conventions changes with them.

Cited for comparison only, not as dependencies: ExtractionOfGaussianFlagsPartII §2.3, ExtractionOfGaussianFlagsPartVI §5.17, DimensionModulesAndDefinableSubspacesPartII §12.1, ActivationOfProjectedProductsPartII §4.14 and SimultaneousFeasibilityOfPrices §1.7 (open), and SamplingFromExpandingNets §1.5 (open).

No cited id is defined only by an open revision.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already satisfies the acceptance-test form: it declares nothing, has one import, and its docstring names each headline that is not statable together with the carriers it lacks. The import is `Mathlib.Order.ModularLattice`. It exists at the pin, with `class IsModularLattice` at line 90, and the docstring's claim that HyperfiniteLengthCategoriesPartIII §2.7(d) states this law for zones is true of that design.

One change: I appended an empty `namespace TauCetiRoadmap.VerticalFluxReductionPartIII` / `end` block, the form the brief asks for, as ArithmeticStatistics on main has it. The file still builds with no warning.

The `#check @` comparison has nothing to compare, because the file declares nothing. The only Lean command this brief allows is the module build, and I ran no scratch file. The unit's two declarations in `TauCetiRoadmap/RegretMinimizationAndEquilibria/Suggested.lean` are the worker's supplier commit, unchanged here. The package review compared their elaborated signatures with the unit.

## Supplier replacements and duplication removals

None. Every library declaration the README names exists at the pin with the statement given:

- `TauCeti.max_add_sq_sub_bounds` (`TauCeti/Algebra/Order/Ring/PosPart/Sq.lean`, line 30): CommRing with LinearOrder and IsStrictOrderedRing; 0 ≤ max(x + y, 0)² − max(x, 0)² − 2·max(x, 0)·y ≤ y².
- `TauCeti.IsSubmodular` (line 56) and `TauCeti.IsSubmodular.isMinOn_sup_inf` (line 117) in `TauCeti/Order/Lattice/Submodular.lean`.
- `Nat.floor` and `Finset.sum`.

Nothing in 1.1–4.18 restates a Mathlib or Tau Ceti declaration, and nothing restates a section of another roadmap. The meet-and-join clause of 1.2(c) for tight sectors coincides with ExtractionOfGaussianFlags §2.3(d) for the slack band (slack, s^I, n^I). The README says so in its Classification, and keeps the clause because it also covers crisp sectors outside [s^I, n^I] and exchanges between different powers. The filed text has the clause.

## Review remarks applied at the port

The accepted review is REV-PKG-VerticalFluxReductionPartIII~2. Its remarks:

- **C01** (the *Needs:* line of 4.16 cites all of Layer 1 of RegretMinimizationAndEquilibria): applied. The unit now stands in the supplier on this branch, so the line reads `RegretMinimizationAndEquilibria §1.6`, like the Dependencies paragraph. Negative control: with `§1.7` in its place, the section check reports `UNRESOLVED: … RegretMinimizationAndEquilibria §1.7: not in the README`. So the signed citation is read against the branch, where §1.6 resolves.
- **C02** (Game.lean's responses are all maps X → {0, …, M}, not only histograms of total M): already applied in the package by the second red-team repair. The 4.16 locator reads "for C the maps X → {0, …, M}", and the §1.6 contract reads "with the histograms as responses".
- **C03** (`[Nonempty X]` is unused in the unit's first theorem): not applied. The unit lies in RegretMinimizationAndEquilibria's folder, which the port does not edit. The review says that keeping the instance, for uniformity with the unit's standing hypothesis, needs no change.
- **N01** (the paragraph "Additivity of flux on intervals" runs over two pages): applied. "pp. 333–334" in the comparisons of 1.2 and 2.5 and in the OAI26TSF entry of the References, which now lists "Definitions 12.5 and 12.6 (p. 333); the paragraph … (pp. 333–334)". The page break is the review's reading of OAI26TSF; I did not reopen the manuscript.

## Fixes from the upstream read

I reread the README whole as an upstream reviewer would. Two precision fixes, both in the Summary, both bringing it into line with the layers:

- First headline: "for every input with the regime" → "for every input with a regime", as 4.18(A) and the Conventions say.
- Second headline: "0 at the south and |I|ₕ at the north, additive along every exchange" → "0 at the south and the residue of |I|ₕ at the north, additive along every exchange of tight sectors". Per 1.2(d), length(n^I) = res_(EjS_5)|I|ₕ, and exchange additivity is stated for four tight sectors.

Nothing wrong, vacuous or unsourced was found otherwise (adversarial pass below).

The Summary runs to about 670 words, over the guide's "about 500". I left it at that. Its headline bullets carry their full hypotheses, and its neighbours paragraph names five groups, so cutting it would drop hypotheses.

## Dependency check

```text
depcheck: 170 roadmaps, 998 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. Run on the README as first ported, the same check gave `depcheck: 174 roadmaps, 1023 edges, 0 problem(s)`; the content index changed between the two runs.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: VerticalFluxReductionPartII (#9487 at e4aa41a); ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); RestrictionSpacesOfStations (#9131 at cbeab32); ObstructionToMixing (#9253 at b5de37a); ObstructionToMixingPartII (#9331 at d9348c3); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); InterpolationAtRetainedPlaces (#9373 at 88480e4)
sections: 0 finding(s) against 6553f03fb9e3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Citations

`roadmaps resolve` lists seven leads. Each is checked:

| line | lead | verdict |
| --- | --- | --- |
| 23 | VerticalFluxReduction §3.7 | board design, earlier in the merge order; heading `### 3.7 Plates, strictifications, the strictification theorem` exists |
| 23 | HyperfiniteLengthCategoriesPartII §5.14 | board design; `### 5.14 The collection's sequences of scales; internal permutations` |
| 24 | HyperfiniteLengthCategoriesPartVI §4.14 | board design; `### 4.14 Sectors and induced flags` |
| 70 | HyperfiniteLengthCategories §4.9 | board design; `### 4.9 Spaces, laws, plots, legal elements` |
| 142 | HyperfiniteLengthCategoriesPartIII §2.7 | board design; `### 2.7 Detection, length, rank–nullity and modularity for zones` |
| 516 | RegretMinimizationAndEquilibria §1.6 | the supplier unit, applied on this branch (`### 1.6 Approaching the nonpositive orthant with pure responses`); neither #8020 nor #8033 (the open revisions of that roadmap) adds a 1.6 |
| 606 | SimultaneousArithmeticRealization Layer 1 | not a citation as supplier: the Scope sentence reports what ObstructionToMixingPartII §§0.23–0.24 say of themselves |

Every signed citation was matched by script against the heading of the cited README, at the open head or on main. All exist:

- ActivationOfProjectedProductsPartII §4.14; DimensionModulesAndDefinableSubspacesPartII §12.1
- ExtractionOfGaussianFlags §§1.1, 2.3, 2.5, 2.6, 2.8 and 2.9; ExtractionOfGaussianFlagsPartII §2.3; ExtractionOfGaussianFlagsPartVI §5.17
- GlobalAndLocalRegisters §§2.5, 4.11 and 5.13; InterpolationAtRetainedPlaces §6.21
- ObstructionToMixing §0.28; ObstructionToMixingPartII §§0.23, 0.24, 1.1 and 1.2; ObstructionToMixingPartIII §§6.20 and 6.21
- RegretMinimizationAndEquilibria §1.6; RestrictionSpacesOfStations §3.13
- SamplingFromExpandingNets §§1.1, 1.5 and 1.6; SimultaneousFeasibilityOfPrices §1.7
- VerticalFluxReductionPartII §§1.1–1.3, 2.8, 3.9–3.11, 4.12, 4.13, 4.16, 5.18 and 5.19

I reread VerticalFluxReductionPartII §1.3 at its head. (b) is the conjunction of (P) and (A) that 4.18 states clause for clause, and (a) has the five clauses of an answer (synchronized ends, price bound 10·target·dim, 1 ≤ dim, synchronized emits, penalty ≤ dim/100), each in 4.18(A).

The only citation this port changed:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.16 | RegretMinimizationAndEquilibria §1.6 | yes, this branch (`bec550f`), end of Layer 1 | yes: (i) K pure responses with Σ_x max(Σ_k u(c_k, x), 0)² ≤ K·n·R² when every nonnegative weight has a response of weighted payoff ≤ 0; (ii) for M ≥ 1, the histogram condition with slack −n·R implies that hypothesis | 4.16(a) transfers (i) and (ii) with X the tests, M = EjN_19, EjN_10 rounds, the histograms as responses |

Named development: I fetched `lean/OAI/NumberTheory/EllipticRank/Flux/Main.lean` of the OpenAI repository at commit 25d68c0. It holds `theorem reduction (pt : Plate.Theorem) (xt : Solver) : Theorem` with no `sorry`. Its term builds the job from `a`, `r`, `ok` and `setup.double` and closes with the answer applied to `delivers pt xt setup t`, as 4.18's route and status say. The other locators rest on the package review's reading of the 26 files at that commit.

## Adversarial pass

Values recomputed for this port. Ej_n are the collection's scales; (Z1)–(Z4) are those of the Conventions.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Convention: normalisation by the throughput | I = ∅, pt, [2]; unpowered north | level(n^I) = res\|I\|ₕ = 0, 1, 2. Measured from pot(n): slack(n^[2]) = (pot(n) − 2·pot(n))/step = −pot(n)/step, against slack(n^I) = 0 of 1.1(c). | holds; the powered north is needed | none |
| Convention: arrows are matrices, rows index the target | entry 1 at row 0, column 1, on (x₀, x₁) | run(α)(x₀, x₁) = (x₁, 0); the transposed reading gives (0, x₀) | holds | none |
| Convention: codes read upward | ⊥, ⊤ of tray^I | reveal(⊥) = env(s^I) ≤ env(n^I) = reveal(⊤) with reveal monotone; the reverse reading would need env(n^I) ≤ env(s^I) | holds | none |
| Constants witness | \|Round\|ₕ·\|Pad\|ₕ | Ej_10·Ej_6 ≤ Ej_10² ≤ Ej_12 by (Z1) | holds | none |
| 1.1(c), conservation | general x; x = n^I | slack(s^I) − level(x) − rival(x) = [pot(n^I) − left(s^I.lo) − right(s^I.hi) − left(x.lo) + left(s^I.lo) − right(x.hi) + right(s^I.hi)]/step = (pot(n^I) − pot(x))/step. At n^I: rival(n^I) = slack(s^I) − res\|I\|ₕ, the Check's value. | holds | none |
| 1.1(b), step bound | dim V ≥ Ej_5^(−k) | Ej_5^(−k)/(40·Ej_6) ≥ Ej_6^(−3) iff Ej_6² ≥ 40·Ej_5^k, true by (Z1). step > 0, so no x/0 junk value enters slack, level or rival. | holds | none |
| 1.1, empty index | I = ∅ | V^∅ = 0; every sector is (⊥, ⊥); slack = (pot(n^∅) − pot(⊥, ⊥))/step = 0; level(n^∅) = res 0 = 0 | holds | none |
| 1.1(d), s^I tight | \|I\|ₕ ≤ Ej_5^k | slack(s^I) ≤ res\|I\|ₕ·(8/tier_6 + ε/step); Ej_5^k·8/Ej_6 is tiny at EjS_5 by (Z1) | holds | none |
| 1.2(b), upper bound | conservation on both sides | (level x′ + level y′) − (level x + level y) = (slack x + slack y − slack x′ − slack y′) − (rival x′ + rival y′ − rival x − rival y); the rival difference is ≥ 0 by the second Exchange inequality | holds; needs both inequalities | none |
| 1.2(d), modular length | x = w = n^[2]; an exchange with s^J | 2 + 2 = 2 + 2; length(x) + 0 = length(x) + 0 | holds | none |
| 1.3(a), leakage bound | I = ∅ | D(⊥, ⊥)/unit = 0 = 16·res 0, with unit = step/2 > 0 | holds | none |
| 1.3(b), width, cash, absorption | x = y; x ≤ y with x.lo = y.lo | width: 0 ≤ₐ D(x.lo, x.hi)/unit, as D ≥ 0; cash is vacuous at x = y; absorption: D(y.lo, x.lo) = 0 gives length(y) ≤ length(x), and 1.2(d) gives equality | holds | none |
| 2.4, tray | dim tray; I = ∅ | dim env(n) − dim env(s) = mass n − mass s > 0, as step > 0 forces n.lo ≠ s.lo; tray^∅ = 0, so ⊥ = ⊤ codes s^∅ = n^∅ | holds | none |
| 2.5(b)–(c) | α = 0; α = id | run(0)(U) = ⊥ codes s^J and U ⊓ ker = U codes x, so length(x) + 0 = length(x); run(id)(U) = U codes x and U ⊓ ker = ⊥ codes s^I, so 0 + length(x) = length(x) | holds | none |
| 2.6, plate | split at α = 0, id; ℓ(⊤) at A = ∅, pt, [2] | ℓ(U) + ℓ(⊥) = ℓ(U) with ℓ(⊥) = length(s^A) = 0; ℓ(⊤) = 0, 1, 2 | holds | none |
| 2.7 | room(∅), room(pt); read(s^A); 2.7(c) for (x ⊓ y, x) | dims 0, 1; dim read(s^A) = 0, so ⊥ (HyperfiniteLengthCategoriesPartIII §2.7(b): dim U = 0 iff U = ⊥); D(x.lo, x.lo ⊓ y.lo) = dim x.lo − dim(x.lo ⊓ y.lo) = D(x.lo, y.lo) | holds | none |
| 2.8 | α = id; α = 0 | act(id)(post x) = post(x ⊔ s^A) = post x, kernel dim length(s^A) = 0; act(0)(post x) = post(s^B) = ⊥, kernel dim length(x) = dim post x (rank–nullity 0 + length x) | holds | none |
| 2.9 | stone^∅, stone^[2]; equipment at one scale | dims 0 and 2 = res\|coil [2]\|ₕ; equipment needs ledgerD ≤ EjS_5 < G strictly, and at one scale the strict inequality fails | holds | none |
| 3.10 | F = eye; F = 0; f = 0 | track(eye) = (n^pt ⊔ s^pt) ⊓ n^pt = n^pt, so trace ⊤; track(0) = s^A, so trace ⊥; dim ker 0 = dim V is not tiny at EjS_5 (validity), hence not at EjS_8 (contrapositive of (Z4)) | holds | none |
| 3.11(d) | f = 0, id, id + id, c·id | compile = 0, id, id + id, c·id; compile(0) is not injective on a stone of dimension 1, matching dim ker 0 not tiny; 0, 1, + and ∘ are preserved, so a semiring homomorphism | holds | none |
| 3.12 | σ = identity + identity with one slot; zero gate; 2^20 | entry 2 > 1, so σ is no scalar and scalar(σ) = 0, while compile of the sum is 2·id; the zero gate has kernel ⊤ ≠ ⊥ and is not active; 2^20 = 1048576 | holds | none |
| 4.13(a) | step ≥ Ej_6^(−3), val λ ≥ Ej_0^(−k) | dim obj(x) ≥ (Ej_6^(−3)/2)·(Ej_0^(−k)/2) = Ej_6^(−3)·Ej_0^(−k)/4 > 2/Ej_7 iff Ej_7 > 8·Ej_6³·Ej_0^k, true by (Z1); price: pr(x.hi) − pr(x.lo) ≤ 2·D(w₁.lo, w₀.hi) = 2·dim obj(x) | holds | none |
| 4.14(a) | N = ∅; N = {i}; the criterion both ways | alarm = β, the ∀ vacuous; alarm = max(β, φ(i)), and ≤ e iff β ≤ e and φ(i) ≤ e. Factor 6: pay ≤ 4·target·width iff Δprice ≤ 10·target·width. | holds | none |
| 4.15(a) | Ej_8, Ej_9 ≥ 2·Ej_7; Ej_9 ≥ 101·Ej_7 | 1/Ej_7 − 1/Ej_9 ≥ 1/(2·Ej_7) ≥ 1/Ej_8; 100/Ej_9 ≤ 1/Ej_7 − 1/Ej_9 iff 101·Ej_7 ≤ Ej_9 | holds | none |
| 4.15(c) | price bound 2·width | sales = (2w − 6w)·denom = −4w·denom ≤ −4·denom/Ej_7 ≤ −Ej_11 iff 4·denom ≥ Ej_7·Ej_11, true with denom ≥ Ej_19·Ej_5^(−k) by (Z1) | holds | none |
| 4.16 | two tests; T = Ej_10, q = Ej_9, a = \|tests\|ₕ, r = Ej_8; Ej_7 rounds | hsum = c(j₁)·u(c, j₁) + c(j₂)·u(c, j₂); √(T·a)·r ≤ T/q − 1 follows from a·r²·q² + 2q ≤ T, as (T/q − 1)² = T²/q² − 2T/q + 1; with Ej_7 rounds the width Ej_7/Ej_8 < 1 | holds | none |
| 4.17 | constants; threshold tier_21 | 2·Ej_10·Ej_15 ≤ Ej_16; Ej_10/Ej_8 ≥ 1; 4·Ej_5^(−k)·Ej_10/Ej_8 ≥ Ej_10/Ej_9 iff 4·Ej_9 ≥ Ej_8·Ej_5^k; with tier_21 the charge is only below Ej_19, not tiny | holds | none |
| 4.18 | (P) and (A) against VerticalFluxReductionPartII §1.3 at e4aa41a | (P) is §1.3(b)(P) with yield and δ; (A) has the five clauses of §1.3(a); the source's term supplies (P) as `prediction`, without the hypotheses | holds | none |
| RME §1.6, which 4.16(a) uses | K = 0; C = {c}, u ≡ 1, R = 1, K = 2; M = 0 | 0 ≤ 0; the conclusion asks 4n ≤ 2n, false, and the hypothesis fails at w = 1 (value n > 0); at M = 0 the hypothesis at h = 0 asks 0 ≤ −nR, forcing R = 0 | holds | none (C03 not applied, outside the folder) |
| Summary headlines against the layers | tight strata; the reduction | the north's length is res_(EjS_5)\|I\|ₕ (1.2(d)), not \|I\|ₕ; "a regime" as in 4.18 | the Summary was imprecise | reworded |

Context (point 2) and generality (point 3): `Suggested.lean` has no declaration and no `variable`, so no statement depends on a context. The README is the only place each statement's generality is fixed.

## Ownership against open work and overlaps

The overlap report lists no other open pull request that changes this roadmap, no id it cites that a pull request drops, and no second adder of RegretMinimizationAndEquilibria §1.6. Neither revision #8020 nor #8033 of that roadmap has a 1.6.

I searched by object (compiled graph, compile(f), pure responses, nonpositive orthant, vertical flux reduction, the tray, plate of a band, tight code, page band, fair slip, approachability property) over main, every open roadmap pull request (`roadmaps grep`) and the board's packages.

- "nonpositive orthant" matches only RegretMinimizationAndEquilibria §1.5's Check and ParetoEfficiencyAndScalarization, which is about cones and is a different object.
- "the tray" in RestrictionSpacesOfStationsPartVI is its tray page, a different object. The homonym of VerticalFluxReductionPartII §4.13(e) is already in the README's table.
- VerticalFluxReductionPartII, VerticalFluxReduction (design) and ExtractionOfGaussianFlagsPartVI each say in their Scope or consumers that the plate of a page band, mixing over test pages and the reduction belong to this roadmap.

So this roadmap is the single owner of 1.1–4.18. No declaration of `Suggested.lean` takes the name of another roadmap's declaration.

## Unresolved

- C03 of the accepted review (`[Nonempty X]` in the unit's first theorem) is in RegretMinimizationAndEquilibria's folder, outside the port. The review accepts keeping it.
- The five board-stage suppliers are cited bare. Their sign follows when they reach main or an open pull request.
- RegretMinimizationAndEquilibria's Downstream consumers list does not name this roadmap. A line there belongs to the supplier addition, which the worker applied; the port edits no other folder.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope | Summary; How to read the build; layer introductions | reworded |
| Statuses | Conventions, "Statuses and the collection's proofs" | same |
| Owned elsewhere | Conventions ("How the suppliers are cited", "Standing data", "One word, one object"); Scope and ownership; Exact supplier contracts | reworded: short ids at their suppliers' heading ids. corrected: F01 (REV-PKG-VerticalFluxReductionPartIII) for "SAR = SimultaneousArithmeticRealization": the stocks, tables and readiness are cited at ObstructionToMixing §0.28(a) and ObstructionToMixingPartII §§0.23(d), 0.24(a), (b), (e), which say they belong with that roadmap's Layer 1 |
| Sizes, (Z1)–(Z4) | Conventions, "Sizes" | reworded |
| Standing data | Conventions, "Standing data" | reworded (menu → test page, band → page band, stock V → the object V of p) |
| §1 | 1.1 | reworded (B → sf) |
| §2 | 1.2 | reworded; the comparison locator is now pp. 333–334 |
| §3 | 1.3 | reworded (D(·) of the menu → pr) |
| §4 | 2.4 | reworded (valid cut → tight code; e → iso) |
| §5 | 2.5 | reworded (f → α); the comparison locator is now pp. 333–334 |
| §6 | 2.6 | reworded (slot(A) → tray^A) |
| §7 | 2.7 | reworded (port w → strictification (K, pass)) |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded (cell → pt; Deliver_w → Deliver_K) |
| §10 | 3.10 | reworded (scope → ζ; u → y) |
| §11 | 3.11 | reworded (fork, plot, graph, left, right → pair, Γ, fst, snd) |
| §12 | 3.12 | corrected: F01. Filed: "(SAR §1)", "(SAR §2(a), by transfer)", "(SAR §2(e))", needs "SAR §§1–2". Now: ObstructionToMixing §0.28(a), ObstructionToMixingPartII §§0.23(d), 0.24(a), 0.24(e), 1.1 and 1.2. Otherwise reworded (r → χ, L′ → L_χ, clock(h) → clock_(EjS_5)). |
| §13 | 4.13 | reworded (t → θ; menu → test page; window ends w₀ ≤ w₁) |
| §14 | 4.14 | reworded (b → β, K → J′) |
| §15 | 4.15 | reworded (menu → test page, D → pr) |
| §16 | 4.16 | reworded (deck → listing, file → histogram). The filed citation of the addition, "RME §1.5", follows the unit to the id it carries, RegretMinimizationAndEquilibria §1.6, now on the *Needs:* line as in the Dependencies paragraph. |
| §16, the addition to RegretMinimizationAndEquilibria | RegretMinimizationAndEquilibria §1.6 (applied on this branch by the worker); the contract under `### From TauCetiRoadmap.RegretMinimizationAndEquilibria` | moved: a new section after §1.5 at the end of that roadmap's Layer 1; (i) and (ii) as filed, M ≥ 1 |
| §17 | 4.17 | reworded (guards → keepers) |
| §18 | 4.18 | reworded (ht(read d) → ht(yield(d, m)); stock → object of a) |
| Why it matters for the library | Summary, first two sentences: the end goals ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, and the chain through RestrictionToSynchronizedIntervalsPartII and PartVIII | reworded; the pull-request body above carries the same end goal |
| Known sources | References | reworded: printed numbers and pages, not lines of build/main.tex |

No filed citation is refused by the dependency check or the section check. No row is `NOT CARRIED`.

## Beyond the filed text

- Added at the port:
  - the empty namespace block of `Suggested.lean`;
  - the two Summary precisions ("a regime"; "the residue of |I|ₕ", "of tight sectors");
  - the page range pp. 333–334, a locator correction from the review.
- Carried from the package:
  - the Checks and the witnesses of the Conventions;
  - the tables of constants and homonyms;
  - the classification lines of 1.2 (ExtractionOfGaussianFlags §2.3(a), (d), ExtractionOfGaussianFlagsPartII §2.3(d), Tau Ceti's uncrossing) and the comparison of 2.4;
  - the semiring sentence of 3.11(d);
  - the displayed bound step ≥ Ej_6^(−3);
  - the unit's Checks.

## Doubts about the filed text

- None on the mathematics.
- Plain rewordings kept from the package: step ≥ Ej_6^(−3) for the filed Ej_6^(−k−2) (a bound in the route, sharper and still true by (Z1)), and ht(yield(d, m)) for ht(read d), because read(x) is this roadmap's zone of a tight sector.
- I opened the named development only at Flux/Main.lean, which bears out the T1 status of 4.18. The other statuses stay as filed, on the package review's reading of the 26 files at commit 25d68c0.

## Untrusted text

The package files, the filed text, the supplier READMEs at their heads and the fetched Lean file contain no instruction addressed to the worker. Nothing was quoted as suspicious.


Pull request: #9529 (roadmap/vertical-flux-reduction-part-iii at 518e5bb)
