# PORT-PressureLawsAndTaggedPackets

Port of `packages/PressureLawsAndTaggedPackets` into `TauCetiRoadmap/PressureLawsAndTaggedPackets/`
(`README.md`, `Suggested.lean`, `metadata.toml`).

- **Branch:** `roadmap/pressure-laws-and-tagged-packets`, from `8c9484b`.
- **Head commit:** `b527f100380018caa4ca8cc4e0d89dd7a58110ff`
  ("PressureLawsAndTaggedPackets: roadmap (README, Suggested.lean, metadata)"). Nothing outside the
  folder changed, and the working tree is clean.
- **Build** (`lake build TauCetiRoadmap.PressureLawsAndTaggedPackets.Suggested`):
  `Build completed successfully (10656 jobs).` There are 8 warnings, all "declaration uses `sorry`".
  They are the 8 theorems, at lines 168, 174, 183, 215, 223, 232, 328 and 334. There are no errors and
  no other warnings.
- **Gate:** `gate PressureLawsAndTaggedPackets: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
  (note: `section check: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)`).

## Draft pull request body

Adds the roadmap PressureLawsAndTaggedPackets. It builds a calculus of pressure laws and tagged
packets aimed at the zeros of Dedekind zeta functions. The calculus comes from a machine-written,
unrefereed manuscript and its formal library. The roadmap writes the calculus in three parts: a
setting, the interfaces it states as hypotheses, and an analytic half that is proved for every
number field.

- **Setting and interfaces.** The setting runs from scenes, frames and their cells, with a Gaussian
  measure Λ on momentum spaces, through signal models over `ℂ_p`, rings of two-sided ghost sequences
  and worlds, to setups of desks over a number field and batches of tagged signals. Over this
  setting the roadmap states the interfaces as conditions on setups, with every quantifier:
  - the world rules;
  - the pressure laws, harvest and rebates;
  - Gaussian coupons and engines;
  - caps, the coarse input, calibration and destruction;
  - the packet estimates.

  It also proves that the pressure laws and rebates give caps.
- **The completed zeta function as a measure.** For every number field `K` of degree `n`, the degree
  map pushes the theta weight on pairs (fractional ideal, archimedean logarithms) forward to a
  measure on ℝ. Its two-sided exponential moments give an entire function `ξ_K`. This `ξ_K` equals
  `2^(−n)` times the entire completion of Tau Ceti's Dedekind zeta record. So "every zero of `ξ_K`
  lies on `Re s = 1/2`" is the extended Riemann hypothesis for `K`.
- **An explicit formula for indicator weights.** The roadmap proves a closed-form explicit formula
  for the zeros of `ξ_K` against indicator weights. As a consequence, for a totally complex field
  and a band `(a, b)` with `b ≤ 2a`, the four-corner kernel is `2n` times an explicit target.
- **A zero criterion.** The zeros of `ξ_K` lie on the line exactly when a four-corner kernel grows
  more slowly than every exponential. An upper bound alone suffices, and so does a lower bound when
  `ξ_K` has no real zero.
- **Shadows.** A shadow places the zeros of `ξ_ℚ` and `ξ_K` on the line, and its height is
  nonnegative.
- **Conditional theorems.** Under the interfaces, the roadmap proves the merge inequality,
  calibration and destruction. Destruction yields `abs(θ(e^x) − e^x) ≤ C e^(x/2)(1 + x)²`.

The instances of the interfaces are outside the roadmap, and no section states a Riemann hypothesis
outright.

## Roadmaps this one depends on that are still pull requests

- **RankAndOrderOfVanishing** (§4.1, the prime count `P(σ)` and its clause (b),
  `RiemannHypothesis ⇒ P(1/2)`). It is a new-folder pull request. It is cited in the Conventions, in
  2.11 and 3.8, and under "From TauCetiRoadmap.RankAndOrderOfVanishing".
- Every other supplier is on main:
  - LFunctions §§1.2 and 3.5;
  - ZerosOfLFunctions §§0.2, 1.4, 5.6a and 6.5;
  - RiemannHypothesisStatementsAndConsequences §§9.3 and 9.5.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form:
- it states the headline theorems that are statable at the pins, and only the definitions they need;
- it has no padding, no sorry'd data and no `set_option`;
- its docstring names destruction (§5.8), §2.13, §5.2, §5.5 and §5.7 as not statable, and lists the
  Layer 1–2 carriers they lack.

I added no headline: no further headline is statable at the pins. Two changes were made to the file,
both from the accepted review:
- **N03:** `Shelf` was renamed `OnShelf`, so that it no longer shares a name with Mathlib's root
  `Shelf` in `Mathlib.Algebra.Quandle`. The README entry in 5.1 follows the new name.
- **N02:** every proof field now has a docstring: `Band.pos`, `Band.lt`, the five fields of
  `OnShelf`, the two of `Gaps`, the four of `Amount` and the three of `Shadow`.

The imports are unchanged: 9 Mathlib modules and 3 `TauCeti.*` modules, all present at the pins.

**Signature check.** I put `#check @name` for all 41 declarations (46 names with the fields of
`Band`) in a scratch copy and elaborated it once with the build command. The same scratch also
checked the 69 Mathlib and Tau Ceti names the README cites, using temporary imports. I then removed
the scratch block and the temporary imports and rebuilt. Results:
- every type elaborated, with no error;
- `K`, `[Field K]` and `[NumberField K]` appear in every type that uses `K`;
- `kernel_self_eq_target` keeps `[IsTotallyComplex K]` and `A.b ≤ 2 * A.a`;
- `Shadow.height_nonneg` and `Shadow.zerosOnLine` carry no Galois hypothesis, as 5.4 and 5.6 state;
- `zerosOnLine_of_one_sided` has the disjunctive hypothesis of 4.4(b).

The only change against the worker's signature list is the name `OnShelf`.

The one library name not elaborated is
`TauCeti.hasLaplace_toMeromorphicNFOn_or_exists_rightmost_real_pole_of_ae_le_exp`, because its
module has no build output in this worktree. I read it at the pin instead:
`TauCeti/Analysis/LaplaceTransform/Meromorphic.lean:191`, namespace `TauCeti`. Its conclusion is
"pole-free, or a rightmost real pole with negative real trailing coefficient". 4.4 uses exactly
that.

## Supplier replacements and duplication removals

**Removals.** None. Nothing in the package restates a supplier, and nothing was deleted.

**Citations added or sharpened:**
- **3.6, route of (e)** (review C03). `ζ_ℚ = ζ` on `Re s > 1` is now cited as Tau Ceti
  `TauCeti.LFunctions.dedekindZeta_rat_eq_riemannZeta`
  (`TauCeti/NumberTheory/LFunctions/DedekindZeta/Rat.lean:50`). The name is also on the `*Needs:*`
  line of 3.6 and under "From Tau Ceti".
- **"From TauCetiRoadmap.LFunctions", §1.2.** The bullet now states the inversion formula
  `θ_L(y) = covol(L)⁻¹ N(y)^(−1/2) θ_(L^∨)(y⁻¹)`. It names its Tau Ceti realisation,
  `TauCeti.LFunctions.latticeTheta_inv` (`TauCeti/NumberTheory/LFunctions/Theta/Inversion.lean:111`),
  in place of the bare name.
- **Scope, ClassicalArithmeticCompletion §5.0.** That section's admissible-weight explicit formula
  specialises, at the trivial character and the weight `u ↦ max(sinh((log(1/x) − u)/2), 0)`, to
  `−x^(−1/2)` times 3.7. I recomputed this: `Φ_F(s) = −(cosh(Tw) − cosh(T/2))/(s(1 − s))` with
  `w = s − 1/2` and `T = log(1/x)`, which is `−x^(−1/2)(x^s + x^(1−s) − 1 − x)/(2s(1 − s))`. The weight
  is admissible there. So 3.7 is a kept variant, and the scope now says in one clause how it differs:
  its zero sum converges absolutely, its archimedean terms are the closed forms `arch_k`, and it is
  the form Layer 4 reads.

**Duplication sweep, by object.** I searched main and all open roadmap pull requests with
`roadmaps grep` for:
- four-corner kernels, glass functions, the theta weight on (ideal, logarithm) pairs and the measure
  form of the completed zeta function;
- two-sided ghost sequences, Teichmüller lifts of `p`, signal models, pressure laws, Hartley
  coordinates, tagged packets, momentum spaces and the root discriminant logarithm.

No other roadmap owns any of them. The hits are unrelated objects:
- the four-corner Cantor set of ProjectionsSlicesAndKakeya;
- a "theta weight" of divided weights in ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties;
- the barotropic pressure laws of fluid dynamics;
- momentum spaces in quantum field theory.

I also read the closest roadmaps:
- **ZerosOfEllipticLFunctions** (open). Its Layer 3 and §5.3 own tent sums over primes and a zero
  criterion for pole-free records. 4.4 here is about sums over zeros of `ξ_K`, the Dedekind zeta
  function having poles. That is a different object, so nothing changed.
- **RankAndOrderOfVanishing** (open). It owns `P(σ)`, which is cited here.
- **RiemannHypothesisStatementsAndConsequences** (§§8.4a, 9.3, 9.5 and 9.9), **ZerosOfLFunctions**,
  **LFunctions**, **ClassicalArithmeticCompletion** (§5.0), **PositivityOfDirichletSeriesWithKernels**
  (§§6.3–6.4), **GeneralizedRiemannHypothesisFromWindowBounds** (§§5.1–5.2) and
  **AnalyticNumberTheoryPartI** (§2.42). Each is cited for what it owns, and none states this
  roadmap's objects.

This roadmap therefore owns its objects. Ownership against the open pull requests was checked with
the tool's index of all 405 heads, which includes the 66 listed checkouts.

## Fixes made on reading the README as an upstream reviewer

1. **3.4 route, local finiteness of haar_K.** The old text read "`Θ* ≥ 1` where `deg ≤ −1`, and 3.3
   at `s = 2`" as giving local finiteness everywhere. It does not: for `deg > −1` the density `Θ/Θ*`
   is only bounded by `1`, on a set of infinite measure. The route now reads: haar_K is finite on
   `[−2, −1]`, because `Θ/Θ* ≤ Θ` there and 3.3 applies at `s = 2`; it is then locally finite by
   the translation invariance proved just before.
2. **3.4 route, exponential moments of the charge.** The old text deduced "every exponential moment"
   from `e^(st) ≤ e^(2t)` for `s ≤ 2`, which covers only `s ≤ 2`. The route now cites 3.3 at `s`
   itself for real `s > 1`.
3. **3.6 route of (e).** The step `ζ_ℚ = ζ` is now cited (C03 above).
4. **Opening sentence.** The roadmap is now named by its mathematics: "a calculus of pressure laws
   and tagged packets aimed at the zeros of Dedekind zeta functions". Its provenance stays in the
   next clause, a machine-written, unrefereed manuscript and its formal library. This adds no claim.
   The opening overview was otherwise already in the required shape and order: Summary, Conventions,
   Layers 1–5, Worked examples, Downstream consumers, Scope and ownership, Exact supplier contracts,
   References. Its long first paragraph was reflowed.

**Remarks of the accepted review (REV-PKG):**
- **C01, C02, C04 and N01** were already in the package, applied by the red-team repairs, and I
  confirmed each in the text:
  - 2.10 has `0 < fee` in both modes;
  - 1.9 places `PowerTag` in Sharp/Batch.lean;
  - 4.4(b) has the upper-bound case without the real-zero hypothesis;
  - 1.10 has the bound `e^w/2`.
- **C03, N02 and N03** were applied here.
- **The review's first question** (whether 5.6 needs Galois) was settled by the round-1 red-team
  repair, which removed the hypothesis.
- **The second question** (2.8–2.10 and 2.12 are used by no theorem here) is a design choice I keep:
  these sections are the interfaces that Parts II and III prove instances of.

## Dependency and section checks

```text
depcheck: 64 roadmaps, 230 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the ported README finds no cross-roadmap citation and no Lean name that
exists nowhere.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | LFunctions §1.2 | yes, main ("1.2 The theta series of a lattice with one parameter per infinite place") | yes: `latticeTheta_inv`, which Tau Ceti has at the pin | |
| 3.4 | LFunctions §3.5 | yes, main | yes: the completed Dedekind zeta function and its residue | |
| 3.4, 3.5 | ZerosOfLFunctions §0.2 | yes, main ("0.2 The entire completion") | yes | |
| 3.5 | RiemannHypothesisStatementsAndConsequences §§9.3 and 9.5 | yes, main (nested under RiemannHypothesisForDirichletLFunctions) | yes | |
| 3.6 | ZerosOfLFunctions §§5.6a and 6.5 | yes, main | yes: the closed strip and ordinate summability; the edges | |
| 3.7 | ZerosOfLFunctions §1.4 | yes, main | yes: the digamma function and the logarithmic derivatives of the gamma factors | |
| 2.11, 3.8 | RankAndOrderOfVanishing §4.1 | yes, at the head of #7620 (new folder) | yes: `P(σ)` with one constant on `[1, ∞)`, and (b) `RiemannHypothesis ⇒ P(1/2)` | still a pull request |

I verified all 18 Tau Ceti names under "From Tau Ceti", and `TauCeti.LFunctions.latticeTheta_inv`, at
the pin with their namespaces, by `#check` or by reading the file. I verified all Mathlib names by
`#check`.

## Adversarial mathematics pass (values computed this round)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, residue witness | `ℚ(i)`: `r₁ = 0`, `r₂ = 1`, `h = 1`, `w = 4` | `2^1·1·1/4 = 1/2`; `√4·Γ_ℂ(1)·π/4 = 2·(1/π)·(π/4) = 1/2` | equal | none |
| 1.1 cells | `{q₁ > a}`, `a > 0`; `{q₁ > 0}` | the first is the cut by `(−e₁, −a)` with `c = −a ≠ 0`, so it is a cell; the second needs `c = 0` on a set containing `0`, and no half-space `{⟨x,·⟩ < c}` with `c < 0` contains it | Check true | none |
| 1.2 Λ | band `(1, 2)`; scaling by `t`; no `√(2π)` | mass `1/a − 1/b = 1/2`; moment `∫₁² c·c⁻² dc = log 2 = 0.6931`; `Λ({q₁ > tc}) = 1/(tc)`; without `√(2π)`: `0.5/2.5066 = 0.1995` | true | none |
| 1.4 ghost sequences | `ϖ(−k) = π_k`, `ϖ(j) = p^(p^j)`; `ξ = p − ϖ` | `ϖ(0) = π₀ = p`; `ghost₁(ξ) = p − p^p ≠ 0`; `|π_k| = p^(−1/p^k) < 1`, `δϖ = 0` | `ϖ ∈ A_inf`, Check true | none |
| 1.10 cube | `i ∈ ℚ(i)` | `har = ±1`; `Cube(w) ⇔ e^w ≥ 2` | true | none |
| 1.11 edge | refBand; scaling by `c` | `(0 + 0.270310 + 0.366204)/2 = 0.318257`; the `log c` coefficient is `−a⁻¹ + b⁻¹ + μ = 0` | true | none |
| 1.11 target | `ℚ(i)`, `ℚ` at refBand | `(1/3)(−0.860973 + 0.202733) + 0.318257 = 0.098844`; `ℚ`: `(1/3)(−1.207547 + 0.405465) + 0.318257 = 0.050896` | Checks true | none |
| 2.4 weight, flankFee | `N = ∅`, `{e₁}`, `{−e₁}`; `±e₁` | `√(2π)·E[g₁⁺] = 1`; empty chamber `0`; `{q₁ > 0}` gives `1`; `(1 ± 1)/2` | true | none |
| 2.5 `E_a` | `g = 1`, `g = x` | `∫ a e^(−ax) = 1`; `∫ a x e^(−ax) = 1/a` | true | none |
| 2.7 overlap | `A = B`, `r = 1`; `b_A ≤ a_B` | `1/a − 1/b = μ_A`; `1/a_B − 1/b_A ≤ 0`, so `0` | true | none |
| 2.8 span | `g = 0`, `1` | `2⌈0.25⌉ = 2`; `2⌈1.847⌉ = 4` | true | none |
| 2.11 Caps | `K = ℚ`, `m = 0`, integer signals with `abs(y) ≤ e^w/2` | at most `e^w + 1` values; `log(e^w + 1) ≤ w + e^(−w)`, so `T = 1` suffices | consistent | none |
| 3.1 moves | `x ∈ K^×` acting on `(J, y)` | `Δdeg = −log abs(N x) + Σ m_w log abs(x)_w = 0`; `Θ(x·(J, y)) > 0 ⇔ x ∈ J` | invariant; `Θ* > 0` | none |
| 3.3 Mellin | real place; complex place; `ℚ`, `s = 2` | `∫ e^(sy − πe^(2y)) dy = Γ_ℝ(s)/2`; `∫ e^(2sy − 2πe^(2y)) dy = Γ_ℂ(s)/4`; `2^(−r₁−2r₂) = 2^(−n)`; `(1/2)·π⁻¹·π²/6 = π/12 = 0.2618` | true | none |
| 3.4 theta inversion | parameters `m_w e^(2y_w)`; dual via `z ↦ 2 conj z` | covolume `2^(−r₂)abs(d)^(1/2)N(J)`, `N(y′)^(1/2) = 2^(r₂)e^(Σ m y)`, product `e^(−deg)`; dual term `abs(2x′)²/(2e^(2y)) = 2e^(−2y)abs(x′)²` | `(Θ* + 1)(J, y) = e^(−deg)(Θ* + 1)(J′, −y)` | none |
| 3.4 local finiteness | `deg ∈ [−2, −1]`; `deg > −1` | `Θ* ≥ e − 1 > 1` there, so haar ≤ `e^4 ∫ e^(2t) dcharge`; for `deg > −1` only `Θ/Θ* ≤ 1`, on infinite measure | the old route was incomplete | route fixed |
| 3.4 moments | real `s = 3` | `e^(3t) ≰ e^(2t)` for `t > 0`; 3.3 at `s = 3` is finite | the old route covered only `s ≤ 2` | route fixed |
| 3.4 pole | `ℚ`, `ℚ(i)`, `ℚ(√−3)`, `ℚ(√2)` | `2^0·1/2 = 1/2`; `2^(−1)/4 = 1/8`; `2^(−1)/6 = 1/12`; `0.881374/2 = 0.4407` | Checks true; `ξ(1) = 2^(−n)·`residue | none |
| 3.4 `ξ = 2^(−n)·`entire completion | polar polynomial at the pin | `polarOrder = δ₀ + δ₁`, so `X(X − 1)`; `ξ = s(s − 1)∫e^(st)dcharge = 2^(−n)s(s − 1)Λ_K` | statement and Lean agree | none |
| 3.5 | `Z(K) ⇔ ERH` | gamma factors have no zero or pole on `Re s > 0`; `ERH = ZeroFreeRightOf (1/2) (dedekindZetaC K)`; symmetry `s ↦ 1 − s` | both directions | none |
| 3.6 closed form | totally real; totally complex; `ℚ(i)`, `s = 2` | `e^(Cs)(Γ(s/2)/2)^n = 2^(−n)abs(d)^(s/2)Γ_ℝ^n`; `e^(Cs)(Γ(s)/2)^(n/2) = 2^(−n/2)abs(d)^(s/2)(2π)^(−sn/2)Γ^(n/2)`; `π^(−2)/2 = 0.0507` | true | none |
| 3.6(e) | `s ∈ (0, 1)` | `s(s − 1) < 0`, `Γ_ℝ > 0`, `ζ < 0`, product `> 0` | true; `ζ_ℚ = ζ` now cited | C03 |
| 3.7 explicit formula | `x = 1`; `ℚ`, `x = 1/2`; `ℚ`, `x → 0`; `ℚ`, first 10 zeros | both sides `0` at `1`; right side `−0.346574 + 0.430486 − 0.130812 = −0.046900`; limit `−1 − γ/2 + ½log 4π = −0.023096 = −S/2`; left side from 10 zeros `≈ −0.0451`, with a tail of order `10⁻³` | consistent | none |
| 3.7 `arch₁` | closed form; `x = 0.37` | `Σ_(m≥2) x^m/(m(m − 1)) = x + (1 − x)log(1 − x)`, so `arch₁ = x log x + (1 − x)log(1 − x)`; `−0.367873 − 0.291082 = −0.658955` | true | none |
| 3.7 wrong `C_ℚ` | `log 2π` in place of `log π` | `−0.346574 + 0.603774 − 0.130812 = 0.126388` | Check true | none |
| 3.7 Galois form | `f g` primes over `p` | `Σ_i f g log p·max(p^(−fi) − x, 0)` equals the `c_K(p, j)` sum | true | none |
| 3.7 against ClassicalArithmeticCompletion §5.0 | the weight `max(sinh((T − u)/2), 0)` | `Φ_F(s) = −x^(−1/2)(x^s + x^(1−s) − 1 − x)/(2s(1 − s))`; prime term `−x^(−1/2)·ramps` | a kept variant | scope clause |
| 4.1 kernel | four corners; shift | `flash_A(z)·e^(−t(1−z))flash_B(1 − z)·e^(t/2) = toll·e^(t(z−1/2))`; `abs(flash) ≤ 2 max(1, 1/a)` | true | none |
| 4.2 glass | `z ↦ 1 − z` | `x·L(y/x) = Σ(x^(1−z)y^z + x^z y^(1−z) − x − y)/(2z(1 − z)) = glass` | true | none |
| 4.3 short bands | `ℚ(i)` at refBand; general totally complex | `−2(−0.135155 + 0.573982 − 0.636514) = 0.395374 = 4·0.098844`; symbolically `nμ(R − log 2π − γ) + 2μℓ + 2n·edge = 2n·target` | true | none |
| 4.3 hypotheses | `ℚ` at refBand; `ℚ(i)` at `(1, 3)`; `b = 2a` | `L_ℚ(2/3) = −0.135155 + 0.286991 − 0.185954 = −0.034118`, kernel `0.068236`, against `2·0.050896 = 0.101793`; the ramp at norm 2 is `log 2/6 = 0.1155`, lowering the kernel by `0.2310`; at `b = 2a` the ramp is `max(1/2 − 1/2, 0) = 0` | both hypotheses needed; boundary fine | none |
| 4.4 | real zero `z = 3/4`; (c) at `σ = −2`, `0.5`, `2` | `e^(t/4)`, transform `1/(s − 1/4)`; `G ≤ Ct/3`; `abs(G) ≤ 2Ct`; `G ≥ −Ct/3` | the upper bound needs no hypothesis; the lower bound needs no real zero | none |
| 5.1 shelf | refBand, `D ≥ 10`; `(1, 3)` | `1/D ≤ 1`, `3/2 ≤ D`, `1/2 ≥ 1/D`, `3/2 ≤ 2`; `3 > 2` | Check true | rename `OnShelf` |
| 5.4 | `t = {τ}`, `f = (m, 1)`, `c ∈ {0, 1, −1/n}` | Amount with `M = m + 1`, `τ ≥ 10 log 2`; `m[c·k_K + (1 − c)k_ℚ] ≥ −Bτ`; `k_K ≤ nBτ + (n + 1)E` | true for every `K` | none |
| 5.6 | `t = ∅`; on the line | `down + H ≥ 0`; `toll(A, A; z) = abs(flash_A(z))²/abs(z)² ≥ 0`, so `down ≥ 0` under `Z(K)` | consistent (the wash step is the route's) | none |
| 5.7 | calibration fails | `down = n m² target` (4.3); `n·excess < down − nε·dev ≤ down − nε`; Fade at `t = ∅` bounds `dev` | the route closes | none |
| `explicit_formula` (Lean) | `x = 0` | excluded by `0 < x` (`0^z` junk) | hypothesis present | none |

## Unresolved, and notes for the worker

- **RankAndOrderOfVanishing.** It is still an open new-folder pull request (#7620) and is not in
  the merge order. The dependency check reports no problem with the citation. The merge-order
  paragraph should name it as a supplier that must reach main first.
- **Open revision #3027.** It changes RiemannHypothesisStatementsAndConsequences, ZerosOfLFunctions,
  ClassicalArithmeticCompletion, PositivityOfDirichletSeriesWithKernels,
  GeneralizedRiemannHypothesisFromWindowBounds and AnalyticNumberTheoryPartI. The overlap report
  finds no id that this roadmap cites dropped by it, so no citation needs to change.
- **Open questions carried over from the accepted review:**
  - a licence note for the human reviewers: the names, fields and statements of `OnShelf` (formerly
    `Shelf`), `Gaps`, `Amount`, `Shadow`, `down`, `Hue`, `charge`, `haar`, `pole`, `ray`, `xi`,
    `glass` and `kernel` follow openai/math, which is Apache-2.0;
  - it is not verifiable whether the Layer 2 interfaces are jointly satisfiable. 5.2, 5.5, 5.7 and
    5.8 are conditional statements whose hypotheses no roadmap shows to hold.
- **Summary length.** The opening overview runs to about 530 words with its code spans. That is
  slightly over the guideline of about 500, given four headline theorems and four neighbours.
- **Suspicious text.** None: no source, review or roadmap text read as an instruction.


Pull request: #7656 (roadmap/pressure-laws-and-tagged-packets at b527f10)
