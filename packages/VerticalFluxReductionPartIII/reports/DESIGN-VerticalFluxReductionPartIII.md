# Report: DESIGN-VerticalFluxReductionPartIII

Deliverables: `packages/VerticalFluxReductionPartIII/design/README.md`, `packages/VerticalFluxReductionPartIII/design/plan.json`, `packages/VerticalFluxReductionPartIII/sources.toml` (cited_for moved to the README ids). `validate_plan` returns `[]`; `design_summary`: 4 layers, 18 targets, 45 tests, 1 gap (1 for suppliers). `sources check`: 0 problems. No `needs-references.toml` is written.

## What the design covers

- **Shape.** The eighteen filed sections keep their numbers as minor ids in four layers: Layer 1 (1.1–1.3) near-maximal sectors of a band and their length; Layer 2 (2.4–2.9) the plate of a band and its strictifications; Layer 3 (3.10–3.12) compiling endomorphisms of the stock; Layer 4 (4.13–4.18) deliveries, mixing over menus and the reduction. This is the family's convention (VerticalFluxReduction does the same), and the citers (Parts I and II, RestrictionToSynchronizedIntervals II and VIII) cite §n, which is k.n here. Every clause letter is kept.
- **Headline.** 4.18, the vertical flux reduction, as filed: an implication whose two hypotheses are the strictification theorem (VerticalFluxReduction §3.7(c)) and the extraction theorem (ExtractionOfGaussianFlags §2.8), with conclusion the flux theorem of VerticalFluxReductionPartII §1.3(b). (P) is cited from VerticalFluxReductionPartII §2.8 and uses neither hypothesis.
- **Statuses.** Every section T1, proved in the collection's Lean development, as filed. I read all 26 files of `ER/Flux` that the filing names, at commit 25d68c0, through the sources service (15 of them were not in the cache; fetched without the manifest, under the one key OAI26lib). None contains `sorry`, `admit` or `axiom` (counted per file). The filed line locators match the declarations, with extraction line = file line + 4 (spot-checked in Unwrap: roof :29, sill :32, reveal :47, Codes :96; Meet: release_mono :26, codes_meet :42, valid_meet :57; and the Stratum, StratumOps, Width, Pass, Vertical, Track, Trace, Fork, Compile, Law, Action, Delivery, Delivers, Alarm, Slip, Reel, Trial, Yield, Sessions, Game, Answer and Main declarations named at each section). The README cites them by file and declaration, never by line.
- **Notation.** The C7 clashes of the triage are resolved by the table in the Conventions: a strictification (K, pass) for "port"; tight code for "valid cut"; tray^A for slot(A); pt for cell; pair(F, H), pair(eye, eye∘f), Γ(f) for fork, plot, graph; fst, snd for left, right; mprice for the menu's D; ζ for scope; listing and histogram for §16's deck and file; y for the guarded sector; ω = (w₀, w₁) for windows; χ and L_χ for a motion; θ for templates; β for the floor of alarm; iso for the isomorphisms of powers; J′ for §14(c)'s K; α, β, γ for arrows of integer wires.
- **Suppliers and citation form.** Content pull requests (signed on Needs lines): ExtractionOfGaussianFlags (#9330), RestrictionSpacesOfStations (#9131), InterpolationAtRetainedPlaces (#9373), ObstructionToMixingPartII (#9331), ObstructionToMixingPartIII (#9311), GlobalAndLocalRegisters (#9167), SamplingFromExpandingNets (#9158); RegretMinimizationAndEquilibria is on main. Board-only suppliers (named pointer on Needs lines, signed per section in each layer's Dependencies, Conventions bullet "Needs lines and Dependencies"): VerticalFluxReduction (package, ORDER line 627), HyperfiniteLengthCategories and its Parts II, III, VI (accepted designs, ORDER 527–533), VerticalFluxReductionPartII (triage only, no ORDER line), SimultaneousArithmeticRealization (three submitted designs with the same ids, no ORDER line). This is the form of VerticalFluxReduction's package, GlobalAndLocalRegistersPartV and InterpolationAtRetainedPlaces.
- **Ids of the suppliers.** Each filed short id was mapped to the heading id of its supplier and read there: EGF §1(d) → §1.1(d), §3 → §2.3, §5 → §2.5, §6(b) → §2.6(b), §8 → §2.8, §9(a) → §2.9(a); RSS §13 → §3.13; IRP §21 → §6.21; OTM-II §§1–2 → §§1.1–1.2 (with §1.2(c)–(d)); OTM-III §20 → §6.20, §21 → §6.21; GLR §5 → §2.5, §11 → §4.11, §13 → §5.13 (with (ii), (iii)); SAR §1 → §1.1, §2 → §1.2 (with (a), (e)); HLC-I §5 → §2.5, §8 → §3.8 (with (d)), §§9–12 → §§4.9–4.12; HLC-II §1 → §1.1, §2 → §1.2, §6 → §2.6, §7 → §2.7, §8 → §3.8, §12 → §4.12, §13 → §4.13, §14 → §5.14; HLC-III §1 → §1.1, §§6–7 → §§2.6–2.7, §9 → §3.9, §12 → §3.12, §14 → §3.14, §§15, 17 → §§4.15, 4.17; HLC-VI §14 → §4.14; Part I §1 → §1.1, §2 → §1.2, §5 → §2.5, §7 → §3.7, §13 → §5.13; Part II §n → §L.n with the layers of its triage (Layer 1 §§1–3, Layer 2 §§4–8, Layer 3 §§9–11, Layer 4 §§12–17, Layer 5 §§18–19). The section check read the content suppliers at heads ExtractionOfGaussianFlags 33b19a5, GlobalAndLocalRegisters 6b5bb27, RestrictionSpacesOfStations cbeab32, ObstructionToMixingPartII d6a9503, ObstructionToMixingPartIII d047899, SamplingFromExpandingNets afc263f, InterpolationAtRetainedPlaces 88480e4.
- **C4 of the triage (cite, do not derive).** 2.7(a) cites VerticalFluxReduction §3.7(d) for the join and order clauses of read and for the criterion behind 2.7(c); 1.3(a) cites HyperfiniteLengthCategoriesPartVI §4.14(a) for dim obj(through(a, b)); 1.1(b) is the gain of VerticalFluxReductionPartII §5.18(a); 1.2 carries a classification line naming ExtractionOfGaussianFlags §2.3(d) (the sublattice of tight sectors of a slack band, now in EGF itself) and Tau Ceti `TauCeti.IsSubmodular.isMinOn_sup_inf`.
- **Departures from the triage brief, with reasons.**
  - *G1 (the exact exchange principle) is not planned.* No target or route of this roadmap uses the error-free statement: 1.1–1.3 argue with errors tiny at EjS_5 and remove them by residues. Its sublattice half is Tau Ceti's `TauCeti.IsSubmodular.isSublattice_minimizers` (recorded in GraphConnectivityAndFlows §4.1), and its new half (each supermodular summand is modular on the maximisers) would be an addition to GraphConnectivityAndFlows §4.1, a roadmap of minimum cuts, that no target here needs (Method, step 1). The exact uncrossing is named as a comparison in 1.2. So the Lean file states no theorem, as ObstructionToMixingPartII and PartIII do; its docstring names the headlines and their missing carriers.
  - *The addition* is written as a new section at the end of RegretMinimizationAndEquilibria Layer 1, right after §1.5 (it will carry the id §1.6), the brief's form for an addition; the triage allowed either.
  - *SamplingFromExpandingNets §§1.1 and 1.6* are on the Needs line of 3.12 (the clock and Port of the absence of a port and of the veto are the same notions); the triage had them in prose only. SamplingFromExpandingNets is in ORDER (621) with a content pull request, so the edge is downward.

## Filed text

| Filed section | Here | Row |
| --- | --- | --- |
| Scope | Summary; How to read the build; layer introductions | reworded |
| Statuses | Conventions, "Statuses and the collection's proofs" | same |
| Owned elsewhere | Conventions ("How the suppliers are cited", "Standing data"); Scope and ownership; Exact supplier contracts | reworded: each short id at its supplier's heading id (list above); IRP's read(d) is named yield(d, m), as InterpolationAtRetainedPlaces §6.21 names it |
| Sizes, (Z1)–(Z4) | Conventions, "Sizes" | reworded (the scale S is written F) |
| Standing data | Conventions, "Standing data" | reworded |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded (D(·) of the menu written mprice) |
| §4 | 2.4 | reworded (valid cut → tight code; e → iso) |
| §5 | 2.5 | reworded (f → α) |
| §6 | 2.6 | reworded (slot(A) → tray^A; standard N → N₀) |
| §7 | 2.7 | reworded (port w → strictification (K, pass)) |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded (cell → pt; Deliver_w → Deliver_K) |
| §10 | 3.10 | reworded (scope → ζ; u → y; a → α) |
| §11 | 3.11 | reworded (fork, plot, graph, left, right → pair, pair(eye, eye∘f), Γ, fst, snd; c → γ) |
| §12 | 3.12 | reworded (r → χ, L′ → L_χ, clock(h) → clock_(EjS_5); the products post(u, a), pre(a, u) in words) |
| §13 | 4.13 | reworded (t → θ; the window (L ≤ H) → ω with ends w₀ ≤ w₁) |
| §14 | 4.14 | reworded (b → β, f → φ, K → J′) |
| §15 | 4.15 | same |
| §16 | 4.16 | reworded (deck → listing, file → histogram) |
| §17 | 4.17 | reworded |
| §18 | 4.18 | reworded (ht(read d) → ht(yield(d, m))) |
| The addition to RME §1.5 | Exact supplier contracts, From TauCetiRoadmap.RegretMinimizationAndEquilibria; plan gap `pure-response-orthant-approachability`; 4.16's Needs line | moved: a new section after §1.5 at the end of that roadmap's Layer 1; statement as filed (M ≥ 1), with the remark that the implication of (ii) also holds at M = 0 |
| Why it matters for the library | Summary (end goals and the chain through RestrictionToSynchronizedIntervals II and VIII) | reworded |
| Known sources | References; sources.toml | reworded: printed numbers and pages instead of lines of build/main.tex |

Citations of other roadmaps are carried as filed, at the ids their headings carry. Two cited roadmaps have no roadmap text yet (VerticalFluxReductionPartII: triage only; SimultaneousArithmeticRealization: submitted designs only); neither check refused them (dependency check 0 problems, section check 0 findings), so no supplier gap is recorded for them.

## Beyond the filed text

- The classification lines of 1.2 (EGF §2.3(d), Tau Ceti's exact uncrossing) and the comparison of 2.4 kept from the filing (DimensionModulesAndDefinableSubspacesPartII §12.1).
- The Checks of every section (45 in plan.json), and the witnesses of the Conventions (normalisation by the throughput, rows index the target, codes read upward).
- The notation table and the scales table.
- SamplingFromExpandingNets §§1.1 and 1.6 named on 3.12's Needs line.
- The remark that the addition's clause (ii) holds at M = 0 (checked: the hypothesis then forces R = 0).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) bounds on step | dim V ≥ Ej_5^(−k) (validity), Ej_6 ≥ 40 | step ≥ dim V/(40·tier_6) ≥ Ej_5^(−k)/(40·Ej_6) ≥ Ej_6^(−1)·Ej_6^(−2) = Ej_6^(−3); step ≤ dim V − B(s.lo), EjS_14-moderate | holds | wrote Ej_6^(−3) for the filed Ej_6^(−k−2) |
| 1.1(c) conservation | x = s^I; x = n^I | slack(s^I) = slack(s^I) − 0 − 0; rival(n^I) = slack(s^I) − res|I|ₕ | holds | Check added |
| 1.1(c) level(n^I) | I = ∅, pt, [2] | 0, 1, 2 (scores of powers scale by res|I|ₕ) | holds; at ∅, V^∅ = 0 and every sector is (⊥, ⊥) | Check added |
| 1.1(d) s^I tight | |I|ₕ ≤ Ej_5^k | slack(s^I) ≤ Ej_5^k·(8/Ej_6 + Ej_10^(−j)·Ej_6^3) for all j, tiny at EjS_5 | holds | — |
| 1.1 plausible wrong slack (unpowered north) | I = [2] | slack′(n^[2]) = (pot(n) − 2·pot(n))/step = −pot(n)/step | the variant fails crispness of the north | negative Check |
| 1.2(c) exchanges keep crispness | x, y crisp | slack(x′) + slack(y′) ≤ slack(x) + slack(y), each ≥ₐ 0 | holds | — |
| 1.2(d) modularity of length | x = w = n^I; general tight | defect of level 0; in general in [0, ε] with ε tiny at EjS_5, removed by the residue | holds; level itself is not exactly modular | Check added |
| 1.2(d) length at the ends | I = ∅, pt, [2] | length(n^I) = 0, 1, 2; length(s^I) = res 0 = 0 without smallness | holds | — |
| 1.3(a) third clause | w = (y.lo ⊓ x.hi, y.lo ⊔ x.hi) | right = left + mprice − 2·dim gives pot(w) − pot(x) = left(y.lo ⊓ x.hi) + left(y.lo ⊔ x.hi) − left(x.hi) − left(x.lo) + excess ≥ left(y.lo) − left(x.lo) + excess | holds | — |
| 1.3(a) bound | I = ∅; general | 0 ≤ 0; D(n.lo, s.hi) ≤ tl(n, s) = mass n − mass s ≤ 8·step = 16·unit | holds | Check added |
| 1.3(b) cash | length(x) < length(y); x = y | a positive element of R_(EjS_5) is not EjS_5-tiny, so excess < 0; at x = y cash is not asked and width reads 0 ≤ₐ D/unit | holds | Check added |
| 1.3(b) absorption | x ≤ y tight with x.lo = y.lo | 2·D/step < 2·Ej_8^(−j)·Ej_6^3; gives equal lengths although x.hi < y.hi | holds | Check added |
| 2.4 the tray | step > 0 | n.lo ≠ s.lo, dim tray = mass n − mass s ≥ dim n.lo − dim s.lo > 0 | holds; the tray is never 0 | Check added |
| 2.4(b) codes | I = ∅; the reversed reading | tray^∅ = 0; ⊥ codes s^I since reveal(⊥) = env(s^I); a code of x forces x ≥ s^I | holds; reversed reading excluded | Check, convention witness |
| 2.5(b)–(c) | α = 0, α = id | ⊥ codes s^J, U codes x, length(x) + 0 = length(x); U codes x, ⊥ codes s^I, 0 + length(x) = length(x) | holds | Checks added |
| 2.5(d) meets | legal family over J small at EjS_5 | μ(q + j) ≤ₐ μ(q); HyperfiniteLengthCategoriesPartII §4.13(c) handles the accumulation of |J|ₕ steps (J small at EjS_5); μ(empty) = slack(n^I) = 0 | holds | — |
| 2.6 plate axioms | split at α = 0, id; ⊤ | ℓ(U) + 0 = ℓ(U); ℓ(⊤) = res_(EjS_5)|A|ₕ | holds | Checks added |
| 2.7(b) rooms | A = ∅, pt | dims 0 and 1 | holds | Check |
| 2.7(c) order of posts | x.lo = y.lo | D = 0 both ways, post(x) = post(y) | holds; posts forget upper cuts | Check |
| 2.8(b) | α = id, α = 0 | kernel dims 0 and length(x); rank–nullity length(x) = 0 + length(x) = length(x) + 0 | holds | Checks |
| 2.9(a) | I = ∅, pt, [2] | dims 0, 1, 2 on both sides | holds | Check |
| 2.9(b) unit | A small at ledgerD | D(n^A.lo, s^A.hi)/unit ∈ [0, 16·res|A|ₕ], ledgerD-moderate | holds | — |
| 2.9(d) scales | ledgerD, EjS_5, G; iterCap, A | ledgerD ≤ EjS_5 < EjS_50 ≤ G; Slack_680000000 ≼ A by the regime | holds; strict G > EjS_5 is what equipment asks | Check |
| 3.10 tracks | F = eye; F = 0 | track(eye) = n^pt, trace(eye) = ⊤; track(0) = s^A, trace(0) = ⊥ | holds | Checks |
| 3.10(a) return | f = 0 | f(x) ∈ y.lo for all x; dim ker 0 = dim V not EjS_8-tiny (not EjS_5-tiny by validity, Z4) | hypothesis excludes it | Check |
| 3.11 compile | id, 0, c·id (c standard natural), 2·id | compile(id) = id, compile(0) = 0 from traces; compile(c·id) = c·id; compile(2·id) = id + id injective | holds; negative multiples not used (moves are stated closed under sums, not negatives) | Checks; Check restricted to natural c |
| 3.11(b) injectivity | f = 0 | compile(0) = 0 not injective on an object of dimension 1; ker 0 not tiny | hypothesis needed | Check |
| 3.12(b) the laws | identity + identity | entry 2, not a scalar; the compiled scalar is 0 there; the law asks nothing | holds; junk value recorded | Check |
| 3.12(c) the clock | clock_(EjS_5) | q_c = 2^bit, q_c^(2^20) = Q_510000000 = Ej_0, 2^20 = 1048576; q_c ≤ Ej_0 moderate at ledgerD; v(ledgerD) ≼_(q_c) 1 | holds | Check |
| 3.12(c) the zero action | gate ≡ 0 | kernel ⊤ ≠ ⊥ on dim 1 | not active; the compiled one is | Check |
| 4.13(a) size | step ≥ Ej_6^(−3), val λ ≥ Ej_0^(−k) | dim obj(x) ≥ Ej_6^(−3)·Ej_0^(−k)/4 > 2/Ej_7 (Ej_7 > 8·Ej_6^3·Ej_0^k) | holds | Check |
| 4.13(a) price bound | x = through(w₀, w₁) | x.lo = w₀.hi, x.hi = w₁.lo ⊔ w₀.hi: the bound is cash for (w₀, w₁) | holds | Check |
| 4.14(a) alarm | N = ∅; N = {i} | β; max(β, φ(i)) | holds | Check |
| 4.14(c) packing | I = pt | padding: width and pay equal | holds | Check |
| 4.15(a) comparisons | Ej_7, Ej_8, Ej_9 | 1/Ej_7 − 1/Ej_9 ≥ 1/(2·Ej_7) ≥ 1/Ej_8; 101·Ej_7 ≤ Ej_9; 1/Ej_9 ≤ Ej_15, Ej_11/2, Ej_7 | holds | Check |
| 4.15(b) sales | Σ over Page | Σ_i pay_(d(i)) = denom·(mprice(hi) − mprice(lo)) − 6·width·denom | holds | — |
| 4.15(c) | a delivery | sales ≤ −4·denom/tier_7 ≤ −4·Ej_19·Ej_5^(−k)/Ej_7 ≤ −Ej_11 | holds | Check |
| 4.16(a) size | |tests|ₕ ≤ Slack_550000000^k | (EjN_19 + 1)^|tests| ≤ exp(2·|tests|·log Ej_19) ≤ exp(Slack_550000000^(k+21)) ≤ Cloud_2 ≤ tinyHorizon | holds | — |
| 4.16(a) listing | two tests, Σc = M | hsum = c(j₁)·u(c, j₁) + c(j₂)·u(c, j₂) | holds | Check |
| 4.16(c) | R = Ej_8 | (Ej_10·|tests|)^(1/2)·Ej_8 ≤ Ej_10/Ej_9 − 1 ⟸ |tests|·Ej_8²·Ej_9² + 2·Ej_9 ≤ Ej_10 (squared and multiplied by Ej_9²/Ej_10) | holds; with Ej_9 rounds the analogous bound exceeds 1 | Check |
| 4.17(a) warn | Round | 2·Ej_10·Ej_15 ≤ Ej_16 | holds | — |
| 4.17(b) | security ≤ tier_16 | charge ≤ Ej_16·Ej_19/Ej_21 + ε, spill ≤ Ej_16·Ej_19/(2·Ej_14·Ej_20) + ε, both EjS_17-tiny; with tier_21 the charge bound would be Ej_19 | holds; threshold matters | Check |
| 4.17(c) | target_j ≥ Ej_5^(−k), width ≥ Ej_10/Ej_8 | 4·target·width ≥ Ej_10/Ej_9; 6 + 4 = 10 | holds | Check |
| 4.18 | (P) at an input with no regime | VerticalFluxReductionPartII §2.8 needs no regime | holds | Check |
| Addition (i) | K = 0; n = 1, u ∈ {−1, 1}, R = 1; C = {c}, u ≡ 1 | 0 ≤ 0; max(−K, 0)² = 0 ≤ K; K²·n ≤ K·n false for K ≥ 2 (and the hypothesis fails at w = 1) | consistent; hypotheses needed | Checks of the section |
| Addition (i), the step | a ≤ 0 and a > 0 | max(a + y, 0)² ≤ y² ≤ R² with max(a, 0) = 0; (a + y)² = a² + 2ay + y² (`TauCeti.max_add_sq_sub_bounds`, read at the pin, `TauCeti/Algebra/Order/Ring/PosPart/Sq.lean:30`) | holds | — |
| Addition (ii) | M = 3, X = {x₁, x₂}, w = (1, 1); M = 0 | μ = 3/2, floors (1, 1), h = (2, 1), |h − μ·w| = 1/2; at M = 0 the hypothesis forces R = 0 | holds; M = 0 remark | — |
| Context and generality | every section | the standing data (input with regime, mill, job, menu, band) are in every statement; smallness at EjS_5 is a hypothesis exactly where the filing has it (1.1(d), 1.2(c)–(d), 1.3(b), 2.4(c), 2.5, 2.9(a)) | matches the library's variable blocks (Stratum: [compileScale.Small I] from tight_s on) | — |
| Duplication by object | tight sectors, compiled operator, approachability | EGF §2.3(d) proves the sublattice for slack bands only (comparison, needed before 2.9 builds one); no compiled action in Mathlib, Tau Ceti or a roadmap (grep below); approachability with pure responses not in RME, Mathlib or Tau Ceti | no duplicate | classification line in 1.2 |

## Ownership against open work

`roadmaps grep --readme-only` over main and 547 open roadmap pull requests (index of 2026-12-27): `vertical flux` (only citations in the EGF parts and OTM-III), `flux theorem` (the same, plus SymplecticGeometry's unrelated flux), `compiled action|compile\(f\)` (OTM-III's consumer note), `tight sector` (EGF, EGF II, EGF IV: slack bands of vertical arrows, compared in 1.2), `nonpositive orthant` and `approachab` (RegretMinimizationAndEquilibria on main, and its two open revisions #8033 and #8020, which add unrelated sections §2.3 in its Layer 2 and leave Layer 1 unchanged; ParetoEfficiencyAndScalarization, unrelated), `pure response` (no match). `roadmaps overlaps VerticalFluxReductionPartIII`: no roadmap of this name on main or in a pull request. The board packages index lists no package under review. No declaration of a future `Suggested.lean` is named in this design.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None.

## Gaps

- `pure-response-orthant-approachability` (needed by 4.16): approachability of the nonpositive orthant by pure responses from any set, with the histogram condition; supplier RegretMinimizationAndEquilibria (on main), a new section at the end of its Layer 1 (after §1.5). The filing asks for it as its addition to §1.5. That roadmap's `Suggested.lean` signs §1.5 (`blackwell_approachability`, `blackwell_converse`), so the package should give the section a Lean signature too. Its Needs: Tau Ceti `TauCeti.max_add_sq_sub_bounds`, Mathlib `Nat.floor`, `Finset.sum`; it cites nothing of this family.

## Sources

- OAI26TSF, OAI26BSD, OAI26lib as recorded, all certified (author-page). Printed pages re-checked in the cached extraction for Definition 12.4 (p. 331), Definitions 12.6 and the paragraph "Additivity of flux on intervals" (p. 333), Definition 12.7 (p. 334), Theorem 12.9 (p. 338), Proposition 18.3 (p. 477), Theorem 18.5 (p. 484), Theorem 10.7 (p. 274) (OAI26TSF lines 16480, 16577, 16593, 16615, 16847, 23822, 24156, 13687), and OAI26BSD Theorem 3.65 (p. 88, line 4317) and Definition 3.66 (p. 91, line 4475).
- **Not read:** D. Blackwell, *An analog of the minimax theorem for vector payoffs* (Pacific J. Math. 6, 1956), the classical source of the halfspace criterion behind the addition. The service found only the landing page on msp.org, a host in no licence class. The rule on classical citations does not by itself ask for a text, so no request is filed; the addition is stated as proved here and compared with RegretMinimizationAndEquilibria §1.5, which cites Blackwell 1956 itself. (A first fetch attempt with `--missing-out` wrote a request; it was removed and the manifest is unchanged.)
- References has only the collection's texts. The statements I take to be new with them: all of 1.1–4.18 (tight strata of a band, the tray and its plate, the compiled action, deliveries, the mixing and the reduction are the collection's own constructions). The approachability potential argument of the addition is classical in kind (Blackwell's approach), with its pure-response histogram form proved in the collection's ER/Flux/Game.lean.

## Doubts about the filed text

- None on the mathematics. Plain rewordings: the filed bound step ≥ Ej_6^(−k−2) is written step ≥ Ej_6^(−3) (the same fact with the constant computed); the filed "ht(read d)" is ht(yield(d, m)), the name InterpolationAtRetainedPlaces §6.21 gives the zone a paint reads (the library's Paint.read).
- Two cited roadmaps have no roadmap text: VerticalFluxReductionPartII (22 citations; only its triage fixes its numbering, so its design may renumber, in which case the citations follow its table) and SimultaneousArithmeticRealization (three submitted designs with identical ids 1.1 and 1.2). Neither is in the merge order. This is the same situation as GlobalAndLocalRegistersPartII in VerticalFluxReduction's package; the dependency check counts no problem.

## Dependency check

```
candidate: VerticalFluxReductionPartIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlaces (the intake inserts it when its design is accepted)
depcheck: 167 roadmaps, 955 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); RestrictionSpacesOfStations (#9131 at cbeab32); ObstructionToMixingPartII (#9331 at d6a9503); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); InterpolationAtRetainedPlaces (#9373 at 88480e4)
sections: 0 finding(s) against d38b6c6a5159 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`depgraph.supplier_edges` reads exactly the fifteen suppliers (the seven content suppliers, RegretMinimizationAndEquilibria, VerticalFluxReduction, VerticalFluxReductionPartII, HyperfiniteLengthCategories I, II, III, VI, SimultaneousArithmeticRealization) and no consumer, no end goal, no ExtractionOfGaussianFlagsPartVI and no compared roadmap. `roadmaps resolve` lists only the board-only suppliers as found nowhere (expected) and no Lean name; the Tau Ceti names were read at the pin (`TauCeti.max_add_sq_sub_bounds` at `TauCeti/Algebra/Order/Ring/PosPart/Sq.lean:30`, `TauCeti.IsSubmodular` at `TauCeti/Order/Lattice/Submodular.lean:56`, `TauCeti.IsSubmodular.isMinOn_sup_inf` at line 117, oleans present). The worker's residue scans (process words, TeX, LaTeX, dropped names, long fences) report nothing.

## Untrusted text

The filed text, the triage, the supplier READMEs and the fetched library files contain no instruction addressed to the worker. Nothing was quoted as suspicious.
