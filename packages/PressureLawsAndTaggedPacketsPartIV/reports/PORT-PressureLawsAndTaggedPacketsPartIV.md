# PORT-PressureLawsAndTaggedPacketsPartIV

- Branch: `roadmap/pressure-laws-and-tagged-packets-part-iv`, from `f022961` (the worker's supplier-additions commit).
- Head commit: `3406cbf` "PressureLawsAndTaggedPacketsPartIV: roadmap (README, Suggested.lean, metadata)".
- Files: `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIV/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed in this commit.

## Build

`lake build TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV.Suggested`:

    Build completed successfully (9298 jobs).

5 warnings, all `declaration uses 'sorry'`, at lines 77, 87, 129, 138 and 148 (the five theorems). There are no other warnings and no errors.

## Gate

    gate PressureLawsAndTaggedPacketsPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Dependency check (`gate --depcheck … --movable`):

    depcheck: 107 roadmaps, 490 edges, 0 problem(s)

It prints no UPWARD, CYCLE or moved line.

Section check (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartII (#8410 at fa88cf9); PressureLawsAndTaggedPacketsPartIII (#8415 at 16cd648); ArithmeticTensorProductFormula (#7719 at f8019b2); MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPacketsPartXII (#8367 at 496b84b); ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the ported README reports only two leads: SieveMethodsAndPrimePatterns §0.12 and LowRankRandomizedAndTensorApproximation §3.6, both "checked main". Both are false positives. They are the two supplier units that commit `f022961` puts on this branch (`### 0.12 counting by a tiling` at the end of SieveMethodsAndPrimePatterns Layer 0, and `### 3.6 The width increment along a polyhedral cone` at the end of LowRankRandomizedAndTensorApproximation Layer 3). I read both in the worktree. Neither is on origin/main yet.

## Draft pull request body

This roadmap serves three results that the formal assemblies of a machine-written manuscript and its Lean library reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It serves them through PressureLawsAndTaggedPackets, whose pressure laws, harvest, rebates and Gaussian coupons are hypotheses of that roadmap's statements, its destruction theorem among them. This Part IV proves those interface classes for setups built from costs over a scene. A *kit* of costs C prices reels of charged configurations along a horizon filter. Its setup has the ready reels (*stations*) as desks and takes heights from a tight credit on the monoid of stations. An *estate* makes its labs at the finite places those of arenas of C. For K Galois and C with arenas, the setup of such a kit has Probing, Grading, Angular and Sensors.

The other headline theorems:
- every setup with the pressure laws over a Galois field has the harvest. Its only analytic input is the qualitative prime number theorem: Chebotarev's density theorem is replaced by a pigeonhole over the Galois group and a recurrence over periods that starts from simultaneous Dirichlet approximation;
- every setup with the flow laws and Probing has the rebates;
- every setup with Sensors has Gaussian coupons, through lattice-point counts by tiles and tilings of rings of integers in Hartley coordinates;
- on slope sectors, the angular measure is the multivariate t law with two degrees of freedom and scale I/2, the mass of a sector is the chamber weight of its normals, and the fresh sector desk of a sector K on α has height 0 and entropy mass(K)·log#α.

`Suggested.lean` states the recurrence over periods and the three sector identities that can be stated at the pins. The interface instances cannot, because scenes, setups and costs are not in the pinned libraries. The roadmap adds two general sections to suppliers: counting by a tiling (SieveMethodsAndPrimePatterns §0.12), and the increment of the Gaussian width of a finite set along a polyhedral cone (LowRankRandomizedAndTensorApproximation §3.6).

## Roadmaps this one depends on that are still pull requests

PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartXI, PressureLawsAndTaggedPacketsPartXII, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII and MetricUltraproductsOfNormedRings. All are earlier than this roadmap in the merge order.

Some roadmaps are named without being suppliers. Each is an open pull request or a board package:
- the Summary names ZerosOfEllipticLFunctions and RankAndOrderOfVanishing as end goals (both open pull requests);
- SpectralPointsOfPlacedTensors appears only under "Compared only" (open pull request);
- the consumers in Downstream consumers are board packages: PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartX, ActivationOfProjectedProducts, SimultaneousArithmeticRealization, SimultaneousFeasibilityOfPrices, RestrictionSpacesOfStations, GlobalAndLocalRegisters, ObstructionToMixing and InterpolationAtRetainedPlaces.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form, so it is unchanged, byte for byte:
- the module docstring "target signatures" says the file is not the roadmap and names each headline that cannot be stated, with the carrier it lacks;
- it declares five headline theorems: 3.5(b) `isPeriodSource_mul_log`, 3.5(e) `exists_colour_period_cover`, 5.10(b) `lintegral_angular`, 5.10(g) `angular_eq_multivariateT` and 5.10(h) `angular_cutOut`;
- the definitions they need have real bodies: `IsPeriodSource`, `Mom`, `dir`, `slopeOf`, `angularConst`, `angular` and `cutOut`;
- there is no sorry'd data, no `set_option` and no `lemma`.

I found no headline that can be stated at the pins and is missing. The other headlines (2.3, 2.12, 3.6, 3.7, 4.9, 4.12, 5.10(f) and 5.11) need scenes, setups, costs, arenas, kits or frames, and none of these is in Mathlib or Tau Ceti.

Imports: `#min_imports`, run on a temporary copy of the file, reported "Imports are minimal, but can be normalized" (to the Tau Ceti module alone). The nine imports are kept, as specific Mathlib modules plus `TauCeti.Probability.Distributions.MultivariateT.Basic`. They exist at the pins (TauCeti `f98bd9c`, Mathlib `9a422c5`).

`#check @` pass: I appended `#check @name` for all twelve declarations to a temporary copy of the file, elaborated it once with the build command and then restored the file. I compared each elaborated type with its README statement:
- `IsPeriodSource`: `{A} → (A → ℝ) → Prop`, as in 3.5(b).
- `isPeriodSource_mul_log`: `0 < D`, `G : Set ℕ` of primes, `{p | p.Prime ∧ p ∉ G}.Finite`, as in 3.5(b).
- `exists_colour_period_cover`: `IsPeriodSource p`, `[Finite I]`, colouring eventually total, `0 < δ`, with `Fin n` standing for the finite J, as in 3.5(e).
- `lintegral_angular`: `[Fintype ι]` and `Measurable g`, as in 5.10(b).
- `angular_eq_multivariateT`: `[Fintype ι] [DecidableEq ι]`, constant `Γ((d+2)/2)/π^(d/2)` and `multivariateTMeasure 0 ((1/2)•1) 2`, as in 5.10(g).
- `angular_cutOut`: `[Fintype ι]`, any `Finset` of `StrongDual ℝ (Mom ι)`, as in 5.10(h).

No binder is lost and nothing changed.

## Supplier replacements and duplication removals

Each change below is recorded in Scope and ownership (its paragraph on 1.1, and its list "It cites and does not restate").

- **1.1(f), "ent(f) ≤ ent(g) when g(y) = g(y′) implies f(y) = f(y′)".** This is PressureLawsAndTaggedPacketsPartXI §0.15(c) (ent(h∘g) ≤ ent(g)) read through the factorisation f = h∘g. The clause is now carried as that citation, and the route sentence that proved it here is replaced by the factorisation. This applies the accepted review's small correction C03.
- **4.8(a), the packing and covering bounds of a tiling.** These are SieveMethodsAndPrimePatterns §0.12 for the family x_g = e(g); the hypotheses are identical, vol(T) = e^v by the definition of a tiling of volume e^v. Now that the unit stands in the supplier, 4.8(a) is marked "(SieveMethodsAndPrimePatterns §0.12 for the family x_g = e(g), cited)". Its route reads "(a) is cited", its status "(a) cited", and "their counts" is dropped from the ownership bullet.
- **Needs narrowed, now that the units stand in their suppliers.** This applies the accepted review's C02.
  - 4.8: "SieveMethodsAndPrimePatterns Layer 0" becomes "SieveMethodsAndPrimePatterns §0.12".
  - 5.10: "LowRankRandomizedAndTensorApproximation Layer 3" becomes "LowRankRandomizedAndTensorApproximation §§3.1 and 3.6", on the needs line and in the Layer 5 Dependencies paragraph.
- The accepted review's C01 (sign the citations of Parts II and III) was already applied in the red-team repair. Every citation of those parts carries its sign.
- **Summary.** The list of neighbours is cut from eight roadmaps to five: PressureLawsAndTaggedPackets, Parts II and III, DiophantineApproximationAndTranscendence and StandardDistributions. A sentence points to the supplier contracts for the rest. No claim was added.

**Duplication sweep.** I searched by object with `roadmaps grep` over main and all 476 open heads. The objects were: sources of periods, the angular measure, the multivariate t law, tight credits, the horizon filter, Hartley coordinates, the width increment, polyhedral cones, primes in windows, fresh and slope sectors, the flow laws, counting by a tiling, and kits and estates. I found no second owner.
- Hartley coordinates and the flow laws occur in Parts IX, XI and XII and in Part I. Part IX only cites the convention. Part XI §0.15 and Part XII §§0.2(e) and 0.4(b) are the owners cited here.
- "Angular measure" on main is a sphere measure in GeometricMeasureTheory, a different object.
- The multivariate t law is StandardDistributions §11.1, which is cited.

**Ownership against open pull requests.** Checked against all open heads with the tools; the brief gave the files of 108 of them. No declaration of `Suggested.lean` takes the fully qualified name of a declaration of another roadmap.

## The adversarial pass

The values were computed in this port by my own script (Python, standard library: sieve to 2·10⁵, Simpson quadrature).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: toll | p = 3, j = 0, −1, 2; the variant p^(−j)·log p at j = −1 | 1.098612, 1.098612, 0.122068; variant 3.295837 | toll capped at shift 0, as the 3.6 Check says | none |
| Conventions: W | x = log 10 | Σ_(p≤10) log p = 5.347108 = log 210 | true | none |
| 3.4(a) | t = log 10, x = 0, y = log 2 | primes 11, 13, 17, 19; Σ log p = 10.740497 = log 46189; e^(−t)·Σ = 1.074050 against limit 1 | consistent | none |
| 3.4(b) | t = log 10⁵, x = 0, y = log 2 | Σ_(10⁵<p≤2·10⁵) (log p)/p = 0.691733 against max(0, y − x) = 0.693147 | consistent | none |
| 3.4, y ≤ x | y = x; y < x | e^x − e^x = 0; empty window, 0 = max(0, y − x) | true (the maximum is needed) | none |
| 3.5(a) | I empty; one period p with ε ≥ p/2 and ε < p/2 | Q^0 = 1 forces y = 1, t = N ≥ M; every t within p/2 of pℤ; t = p/2 fails | true | none |
| 3.5(b), `isPeriodSource_mul_log` | D = 2, t = 20, δ = 0.1; G = ∅ | window 20952.22 < p ≤ 23155.79 holds 227 primes, least 20959; G = ∅ fails the cofiniteness hypothesis, and without it A = ∅ fails the second clause | true, hypothesis needed | none |
| 3.5(e), `exists_colour_period_cover` | I empty; n = 0 | I empty: the colouring hypothesis is false since atTop on ℝ is NeBot (vacuous); n = 0: "∀ x ∃ j : Fin 0" is false, so a witness has n ≥ 1 | not vacuous for nonempty I | none |
| 3.7 Checks | p = 2, N = 10 | err = 2^(1/10) − 1 = 0.071773; log 1.1 = 0.095310, log(2/1.9) = 0.051293 | true | none |
| 3.6(a) at m = 0 | any f | bound exp(0) = 1 ≥ every norm of a cell projection of a value of absolute value ≤ 1 | true | none |
| 1.1(b), I empty | no desks | Q = 0 = empty sum | true | none |
| 1.1(d), first clause, x = 0 | exact(d, f) ≤ reveals((d)_i) | Q = 0 ≤ 0·ent(f) | true | none |
| 1.1 Check, additivity | ℤ/3, indicator of 0 | f(1) = f(2) = 0 but f(1 − 1) = 1 and f(1 − 2) = 0: f(x − y) is no function of (f(x), f(y)) (script: False) | non-example confirmed | none |
| 1.1(f), new citation | f, g with g(y) = g(y′) ⇒ f(y) = f(y′) | f = h∘g with h on the image of g; Part XI §0.15(c) gives ent(h∘g) ≤ ent(g) | identical statement | carried as citation |
| 2.2(o), tight credits | trivial monoid {0}; additive B | m(0) ≤ 0 by superadditivity, so m(0) = 0; tight at 0 since B(0) < n·ε for large n; additive B forces m = B | true | none |
| 2.3 Checks: weight | N = ∅, N = {H}, H = e₁ (Part I §1.1: q₁ is the horizontal coordinate) | weight(∅) = √(2π)·E[g₁⁺] = 1; chamber of {H} empty, weight 0 | consistent with Part I §2.4 | none |
| 4.8(a), cited | s empty | 0 ≤ vol(B); the covering form forces B = ∅ (every point of B is within ρ of some e(g)) | true | marked cited |
| 4.8(c), Hartley determinant | ℚ(i), basis (1, i); ℚ | det ((1, 1), (1, −1)) = −2, square 4 = abs(disc(1, i)) = abs(−4); ℚ: det 1 = disc 1 | true | none |
| 4.8(c), box bounds (cited) | K = ℚ, c = 0, s = 100, r = 1 and 2 | #box = 101, log 101 = 4.615121; upper log 102 = 4.624973, log 104 = 4.644391; lower log 98 = 4.584967, log 96 = 4.564348 | true | none |
| 4.8(d) | #I = 2, r = 1; #I = 1; #I = 4 (n = 2) | 2π = 6.283185 ≤ 17.079468, lower exp(2gv − 1) = 6.283185 (equality); 2 ≤ 4.132731; ball of radius 2 in ℝ⁴: 78.956835 between 53.656733 and 291.708242 | true | none |
| 4.9 Checks | s = 1, g = 0; s = 2, g = 1; n = 1 | free(1) = −0.5 = gauge₀(1); gauge₁(2) = −0.306853 ≤ free(2) = −0.306853 ≤ 0.612846; Γ′(2) = 1 − γ = 0.422784 | true | none |
| `angularConst`, 5.10(g) | d = 0, …, 5 | quadrature 1, 0.5, 0.318310, 0.238732, 0.202642, 0.189977; Γ((d+2)/2)/π^(d/2) the same; (1/10)^(d+2) ≤ c ≤ (d+1)^(d+2) at each d (equality c₀ = 1 = 1^2) | true | none |
| `angular_eq_multivariateT` | t density at ν = 2, S = I/2 | Γ((d+2)/2)/((2π)^(d/2)·2^(−d/2)) = c_d; (1/ν)·xᵀS⁻¹x = ‖x‖², so the density is c_d/‖dir x‖^(d+2) | true | none |
| `lintegral_angular`, g = 1 | d = 0, 1, 2 | ∫ c_d(1 + r²)^(−(d+2)/2): 1.000000, 1.000000, 1.000000 (quadrature); √(2π)·E[g⁺] = 1 | true | none |
| 5.10(b), (d), (f) | d = 1, K = [−1, 1] | mass = 0.707107; √(2π)·∫_(cone) q₁ dγ = 0.707107; without √(2π): 0.282095 | true | none |
| `angular_cutOut` | ι empty with A = {λ·p_∗}, λ ≤ 0 and λ > 0; A = {0} | λ ≤ 0: 1 = √(2π)·E[q⁺] = 1; λ > 0: 0 = 0; A = {0}: 1 = 1 (the zero form is skipped) | true | none |
| 5.10(c), polar form | Jacobian of p = r·dir(x) | r^d, so c·r^(−(d+2))·‖dir x‖^(−(d+2))·r^d = r^(−2)·density of angular; equals ArithmeticTensorProductFormulaPartII §1.4(g) at n = d + 1 | true | none |
| 5.10(e), cone hypothesis | 0 ∈ N: N = {0}, U = {−1}, U′ = {−1, 1} in ℝ | actual difference 0.398942; formula 0.797885 | "nonzero" needed (faces are nonzero) | none |
| 5.11 Check | d = 1, two labels | (1/√2)·log 2 = 0.490129 | true | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §0.15 | yes, head 820666f | yes | (c): ent(h∘f) ≤ ent(f) for every map h, read through f = h∘g; (a), (d) unchanged |
| 4.8 | SieveMethodsAndPrimePatterns §0.12 | yes, on this branch (`f022961`) | yes | packing and covering bounds for a family x : G → E and a tile with unique g, in a normed additive group with a translation-invariant Borel measure; 4.8(a) is the case x = e |
| 5.10 | LowRankRandomizedAndTensorApproximation §§3.1 and 3.6 | §3.1 on main; §3.6 on this branch (`f022961`) | yes | §3.6: the limit for finite N of nonzero vectors, U ⊆ U′, U nonempty, and its form on every finite-dimensional real inner product space; used on Mom with N the normals |
| 2.2, 2.3, 2.12, 3.6, 3.7, 4.9, 4.12, 5.11 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2, 1.3, 3.6, 3.7, 3.8, 4.9 | yes, head 16cd648 (moved since the package's ceecbcd) | yes | re-read at the new head: 1.1(c) compactness; Arenas for C (1.2); 1.3(c); 3.6(a), (b); 3.7 mesh e_j·μ = p^(−j)·log p; 3.8 PrismAPI holds; 4.9(a), (c), (d) |
| 5.10 | ArithmeticTensorProductFormulaPartII §1.4 | yes, head 9ef0e35 (moved) | yes | (g): density Γ((n+1)/2)·π^(−(n−1)/2)·‖x‖^(−(n+1)) for n ≥ 1 |

## Unresolved

- **Who owns the interface instances.** PressureLawsAndTaggedPackets, at the head of its open pull request, places them in "planned Parts II and III" (Summary, Downstream consumers, Scope). It also says the formal library "gives no instance of WAPI". This roadmap, Part IV, states those instances, and it obtains WAPI from PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d). The accepted review read `prismAPI` and `wapi_of_prism` in the formal library at commit 25d68c0. This is Part I's text to correct, not this roadmap's; I left it unchanged here. The review put it as a question to the author.
- The two `roadmaps resolve` leads (SieveMethodsAndPrimePatterns §0.12, LowRankRandomizedAndTensorApproximation §3.6) resolve once commit `f022961` lands.
- The consumers in Downstream consumers are board packages, not yet roadmaps of the repository.
- Fingerprint changes: the supplier additions are new sections, and the README says a new section needs no entry. This commit changes nothing outside the new folder.
- Untrusted text: no instruction was found in the material read. The review file opens with an HTML comment naming its source, which is metadata.

## Filed text

| Filed section | Where in the roadmap | Row |
| --- | --- | --- |
| Scope, statuses, "Owned elsewhere", notation | Conventions (Sources and status, Numbering table §n → minor id n, Fields and places, Tests and flows), Scope and ownership, Exact supplier contracts | reworded. The filed Part I numbering (§§1–7, 10, 13, 15(b), 16) is followed to the sections Part I has at its head (§§1.1–2.12, 5.8). "Part II §§2–3" becomes PressureLawsAndTaggedPacketsPartII §§1.1–1.3. "Part III §§2(b), 6(a), 7, 9" becomes PressureLawsAndTaggedPacketsPartIII §§1.2, 3.6, 3.7, 4.9. "ArithmeticTensorProductFormulaPartII §1" becomes its §1.4 |
| §1 | 1.1 | reworded. (c) is cited: PressureLawsAndTaggedPacketsPartXI §0.15(a), the identical statement. In (f), the composition, constant, pair, product and triangular clauses are cited: PressureLawsAndTaggedPacketsPartXI §0.15(c), (d), identical. The factorisation clause is cited from the composition law (this port; f = h∘g). Nonnegativity is cited from PressureLawsAndTaggedPackets §1.8. The third clause of (d) is kept as filed: it is more general than §0.15(b), which asks starts ≥ 0 and u = exact(d, f) |
| §2 (construction, (a), (b)) | 2.2 (definitions, (a)); (b) moved to 2.12(a) | reworded; moved (2.12(a) needs the four classes of 2.3) |
| §3 (a)–(d) | 2.3 (a)–(d) | reworded |
| §4 | 3.4 | reworded. The hypothesis "Part I §15(b)" is carried as the qualitative prime number theorem, which Mathlib `Chebyshev.tendsto_theta_div_atTop` proves. The statements are as filed |
| §5 (a)–(e) | 3.5 (a)–(e); `IsPeriodSource`, `isPeriodSource_mul_log`, `exists_colour_period_cover` | reworded |
| §6 (a), (b) | 3.6 (a), (b) | reworded. "ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups §1.1" is cited as IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 (nested under ShortGRH) |
| §7 | 3.7(a) | reworded |
| §8 (a)–(d) and its addition | 4.8 (a)–(d); addition at SieveMethodsAndPrimePatterns §0.12 | (a) cited: SieveMethodsAndPrimePatterns §0.12 for x_g = e(g), identical (this port). The box bounds of (c) are cited: PressureLawsAndTaggedPacketsPartXII §0.4(b), identical. (b), (d) and the rest of (c) are reworded. The filed addition "to SieveMethodsAndPrimePatterns §0.11a" was placed as the unit §0.12 at the end of that Layer 0, after §0.11a, which already exists on main; the citation follows it there |
| §9 | 4.9(a) | reworded. The filed "Part I §7 (its Status) and §16(d)" (a place found for Galois F) is carried in the route of 4.9(b) as PressureLawsAndTaggedPacketsPartIII §3.6(b) |
| §10 (a)–(f) and its addition | 5.10 (a)–(f); addition at LowRankRandomizedAndTensorApproximation §3.6 | reworded. The filed addition "to LowRankRandomizedAndTensorApproximation §3.1" (in that section's notation) was placed as the unit §3.6 at the end of Layer 3, citing §3.1; 5.10 cites §§3.1 and 3.6. "Part I §§1, 5(c)" becomes PressureLawsAndTaggedPackets §§1.1, 2.4 |
| §11 | 5.11(a), with the comparison with Theorem 3.24 | reworded. "MetricUltraproductsOfNormedRings §5" (in §3) follows the compactness theorem to MetricUltraproductsOfNormedRings §4.3 |
| Why it matters (end goal) | Summary, first two sentences | reworded; the end goals and the chain through PressureLawsAndTaggedPackets as filed |

The statuses are as filed: T1 for §§1, 4, 5, 8(a)–(c) and 10; T2 for §§2, 3, 6, 7, 8(d), 9 and 11, and for the bounds on c. No filed statement is corrected, dropped or weakened.

## Beyond the filed text

The package added these, and they are carried unchanged:
- Conventions: witnesses for the toll, W and c_d, junk values, and two words with other meanings.
- 1.1(o), the order calculus.
- 2.2: the API bullets and (o), the existence of a horizon and of tight credits, stated as targets (the filed text gives them in prose).
- The clauses without WAPI or the prism statement: 2.2(c), 2.12(b), 3.6(c), 3.7(b), 4.9(b) and 5.11(b).
- 4.12, every interface for the setup of a kit.
- 5.10(g), angular is the multivariate t law and c_d = Γ((d+2)/2)/π^(d/2), and 5.10(h), angular of a cut-out set as a chamber integral.
- The Checks of every section.
- The comparisons with AnalyticNumberTheoryPartI §0.8 and ExplicitPrimeCounting Layer 7.
- The `Suggested.lean` declarations.

This port adds no new statement. It changes only citations: 1.1(f) and 4.8(a) are marked cited, and two needs lines are narrowed. The Summary is trimmed.

## Doubts about the filed text

- None about the truth of any filed statement: the pass above found no counterexample.
- One mismatch of numbering, not a slip I corrected. The filed text cites PressureLawsAndTaggedPackets by a numbering (§§1–7, 10, 13, 15(b), 16(d)) that Part I's README at its head does not have; its sections are 1.1–5.8. As in the package, each citation is carried to the section with that subject. "Part I §15(b), proved there without hypothesis" corresponds to no section of Part I at its head, so the qualitative prime number theorem is cited from Mathlib.


Pull request: #8422 (roadmap/pressure-laws-and-tagged-packets-part-iv at 3406cbf)
