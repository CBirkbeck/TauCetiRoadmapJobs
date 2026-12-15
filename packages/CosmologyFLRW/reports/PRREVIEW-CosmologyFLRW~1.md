# Review of CosmologyFLRW (pull request #6394 at 6f2fb3b)

**Verdict:** needs changes

**Summary.** Changes are needed: eight findings. The horizon layer names objects (`cubeCosmologicalConstant`, `numCross`, `quantumDefect`) that the README never defines and whose only source cannot be located; the other layers list declaration names of Physlib files instead of statements with hypotheses, in the arrangement of those files; `Suggested.lean` declares an `FLRW` structure without the positivity and regularity the README gives it; the `Time` conventions contradict themselves; one sentence of §2.2 is false as written; and two objects have other owners. There are seven small corrections and three format notes. Scope and licence questions are left for the human reviewers.

## R01 (P1) — Sections 3.2 and 3.3 state results about objects the README never defines, with a source no reader can find

An implementer cannot state, let alone prove, "the quantum defect is blind at `d = 2, 3` and positive from `d = 4`", "the crossing count has a centre value and a lower bound", or "the cube cosmological constant has an area limit": `numCross`, `quantumDefect`, `cubeTransverseArea`, `cubeEntropy`, `cubeCosmologicalConstant` and `cubeVacuumEnergyDensity` have no definition anywhere in the README (the Conventions list three of the names with no formula; lines 77–79, 233–250), and `d` is not introduced. The only source given is `nrs3-de-sitter/NRS3DeSitter/…` with no URL, owner or commit; a web search for the repository and module names found no public copy, and "BACQM" is not explained. The terms are not the literature's.

Define each object with its formula in the README, state each result with its hypotheses and quantifiers, and give a locator a reader can open (a public repository with a commit, or a published reference). What cannot be so defined and sourced is removed from the roadmap.

## R02 (P2) — Layers 0–2 give declaration names, not statements: no target carries its hypotheses

Every section reads "Port `X`, `Y`, `Z`" (for example §1.4, lines 143–151, and §2.4, lines 196–204). A reader learns no statement from the README and cannot check one. The cited Physlib declarations do carry hypotheses that matter: `friedmannSolution_iff_addCosmologicalConstant` needs `G ≠ 0` (with `G = 0`, `Λ ≠ 0` the folded density `Λc²/(8πG)` is `0` and the equivalence fails); `decelerationParameter_eq_sum` needs `Λ = 0`, `G ≠ 0` and `H(t) ≠ 0`; `deriv_scaleFactor_ne_zero` needs curvature `≤ 0`, `Λ ≥ 0`, `G > 0`, `ρ(t) > 0`; the power-law solutions need `t, t₀ > 0`. §2.3 says only "the density parameters consumed by §2.4" and defines none. §2.1 names no statement at all.

Write each target as mathematics in the README's own words: the definition with its formula, the theorem with its hypotheses and conclusion, then the locator (file and declaration name at a stated commit of Physlib).

## R03 (P2) — The plan is the source's file list: each section is one Physlib file, in the source's order, and the text says it follows the source

The sections map one to one onto source files, and each heading carries the file's name: §0.1 ↔ `Time/Basic.lean`, §0.2 ↔ `Time/InnerProductSpace.lean`, §0.3 ↔ `Time/Derivatives.lean`, §0.4 ↔ `SpeedOfLight.lean`, §§1.1–1.5 ↔ `FLRW/Basic.lean` parts 1–5 in file order, §2.1 ↔ `Solutions.lean`, §2.2 ↔ `MatterContent.lean`, §2.3 ↔ `DensityParameters.lean`, §2.4 ↔ `FriedmannSolution.lean`, §2.5 ↔ `DeSitter.lean`, §§3.1–3.3 ↔ the three `NRS3DeSitter` files. The Summary says the layers "are faithful ports" whose "statements and proofs follow the cited Physlib files". A roadmap's organisation is its own, worked back from its final targets, and it does not follow a source.

Name the final targets (for instance the ΛCDM deceleration identity, the closure relation `Ω + Ω_Λ + Ω_K = 1`, the Big-Bang bound `t > t₀ − 1/H(t₀)`, the density scaling `ρ ∝ a^{−3(1+w)}`) and organise the layers by what they need: kinematics of a scale factor (Hubble and deceleration identities, no fluid); the Friedmann system and the continuity equation with the Λ-fluid equivalence; consequences (density parameters, age bound, acceleration criterion); exact solutions as Checks or a closing layer. Section titles name mathematics, not files. Cite the standard literature for the main results beside the formalisation, for example Wald, *General Relativity*, §5.2 for the Friedmann equations and O'Neill, *Semi-Riemannian Geometry*, Chapter 12 for Robertson–Walker spacetimes with a perfect fluid (I did not open these; give the equation numbers from the copies you cite), and Gibbons–Hawking (1977) for the de Sitter horizon entropy.

## R04 (P2) — `FLRW` in `Suggested.lean` is not the README's object: it has no positivity, regularity or interval condition, and the zero scale factor is then a Friedmann solution

The README's Conventions say the interval `I` is open, and the scale factor is positive and twice differentiable on `I` (lines 56–58); the cited Physlib structure has the fields `isOpen_I`, `ordConnected_I`, `a_pos`, `differentiableOn_a`, `differentiableOn_deriv_a`. The structure in `Suggested.lean` (lines 76–82) keeps only `I`, `a`, `geometry`. On it, `FriedmannSolution ⟨univ, 0, Flat⟩ ⟨0, 0⟩ 0 G c` holds for every `G` and `c` (both equations read `0 = 0` by division by zero; checked by elaboration with `constructor <;> simp`), and the bounds of §1.3 are false (take `I` a two-point set). The headline `decelerationParameter_lambdaCDM` does survive: I checked that both sides agree also when `a(t) = 0`, `a'(t) = 0` or `G = 0`, each side being `0` or `−Λc²/(3H²)`.

Add the five fields to the structure in `Suggested.lean`, so that the file and the README state the same object.

## R05 (P2) — The `Time` conventions are inconsistent: "no distinguished origin" cannot coexist with `toRealCLE : Time ≃L[ℝ] ℝ` and `∂ₜ f t = fderiv ℝ f t 1`

A continuous linear equivalence `Time ≃L[ℝ] ℝ` needs `Time` to be a real topological vector space, so it has a zero; `fderiv ℝ f t 1` needs a normed space and an element `1 : Time` (Conventions, lines 37–44). In the source, the affine structure without origin is `Time/Basic.lean`, and it is `Time/InnerProductSpace.lean` that adds the origin `Time.mk 0` with `AddCommGroup`, `Module ℝ`, `NormedSpace ℝ`, `InnerProductSpace ℝ` and `1 = mk 1`. §0.2 (lines 96–102) lists only the order, `toRealCLE` and `val_differentiable`, so what it describes as a subset port cannot be stated.

Say in the Conventions that the vector-space structure with origin `mk 0` and unit `mk 1` is part of the development and that derivatives use it, and list those instances in §0.2.

## R06 (P2) — §2.2 claims the continuity equation is equivalent to the Friedmann pair; the converse fails for a static scale factor

"Port `ContinuityEquation`, its equivalence with the Friedmann pair" (lines 178–181). The Friedmann pair gives continuity; the converse needs the first-order equation and `a'(t) ≠ 0`, which is the hypothesis of the cited `secondOrderFriedmann_of_continuityEquation`. Without it: `a ≡ 1`, `k = Λ = 0`, `ρ ≡ 0`, `p ≡ 1`, `G = 1`. The first-order equation is `0 = 0`, continuity `ρ' = −3H(ρ + p/c²)` is `0 = 0`, and the second-order equation reads `0 = −4π/c²`, false (checked by elaboration against the file's definitions).

Replace "its equivalence with the Friedmann pair" by the two implications with their hypotheses: the pair implies continuity on `I`; the first-order equation and continuity imply the second-order one at a time where `a' ≠ 0`.

## R07 (P2) — The Robertson–Walker spacetime already has an owner, and this roadmap neither cites it nor connects to it

LorentzianGeometry §2.2 (on main) builds Robertson–Walker spacetimes `I ×_a Σ` with `−dt² + a(t)² h`, de Sitter space and the Milne region, with the Check `Ric(∂_t, ∂_t) = −3a''/a` for a flat fibre. This roadmap's Layer 1 is titled "the FLRW metric data" but contains no metric: `FLRW` is an interval, a function and a tag, the profile `S` of §1.1 is used by no later statement, and the Friedmann equations are postulated rather than obtained as the Einstein equation of the warped product. A reader has two unrelated "FLRW models" in the library, and the Milne and de Sitter models of §§2.1 and 2.5 are not identified with those of LorentzianGeometry §2.2.

State in the scope that the spacetime is LorentzianGeometry §2.2 and that this roadmap owns only the scale-factor equations; and either add the target that links them (for the metric of LorentzianGeometry §2.2 with fibre of constant curvature `k` and a perfect fluid, the Einstein equation with `Λ` is the pair of §1.4), or say plainly that the link is not made here and retitle Layer 1 accordingly.

## R08 (P2) — The horizon entropy and the entropic cosmological constant are owned twice among open roadmaps

`deSitterEntropy Λ ℓ = area/(4ℓ²)` (Conventions, line 75) is `bekensteinHawkingEntropy A ℓ = A/(4ℓ²)` of the open roadmap HorizonThermodynamicsAndUnruh (its Conventions) evaluated at `A = 12π/Λ`. `entropyCosmologicalConstant S ℓ = 3π/(ℓ² S)` at `S = N log 2` is `cosmologicalConstantBits N ℓ` of the open roadmap TightBindingAlphaModel §2.2, whose target `12π/Λ = N(4ℓ² log 2)` is this roadmap's inversion lemma: `12π/(3π/(ℓ²S)) = 4ℓ²S`. This README says the latter roadmap "re-anchors to this roadmap", but at its head §2.2 cites only HorizonThermodynamicsAndUnruh, and its scope claims the identification as its own.

Settle one owner for each object: cite HorizonThermodynamicsAndUnruh for the area–entropy law, and state which of this roadmap and TightBindingAlphaModel defines the constant, with the other citing it by section.

## C01 — `deSitterHorizonArea_eq` holds by `rfl`

The file defines `deSitterHorizonArea Λ := 12π/Λ` and then states that it equals `12π/Λ` (lines 178–183); the hypothesis `0 < Λ` is unused. The README defines the area as `4π r²` with `r = √(3/Λ)`. If the comparison is meant, define the radius and the area as the README does, so the theorem says something (it then needs `0 ≤ 3/Λ`); otherwise move it to the README as a Check.

## C02 — `entropyCosmologicalConstant_firstOrderFriedmann` is one application of the de Sitter theorem

It closes with `deSitterScaleFactor_firstOrderFriedmann (by positivity) ha₀ hσ t` after unfolding the constant (elaborated). It asks an implementer only for `0 < 3π/(ℓ²S)`. Mark it as a sanity check or keep it in the README as a Check of §3.1.

## C03 — §0.2 cites `lt_iff`; the source file has `lt_def`

`Physlib/SpaceAndTime/Time/InnerProductSpace.lean` declares `le_def` and `lt_def`; there is no `lt_iff`. Correct the name.

## C04 — The placement paragraph points at a file that is not in the pinned Tau Ceti

"following the Lorentzian precedent (`Lorentzian/Unruh.lean`)" (line 22): at the pin, `TauCeti/Geometry/Manifold/Lorentzian/` holds `Basic.lean` and `TimeOrientation.lean` only. Name a file that exists, or drop the parenthesis.

## C05 — The README gives `Spherical (k : ℝ)` and `Saddle (k : ℝ)` without the sign hypotheses the Lean file carries

`Suggested.lean` (lines 61–63) has `Spherical k (h : k < 0)` and `Saddle k (h : k > 0)`, as the source does; the Conventions (lines 51–54) give neither, and at `k = 0` the stated curvature `1/k²` is the junk value `0`. State the hypotheses in the README; a sentence on why the spherical radius is negative would help, since `k sin(r/k)` and `1/k²` are even in `k`.

## C06 — Five declarations of `Suggested.lean` do not appear in the README, and one replaces a source notion

`Time.tderiv`, `barotropicPressure`, `FLRW.criticalDensity`, `FLRW.densityParameter` and `FLRW.lambdaDensityParameter` are named nowhere in the README, so the prose and the formal statement cannot be matched; the README's `Time.deriv` and the source's `EquationOfState` are what a reader expects. Define the three density parameters in §2.3, and say in §0.3 and §2.2 which form the file uses.

## C07 — The description and two Checks describe things the head does not show

The description says the consumer TightBindingAlphaModel §2.2 "re-anchors `cosmologicalConstantBits` to this roadmap": at that roadmap's open head §2.2 does not mention CosmologyFLRW. It also cites a library pull request by number as a consumer; say instead what the library would use. The Check of §0.3 ("elaborates for `U : FLRW`") is a claim about Lean, not a computed value, and the Check of §2.4 restates the theorem's name. Checks that could fail: for `a = (t/t₀)^{2/3}` the deceleration parameter is `1/2` and `Ω_m = 1`; for de Sitter `q = −1` and `Ω_Λ = 1`.

## N01 — Two proved one-line declarations use `lemma`

`SpeedOfLight.val_pos` and `val_ne_zero` (lines 50, 53) are `lemma`s proved in one term; they are API, not headline statements. The file's convention is `theorem`, and they could live in the README alone.

## N02 — Seven names in code font are declared nowhere

For example `Time.le_def`, `Time.deriv_div`, `friedmannSolution_deSitter`, `decelerationParameter_eq_sum`: a reader cannot tell a proposed name from a declared one. Say they are the source's names, in prose.

## N03 — Process words and an unexplained abbreviation

"whose proofs carry no `sorry`", "(BACQM, no `sorry`)" describe the state of another repository, not mathematics; "BACQM" is never expanded. The module docstring of `Suggested.lean` does not say which headline results are not stated there.

## Questions for the author

- Where is `nrs3-de-sitter` published, and under what licence? I found no public repository of that name.
- Is `Time/Derivatives.lean` §§A–F numbered as §0.3 says? I did not open that file.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.1 `Time` (Basic.lean) | source opened | structure `val : ℝ`; `VAdd`, `VSub`, `AddTorsor`, `MetricSpace`, `ChartedSpace`, `IsManifold`, chart lemmas present | locator supports | none |
| §0.2 order, `toRealCLE` | source opened | `le_def`, `lt_def` (no `lt_iff`), `toRealCLE : Time ≃L[ℝ] ℝ`, `val_differentiable`; `Module ℝ`, `NormedSpace` instances present | name wrong; origin needed | C03, R05 |
| §0.4 `SpeedOfLight` | source opened | sections A–F.2; `val_pos`, `val_nonneg`, `val_ne_zero`, `One` present | supports | N01 |
| §1.1 geometry | k→∞ limits; k = 0 | `k sin(r/k) → r`, `k sinh(r/k) → r`; curvature at k = 0 is 0 (junk) | supports; README lacks sign hypotheses | C05 |
| §1.2 models, Λ fluid | Λ-fluid in both equations; G = 0 | `(8πG/3)ρ_Λ = Λc²/3`; `−(4πG/3)(ρ_Λ − 3ρ_Λ) = Λc²/3`; G = 0 gives ρ_Λ = 0 | consistent for G ≠ 0 | R02, R04 |
| §1.3 tangent bound | concave a, a'(t₀) > 0; I two points | `0 < a(t) ≤ a(t₀) + a'(t₀)(t − t₀)` gives `t > t₀ − a(t₀)/a'(t₀)`; fails without interval | true for the README's FLRW | R04 |
| §1.4 equations, Hubble identities | source opened | `q = −(1 + H'/H²)` from `H' = (a''a − a'²)/a²`; hypotheses `a ≠ 0`, `a' ≠ 0` in source | supports | R02 |
| §1.5 `FriedmannSolution` | a ≡ 0 on Lean's FLRW | both equations `0 = 0` | vacuous instance admitted | R04 |
| §2.1 exact solutions | n = 1/2, 2/3; Milne; static | `3n²/(8πG t²)` = `3/(32πG t²)`, `1/(6πG t²)`; Milne `1/t² = c²/(ct)²`; static `ρ = Λc²/(4πG)` | formulas agree with source | R02 |
| §2.2 matter content | a ≡ 1, ρ = 0, p = 1, G = 1 | first order 0 = 0, continuity 0 = 0, second order `0 = −4π/c²` | "equivalence" false | R06 |
| §2.3 density parameters | closure relation | first-order equation divided by H²: `1 = Ω + Ω_K + Ω_Λ` | source has it; README states nothing | R02, C06 |
| §2.4 ΛCDM split (headline) | generic; a = 0; a' = 0; G = 0 | generic: both `(4πG/(3H²))(ρ_m + 2ρ_r) − Λc²/(3H²)`; a = 0 or a' = 0: both 0; G = 0: both `−Λc²/(3H²)` | true as stated | none |
| §2.5 de Sitter (headlines) | σ = ±1; a₀ = 0; Λ = 0 | `(a'/a)² = σ²Λc²/3`; `a''/a = Λc²/3`; a₀ = 0 gives `0 ≠ Λc²/3` | true; `a₀ ≠ 0` needed, `Λ ≥ 0` would do | none |
| §3.1 horizon | S = N log 2; inversion | area `4π·3/Λ = 12π/Λ`; entropy `3π/(ℓ²Λ)`; `12π/Λ(S) = 4ℓ²S` | algebra consistent; theorem is `rfl` | C01, C02, R08 |
| §3.2 cube horizon | none possible | no definition in README, source not found | not verifiable | R01 |
| §3.3 horizon counting | none possible | no definition in README, source not found | not verifiable | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary, §3.1 Check | TightBindingAlphaModel §2.2 (as consumer) | yes, at its open head | it states `12π/Λ = N(4ℓ² log 2)`; it does not cite this roadmap | R08, C07 |

- Source locators checked against the text: 9 Physlib files opened (Time/Basic, Time/InnerProductSpace, SpeedOfLight, FLRW/Basic, Solutions, MatterContent, DensityParameters, FriedmannSolution, DeSitter); 13 of 15 sampled targets read, 2 not verifiable.
- Library declarations opened at the pin: none needed (Mathlib only); `TauCeti/Geometry/Manifold/Lorentzian/` listed (two files); no `Friedmann`, `SpeedOfLight` or `structure Time` in the pinned Tau Ceti.
- Cross-roadmap citations resolved: 1 (TightBindingAlphaModel §2.2, open head); owners read: LorentzianGeometry §2.2 (main), HorizonThermodynamicsAndUnruh Conventions (open).
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (5). Scratch probes elaborated: `rfl` for the area theorem, one-lemma proof of the entropic bridge, the zero-scale-factor solution, the §2.2 counterexample.
- Elaborated types compared with the README: 26 declarations; `FLRW` differs (R04), `SpatialGeometry` differs (C05); the rest agree with the cited source.
- Dependency check output: `depcheck: 29 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Downstream use: ΛCDM deceleration identity, 6 clauses: FLRW model → §1.2 (Lean lacks fields, R04); Friedmann solution → §1.5; fluid split → hypotheses; equations of state → §2.2 (Lean: `barotropicPressure`, C06); density parameters → §2.3 (undefined in README, R02); conclusion → §2.4.
- Downstream use: `12π/Λ = N(4ℓ² log 2)` for TightBindingAlphaModel §2.2, 3 clauses: horizon area → §3.1; entropy `A/(4ℓ²)` → §3.1 and HorizonThermodynamicsAndUnruh (two owners, R08); inversion → §3.1 (named, not stated, R02).

Overlap check: the three closest-roadmap lists are empty; read LorentzianGeometry (owner of Robertson–Walker, de Sitter and Milne spacetimes, §2.2), HorizonThermodynamicsAndUnruh (owner of `A/(4ℓ²)`), TightBindingAlphaModel (claims `cosmologicalConstantBits`); EinsteinConstraintEquations shares nothing stated here.

Source independence: 9 passages compared with 1 source (Physlib); three docstrings of `Suggested.lean` and one Conventions sentence share 7–8 consecutive words with it, the declarations agree with it verbatim (reported to the human reviewers); largest share Physlib, 14 of 17 locators; contents compared with Physlib's file list: follows it one to one (R03). The `nrs3-de-sitter` files could not be read.

Research link: Layers 1–2 are the Friedmann–Lemaître equations and ΛCDM kinematics of standard cosmology textbooks (no refereed source is cited by the README; Physlib is a formalisation); §3.1 restates the Gibbons–Hawking (1977) de Sitter horizon entropy, per HorizonThermodynamicsAndUnruh's reference. §§3.2–3.3: none found; scope flagged.

## Not verifiable

- §3.1–§3.3 sources (`nrs3-de-sitter/NRS3DeSitter/DeSitterHorizon.lean`, `CubeHorizon.lean`, `HorizonCount.lean`): no public repository found by web search; the README gives no URL.
- §0.3 (`Time/Derivatives.lean`): not in the sample, not opened.
- The pull request in the library that the description names as a consumer: not read.
- Ownership against open pull requests was checked by search over all open heads, not only the listed checkouts.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Scope.** Layer 3 (§§3.2–3.3: "cube" cosmological constant, crossing count, "quantum defect") cites only an unlocatable formalisation; no refereed source states these; its consumer TightBindingAlphaModel calls its identification "proposed in this roadmap (no external source)".
- **Scope.** Layers 0–2 are physics conventions and scalar ODE algebra (`metadata.toml`: math.MP) ported from a formalisation library; the README cites no published mathematical or physical literature.
- **Licence.** `Suggested.lean` reproduces names, binders, statements and three docstrings of `leanprover-community/physlib` (Apache 2.0; `Physlib/Cosmology/FLRW/Basic.lean`, `DeSitter.lean`, `FriedmannSolution.lean`, `Relativity/SpeedOfLight.lean`, `SpaceAndTime/Time/Basic.lean`).
- **Licence.** `nrs3-de-sitter`: repository, authors ("BACQM") and licence not stated in the README and not found.
- **Not tested.** Wording and arrangement were not checked against the `nrs3-de-sitter` files (3 of 17 locators).
