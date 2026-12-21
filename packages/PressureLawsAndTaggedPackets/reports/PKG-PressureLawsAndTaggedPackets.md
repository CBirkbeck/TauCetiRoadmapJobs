# PKG-PressureLawsAndTaggedPackets: package report

**Deliverables.**
- `packages/PressureLawsAndTaggedPackets/README.md`: the accepted design, expanded.
- `packages/PressureLawsAndTaggedPackets/Suggested.lean`: the acceptance test.
- `packages/PressureLawsAndTaggedPackets/metadata.toml`: `topic = "math.NT"`, `core = true`, as for
  LFunctions and ZerosOfLFunctions on main.
- `packages/PressureLawsAndTaggedPackets/additions.json`: `{"additions": []}`. The plan has
  `"gaps": []`, so there is no `additions/` folder.
- `packages/PressureLawsAndTaggedPackets/sources.toml`: unchanged. Its sources, locators and
  `cited_for` lists still match the README; recomputed per section below.
- This report.

`design/plan.json` is unchanged.

## Headline theorems

I listed these before writing `Suggested.lean`. Eight are stated. One headline (destruction) and the
three Layer 5 steps feeding it cannot be stated at the pins.

| headline | README | status | Lean |
|---|---|---|---|
| The completed zeta function as a measure: `ξ_K = 2^(−n)·` entire completion of `dedekindZetaData K` | 3.4 | stated | `xi_eq_entireCompletion` |
| `Z(K)` holds exactly when `NumberField.ExtendedRiemannHypothesis K` holds | 3.5 | stated | `zerosOnLine_iff_extendedRiemannHypothesis` |
| Explicit formula for indicator weights, every `K`, `0 < x ≤ 1` | 3.7 | stated | `explicit_formula` |
| Diagonal kernel on a short band over a totally complex field is `2n·target` | 4.3 | stated | `kernel_self_eq_target` |
| Zero criterion: `Z(K)` iff the kernel is bounded iff it grows subexponentially | 4.4(a) | stated | `zerosOnLine_tfae` |
| One-sided zero criterion when `ξ_K` has no real zero | 4.4(b) | stated | `zerosOnLine_of_one_sided` |
| A shadow places the zeros of `ξ_ℚ` and `ξ_K` on the line (every number field) | 5.4 | stated | `Shadow.zerosOnLine` |
| Over a Galois field a shadow has nonnegative height | 5.6 | stated | `Shadow.height_nonneg` |
| Destruction | 5.8 | not statable | see below |

**Why destruction is not statable.** Its hypotheses and conclusion range over setups over a number
field (1.9), so it needs the carriers below. None exists at the pinned Mathlib or Tau Ceti, and none
is a simple definition:
- worlds (1.5) built from signal models over `ℂ_p` (1.3) and rings of two-sided ghost sequences (1.4);
- tests, flows and the flow laws (1.6–1.8);
- desks, tags and batches with their excess (1.9–1.10);
- the interfaces of Layer 2: world rules, pressure laws, harvest, rebates, caps, the coarse input and
  calibration.

Defining them would make the Lean file a catalogue of Layers 1 and 2, which the acceptance test must
not be. The same lack blocks:
- the merge inequality `Coarse(κ) ⇒ Fade(κ)` (5.2);
- shadows from fading (5.5);
- calibration (5.7).

The module docstring of `Suggested.lean` names these four and what they lack.

Not stated, though statable, because they are not headlines:
- the pole formula (3.4);
- `Z(ℚ) ⇔ RiemannHypothesis` (3.5): the composite of `zerosOnLine_iff_extendedRiemannHypothesis` with
  Tau Ceti's `NumberField.extendedRiemannHypothesis_rat_iff`;
- 4.4(c), a corollary of (a) and (b);
- 3.8: its content is RankAndOrderOfVanishing §4.1(b).

**Definitions added to make the headlines statable,** all with real bodies (no sorry'd data). Each is
named in the README section that defines it:
- Conventions and 1.11: `Band`, `Band.ell`, `Band.mu`, `Band.shift`, `Band.edge`, `refBand`, `target`;
- 3.1–3.2: `deg`, `thetaWeight`, `thetaSum`, `charge`, `haar`, `pole`, `ray`, `xi`, `Spectrum`,
  `ZerosOnLine`;
- 3.7: `arch`, `ramps`;
- 4.1: `glass`, `kernel`;
- 5.1 and 5.3: `Shelf`, `Gaps`, `Ready`, `Amount`, `Hue`, `bandAt`, `ping`, `ideal`, `energy`,
  `pairSum`, `down`, `Shadow`.

## Review note applied (REV-DESIGN~2, accepted, 0 findings)

**C01.** All three locators are corrected in the README:
- 1.3 cites Spectrum/Model.lean for Model, Word and Model.Symbol, not Spectrum/Test.lean.
- 2.7 cites the overlap as `Band.overlapMu` in Analytic/Local.lean.
- 4.2 cites `glass_explicit` in Analytic/DES/Wave.lean, for Galois `K`.

All three files are among the modules listed in the OAI26lib `version_note`, so `sources.toml` needs
no change.

## Changes beyond the note

- **Spectrum (3.2).** The design counted each zero `z` of `ξ_K` `analyticOrderNatAt (ξ_K/pole_K) z`
  times. The README and `Spectrum` now use `analyticOrderNatAt (xi K) z`. This is the same count,
  since `pole_K` is a positive constant (3.4), and the Lean form avoids a division.
- **`Z(K)` (3.2).** It is now "every zero of `ξ_K` has real part `1/2`" (`ZerosOnLine`), read on
  values. Since `ξ_K` is entire and not identically zero (3.4), this says that every point of the
  spectrum has real part `1/2`. The README says so, and the route of 3.5 now speaks of the orders of
  `ξ_K`.
- **Real zeros (4.4).** In (b), (c), the route and the Checks, "no point of the spectrum is real" is
  now "`ξ_K` has no real zero". The two conditions are the same, and the Lean hypothesis reads
  `∀ s : ℝ, xi K s ≠ 0`.
- **Shelves (5.1).** `D ≥ 10` is now a clause of the definition of a shelf, as in OAI26lib's `Shelf`
  and the Lean `Shelf.large`. The design had it as a side condition. The Check "refBand is on every
  shelf `D ≥ 10`" is unchanged.
- **`pairSum` (5.1–5.6).** The pair sum `pairs(t, f, r)` is renamed `pairSum(t, f, r)`, after its
  Lean declaration.
- **Lean names.** The names of the Lean declarations now appear in the sections that define or state
  them, and the Bands convention names `Band`, `Band.ell`, `Band.mu`, `Band.shift` and `refBand`.
- **Fields convention.** It now asks for the lowest universe only where a setup quantifies over
  number fields. The Lean statements are universe-polymorphic in `K`.
- **Needs lines and supplier contracts.** Added Mathlib `toPrincipalIdeal` and
  `NumberField.InfinitePlace.mult` (3.1), `Ideal.absNorm` (3.7) and `NumberField.IsTotallyComplex`
  (4.3). These are the Mathlib names the Lean statements use.
- **Summary.** Shortened to about 500 words. The first and neighbours paragraphs are tightened; the
  headlines and their hypotheses are unchanged.

**What the README could not support.** No statement was weakened. Notions moved down from later
roadmaps: none.

## Duplication sweep

**Pinned Mathlib and Tau Ceti.** Neither has a measure form of a completed zeta function, glass
functions, four-corner kernels, shelves or shadows.
- `ZerosOnLine` is a property of this roadmap's `xi K`. It is related to Tau Ceti's
  `NumberField.ExtendedRiemannHypothesis` by a headline theorem; it does not restate it.
- Zeros are counted with Mathlib's `analyticOrderNatAt`.
- Tau Ceti's Riesz zero side (`dedekindZetaRieszZeroSide`) and its Landau theorem are applied in the
  routes of 3.7 and 4.4, not restated.

**Roadmaps on main and in open pull requests** (`roadmaps grep`, this run):
- "four-corner": only the four-corner Cantor set of ProjectionsSlicesAndKakeya, which is unrelated.
- "pressure law": only equations of state in fluid roadmaps.
- "ghost sequence": only Witt-vector ghost components (CrystallineCohomology, KTheoryFiniteLocalFields);
  "two-sided ghost": no match.
- "Hartley": only a remark on a Fourier element in GeometryOfNumbersAndQuadraticArithmetic.
- `Shadow_K`: no match.

The intake's overlap report lists no other pull request that changes this roadmap. Its closest
neighbours are ZerosOfEllipticLFunctions (#7622), RankAndOrderOfVanishing (#7620),
RiemannHypothesisStatementsAndConsequences, GeneralizedRiemannHypothesisFromWindowBounds and
ZerosOfLFunctions. As the design review found, none of them owns a notion of this roadmap.

**Removals: none.** The design already leaves these to their owners, and the Scope says so:
- the Riesz formula, the Landau theorem, Frobenius elements and the prime number theorem;
- `P(σ)` (RankAndOrderOfVanishing §4.1).

## Ownership

This roadmap owns:
- the setting of Layer 1: scenes, frames, cells, the measure Λ, signal models, two-sided ghost
  sequences, worlds, tests, flows, setups, batches, edge and target;
- the interfaces of Layer 2;
- the measure form of the completed zeta function and its relation to `dedekindZetaData` (3.1–3.6);
- the explicit formula for indicator weights (3.7);
- the four-corner kernels and the zero criterion (Layer 4);
- the merge inequality, shadows, calibration and destruction (Layer 5).

No roadmap on main or in an open pull request states any of these. No name on the list of roadmaps
never to cite occurs in the README or the Lean file (gate `dropped=0`, and a grep for each name).

## Adversarial pass

Notation: `abs(x)` is the absolute value; "zeros" means the 649 zeros of `ζ` up to height 1000, found
with a Riemann–Siegel computation. Their count agrees with `N(1000) = 649`, and the first ten were
replaced by tabulated values.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.11 `Band.edge`, `target` | refBand at `ℚ` and `ℚ(i)`; scaling `c·b` | edge(refBand) = 0.3182571; target_ℚ = 0.0508967; target_ℚ(i) = 0.0988437; edge(c·b) = edge(b)/c (algebra) | true | Lean names |
| 3.2 symmetry and values at 0, 1 | definition | `s(s − 1)` vanishes at 0 and 1, so ξ_K(0) = ξ_K(1) = pole_K | true | spectrum by orders of ξ_K |
| 3.3 Mellin transform | one real place; one complex place | `∫ e^(sy − πe^(2y)) dy = Γ_ℝ(s)/2`, `∫ e^(2sy − 2πe^(2y)) dy = Γ_ℂ(s)/4` (via `u = e^(2y)`); product `2^(−r₁−2r₂) = 2^(−n)` | true | none |
| 3.4 `xi_eq_entireCompletion` | `ℚ` at s = 0, 1, 2; `ℚ(i)` at the pole | ξ_ℚ(0) = ξ_ℚ(1) = 1/2 = 2^(−1)·1 (residue 1 of Λ at 1, s(s−1)Λ(s) → 1 at 0); ξ_ℚ(2) = π/6 ≈ 0.5235988 on both sides; pole_ℚ(i) = 1/8 = 2^(−2)·(1/2); without 2^(−n) both sides differ by the factor 2^n | true; factor needed | none |
| 3.5 `zerosOnLine_iff_extendedRiemannHypothesis` | the pole at 1; the cleared poles; `ℚ` | Tau Ceti `ZeroFreeRightOf` reads meromorphic orders (order −1 at the pole passes); ξ_K(0) = ξ_K(1) = pole_K ≠ 0; at `ℚ` the composite with `extendedRiemannHypothesis_rat_iff` is `RiemannHypothesis` | true | route: orders of ξ_K |
| 3.6(e) no real zero of ξ_ℚ | s = 1/2, 2 | ξ_ℚ(1/2) = 0.4971208 (Riemann's ξ(1/2)); ξ_ℚ(2) = 0.5235988 | true | none |
| 3.6 Check, `ℚ(i)` gamma factor | s = 2 | both forms 1/(2π²) ≈ 0.0506606 | true | none |
| 3.7 `explicit_formula` | `ℚ`, x = 0.9, 0.5, 0.3, 0.1, 0.02 (zeros with tail) | left/right: −0.051028/−0.051007; −0.046794/−0.046899; −0.028273/−0.028268; −0.022950/−0.022946; −0.022728/−0.022724; x = 1: both 0; with log 2π for log π in C_ℚ the right side at 1/2 is 0.126388 | true; constant pinned | Lean names |
| 3.7 `arch` | arch₁(0.37), arch₂(1/2) | arch₁(0.37) = −0.6589557 in both forms; arch₂(1/2) = −0.261624 | true | none |
| 3.7 limit x → 0 | every signature | ξ′/ξ(1) = 1 + (1/2) log abs(d) + r₁ψ_ℝ(1) + r₂ψ_ℂ(1) + γ_K matches the limit of the right side; at `ℚ`, S = 2 + γ − log 4π, so −S/2 ≈ −0.0230957 | true | none |
| 4.1 `glass`, `kernel` | x = y; swap; scaling; translation u | glass(x, x) = 0, symmetric, homogeneous of degree 1; kernel(A, B; i + u, j + u) = kernel(A, B; i, j) (algebra from 3.6(b)) | true | Lean names |
| 4.3 `kernel_self_eq_target` | `ℚ(i)` at refBand; `ℚ` at refBand; `ℚ(i)` at (1, 3) | −2L(2/3) = −2(−0.135155 + 0.573982 − 0.636514) = 0.395375 against 4·target = 0.3953747; `ℚ`: kernel 0.068250 (zeros) / 0.068234 (formula) against 2·target_ℚ = 0.101793; (1, 3): the norm-2 ramp adds log 2·(1/2 − 1/3) ≈ 0.1155 to L(1/3) | true; both hypotheses needed | none |
| 4.4(a) `zerosOnLine_tfae` | Lean form | `BddAbove (abs ∘ G '' Ici 0)` is "bounded on [0, ∞)"; the third item is the subexponential bound, eventually in `atTop` | as README | none |
| 4.4(b) `zerosOnLine_of_one_sided` | a real zero z = 3/4 | g(t) = e^(t/4) satisfies g ≥ −Ct and has transform 1/(s − 1/4), a pole at 1/4 > 0 | hypothesis needed | "ξ_K has no real zero" |
| 5.1 `Shelf` | refBand, D = 10; band (1, 3) | refBand: 1/10 ≤ 1, 3/2 ≤ 10, 1/2 ≥ 1/10, 3/2 ≤ 2; (1, 3): 3 > 2 | true | D ≥ 10 in the definition |
| 5.4 `Shadow.zerosOnLine` | t = {τ}, f(0) = m, f(τ) = 1, M = m + 1, η = 1, c_0 = 1, c_τ ∈ {0, 1, −1/n} | Gaps (τ ≥ L), Ready (one point), Amount (2e^(−τ/10) ≤ 1 for τ ≥ 10 log 2 ≈ 6.93), Hue all hold; pairSum has the single pair (0, τ), giving the three bounds of the route | true | Lean name |
| 5.6 `Shadow.height_nonneg` | harmonic weights 1/((k + 1)H_N) at times a_N(k + 1) | energy = a_N/H_N² · H_N = a_N/H_N → 0; weights sum to 1, so Σf ≤ m + B; f ≤ B/((N + 1)H_N) ≤ 1 and 2e^(−a_N(k+1)/10) ≤ 1/((k + 1)H_N) for large N; `[IsGalois ℚ K]` is in the signature | true | Lean name |
| 3.8 | x = 0 | the left side is 1, so every admissible C ≥ 1 | true | none |

The Checks of Layers 1 and 2 other than 1.11 were not recomputed in this run; they are as accepted.
`Spectrum` and `glass` use `tsum`: under the absolute convergence of 3.6(d) the series are summable,
so the `tsum` is the sum.

## Elaboration

`lake env lean` on `Suggested.lean`, run from the content checkout at the pins (Mathlib 9a422c5b,
Tau Ceti f98bd9c3; `lake-manifest.json` and `lean-toolchain` untouched). It exits 0 with exactly
**8** warnings, `declaration uses `sorry``, at lines 166, 172, 181, 213, 221, 229, 309 and 315: the
eight theorems above. There are no errors and no other message.

The olean of `TauCeti.NumberTheory.LFunctions.Zeros.RiemannHypotheses.HalfPlane` was missing in the
checkout. I built it with `lake build` of that single module.

**Import header.** It lists 10 Mathlib modules and 3 Tau Ceti modules explicitly. The gate's import
scan against the pinned sources gives `imports=0`.

**`#check @name` pass.** I appended 40 `#check @` and `#print` commands to a scratch copy of the final
file, covering every declaration, with `pp.coercions` and `pp.funBinderTypes`. It gives exit 0 and the
same 8 warnings. I compared each elaborated type with its README statement:
- `finrank ℚ K`, `nrRealPlaces K` and `nrComplexPlaces K` are cast to `ℝ` where the README has real
  arithmetic, and `(2 : ℂ) ^ finrank ℚ K` in 3.4;
- `Hue` reads `-(↑(finrank ℚ K))⁻¹ ≤ c`;
- `[IsTotallyComplex K]` and `[IsGalois ℚ K]` are in the signatures of 4.3 and 5.6;
- every hypothesis is in its theorem's own signature.

Nothing changed as a result.

## Checks run

- Dependency check (`gate --depcheck … --movable`), output:

      depcheck: 59 roadmaps, 208 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.
- Section check (`gate --sections`), output:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)
      sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- The gate's text scanners (`gates.scan_folder` with the pinned sources and the dropped-names list)
  are all 0. These include `readme-ids-missing`, `latex`, `tex`, `residue`, `statement-hygiene`,
  `imports`, `sorry-data`, `layer-ids`, `target-ids` and `long-fences`.
- `signs` (citation signs on needs lines and in Dependencies paragraphs): `signs: 0 problem(s)`.
- `roadmaps resolve` on the README, against main a47988c and 423 open roadmap pull requests:
  cross-roadmap citations found nowhere, none; Lean names found nowhere, none.
- Worker submission checks, run with the worker's interpreter, all `[]`:
  - `additions.package_problems` for the package against the accepted plan;
  - `board.file_problems` for README.md, Suggested.lean, metadata.toml, sources.toml,
    additions.json and this report;
  - `gates.manifest_text_problems` for sources.toml.
- Every own Lean name the README writes in backticks is declared in `Suggested.lean`, and every
  declaration there is named in the README (gate `readme-ids-missing=0`, plus a manual check).

## Merge order and suppliers that must merge first

This roadmap is at line 61 of `ORDER.txt`, right after ZerosOfLFunctions (line 60). Its suppliers:
- on main: LFunctions, ZerosOfLFunctions and RiemannHypothesisStatementsAndConsequences;
- not on main: RankAndOrderOfVanishing (§4.1, cited in 2.11 and 3.8). It is open pull request #7620,
  which adds that new folder.

**Action needed.** RankAndOrderOfVanishing is this board's package
RankAndOrderOfVanishingForRationalEllipticCurves, at line 227 of `ORDER.txt`, under that name. The
dependency check reads names, so it does not connect the two and reports no problem. In fact #7620
must reach main before this roadmap. Either the intake moves that entry before line 61, or this
roadmap waits for #7620. The design report and the accepted review already recorded this.

I kept the accepted supplier: changing it would be re-planning, and I may not edit the merge order.
If the order cannot be fixed, there is an alternative. 3.8 and the `P(σ)` convention could rest on
RiemannHypothesisStatementsAndConsequences §9.9, which is on main and states
`Chebyshev.theta x − x = O(√x log² x)` under `RiemannHypothesis`. A one-line compactness step on
`[1, y₀]` turns that into `P(1/2)`. RankAndOrderOfVanishing §4.1(b) is proved the same way.

## Sources

No new source. OAI26RHE and OAI26lib are cited by printed number, and by path and declaration name.
- OAI26RHE `cited_for`: 1.3, 1.4, 2.2, 2.5, 2.6, 2.8, 2.10, 2.11, 2.12, 3.4, 3.8, 5.2, 5.7.
- OAI26lib `cited_for`: every section 1.1–5.8.

I recomputed both lists from the README in this run; they match the manifest. All fetched text was
treated as data. None of it contained instructions.
