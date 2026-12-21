# Design report: PressureLawsAndTaggedPackets

## Outcome

The design is complete: `design/README.md` (5 layers, 43 sections, 31 Checks), `design/plan.json`
(43 targets, the same sections and Checks, no gaps) and `sources.toml` (two certified sources, `cited_for`
by section). Both gates pass with no finding (outputs below), and the citation resolver finds no
unresolved cross-roadmap citation or Lean name. The 41 dotted and 24 undotted backticked Lean names
of the README were also checked by hand at the pins, namespace included: all are declared in Mathlib
or Tau Ceti. No `Suggested.lean` exists for this roadmap, so the README writes its own objects in
prose, not in backticks.

One supplier, RankAndOrderOfVanishing (§4.1, the uniform prime count `P(σ)`), is the open pull
request #7620. The merge order lists it under its earlier name,
RankAndOrderOfVanishingForRationalEllipticCurves. The section gate reads the citation at that pull
request's head and finds it. The dependency gate notes that the name must enter the merge order
before this roadmap (see "Merge order").

## What the design covers

Every item of the triaged target is planned. The map from the target's items to sections is:

- the setting: scenes, frames, cells, Λ, signal models, ghost rings and worlds → 1.1–1.5; flows →
  1.6–1.8; setups, batches, edge and target → 1.9–1.11;
- the interfaces: WAPI → 2.1; Laws (Probing, Grading, Angular, Sensors) → 2.2–2.5; Harvest and
  Rebates → 2.6–2.7; Gaussian → 2.8; engines → 2.9–2.10; Caps, Coarse, Calibrated and Destruction
  → 2.11; Packets → 2.12;
- the completed zeta function in measure form: definitions → 3.1–3.2; Mellin transform (B1) →
  3.3–3.4; the bridges to the Tau Ceti predicates (B2, B3) → 3.5; zeros → 3.6; explicit formula →
  3.7; `Z(ℚ) ⇒ P(1/2)` → 3.8;
- kernels: glass functions and four-corner kernels → 4.1; glass formula → 4.2; short bands → 4.3;
  zero criterion → 4.4;
- the merge inequality → 5.1–5.2; shadows → 5.3; shadows give zeros → 5.4; calibration → 5.5–5.7;
  destruction → 5.8.

The target's `θ(e^x)/e^x → 1` is Mathlib's `Chebyshev.tendsto_theta_div_atTop`. The Scope cites it,
and no section restates it.

### Decisions against the triaged target

- **Generality (G1), applied and extended.** The target asks for every number field in 3.6, 3.7, 4.1
  and 4.2, and for every totally complex field in 4.3. The design goes further in two places.
  - The zero criterion 4.4 is stated for every number field. It is an equivalence: `Z(K)` holds iff
    the kernel is bounded, iff it is subexponential. It also has a one-sided form when the spectrum
    has no real point. The library's form (`line_test`: Galois `K`, `σ = 0` or no real point)
    becomes a corollary with `abs(σ) < 1` or no real point.
  - "Shadows give zeros" (5.4) is stated for every number field: its route (4.4 at `c ∈ {0, 1,
    −1/n_K}`) never uses the Galois hypothesis the library carries.
  - 5.2, 5.5, 5.6 and 5.7 keep `K` Galois, because their colours are elements of `Gal(K/ℚ)`.
- **The Gaussian conjunct of the library's `analyticStep` (target T16(d)).** The target asked
  whether `destruction` alone needs `F` Galois. It does not: 5.8 proves `Destruction(P)` for every
  number field `F`, from WAPI, Laws, Harvest and Rebates. The Gaussian conjunct, which assumes `F`
  Galois, is an instance of the interface 2.8. It therefore belongs to
  PressureLawsAndTaggedPacketsPartII, with the other instances.
- **The Teichmüller lift.** The lift `ϖ` of `p` is a parameter of 1.4, which has an existence lemma.
  So no definition uses a choice.
- **The explicit formula (3.7).** For a general `K` it is derived from Tau Ceti's first Riesz
  explicit formula, applied at `y = 1/x` and at `y = 1`. The finite part `D` is computed from the
  functional equation and two digamma values, `D = n(log 2π + γ) − log abs(d_K) − EK`, and the
  Euler–Kronecker constant cancels. This was checked numerically (adversarial pass, row 3.7).
- **The optional Scope sentence of G6 was not written.** It said that library modules outside the
  cited files (`Analytic/HW/Scalar.lean`, `XL/Seed`, `BSD/RADCOM/C09/Energy/Zeta.lean`) use the
  function of 3.2. Those modules were not read, so the README does not assert it.

## Adversarial pass

One row per section. Values were computed in double precision unless they are exact.

| Section | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 scenes, frames, cells | `{q₁ > 1}`, `{q₁ > 0}`, a cut at `c = 0` of a cell containing `0` | `Λ({q₁ > 1}) = 1`; the slabs `(a, b)` inside `{q₁ > 0}` have mass `1/a − 1/b`, unbounded as `a → 0`, so `Λ = ∞` | holds; `{q₁ > 0}` is correctly no cell | Check added |
| 1.2 Λ | band `(1, 2)`; `{⟨e₁, ·⟩ > 2}`; scaling by `t = 3` | mass `1/2`, moment `log 2 ≈ 0.6931` (`≈ 0.1995` without `√(2π)`); `Λ = 1/2`; slab `(3, 6)`: mass `1/6`, moment `0.6931` | holds | none |
| 1.3 signal models | the point model; a cut with `c = 0` | every law holds; a cut at `c = 0` of `M_F` would give `0 + 0 ≠ id` | holds; `c ≠ 0` is needed | none |
| 1.4 ghost sequences | `p = 2, 3, 5`; the variant `ghost_0(ϖ) = 1` | `ghost_0(ξ) = 0`; `ghost_1(ξ) = −2, −24, −3120`; under the variant, `ghost_0(ξ) = 1, 2, 4 ≠ 0` | holds; variant rejected | `ϖ` made a parameter |
| 1.5 worlds | `Carries(w, f; w, f)`; Tag of order `0`; Hit with `h + q₁d ≤ 0` | reflexive and transitive (composition of implications); `branch^0` is the whole ring, so order `0` always holds; `exp(−p^j c) ≥ 1` for `c ≤ 0` | holds | Carries stated with vanishing and `ξ^n`-divisibility |
| 1.6 tests | `Ω = {0, 1}`, `T = {exact read of id at depth 1}` | determines `id` at depths `1` and `1/2`; at depth `2` no read qualifies, and only constant maps are determined | holds | none |
| 1.7 flows | one desk with one symbol | `0 ≤ ent ≤ rangeLog = log 1 = 0`; every rebate is `0` | holds | two API claims removed that no cited source proves (ent monotone along Dom; invariance under desk equivalence) |
| 1.8 flow laws | the zero flow; the empty test | the zero flow satisfies every law (product `0 = 0 + 0`, reveal law with `e = 0`, convexity, `Q ≤ d·ent = 0`); `Q(v, s, t) ≥ Q(v, s, 0) = 0` | holds; the laws are consistent | none |
| 1.9 setups | PowerTag at `m = 0`; a smaller band | order `0` always holds; monotone in the order and the band | holds | none |
| 1.10 batches | `y = i` in `ℚ(i)`; `m = 0` | `har_σ(i) = ±1`; `Cube(w)` iff `e^w ≥ 2` (`w ≥ 0.6931`); `excess(b, 0) = h` | holds | none |
| 1.11 edge, target | `(1, 3/2)`, `(2, 3)`, `(1/2, 3/4)`; `ℚ`, `ℚ(i)` | edge `0.318257`, `0.159129` (half), `0.636514` (twice); `target_ℚ(i) = 0.098844`, `target_ℚ = 0.050897` | holds | scaling corrected to `edge(b)/c`; a digit of `target_ℚ` corrected |
| 2.1 WAPI | rules (ii), (iii) against the definition of Hit; the tag rule at `n = 0` | (ii) and (iii) follow from the definition; the tag rule at `n = 0` is trivial | holds | remark that (ii) and (iii) are derivable |
| 2.2 Probing | homogeneity at `r = 0` | it forces cost `0` for exact tests at depth `0`, as the flow law `Q(v, 0, exact(0, f)) ≤ 0·ent(f)` with `Q ≥ 0` already does | holds; consistent | none |
| 2.3 Grading | `#α = 1, 2`; the kernel clause at `f = id` | desks with `e = 0`, `log 2 ≈ 0.6931`; `e_k = e_x − H_x(id) = 0` | holds | none |
| 2.4 Angular | `N = ∅, {e₁}, {−e₁}`; `n = ±e₁` | weights `1, 0, 1` (`≈ 0.399·log#α` without `√(2π)`); flankFee `1, 0` | holds | none |
| 2.5 Sensors | `E_a` on `1` and `x`; a certificate with `g = h = 0` | `E_a(1) = 1`, `E_a(x) = 1/a`; bound `θ` | holds | none |
| 2.6 Harvest | the empty family; `B = 0` | `μ(∅) = 0`, so the bound is `0 ≤ ht_x` (heights `≥ 0`); second clause `wt·H ≤ #J·100 log 4 ≈ 138.63·#J` | holds | none |
| 2.7 Rebates | `overlap(A, A; 1)`; `A` below `B`; `overlap(refBand, refBand; 2)` | `μ_A`; `0`; `max(0, 1/2 − 2/3) = 0` | holds | none |
| 2.8 Gaussian | `span(0)`, `span(1)`, `span(10)` | `2`, `4`, `2⌈e^20/4⌉` (even) | holds | none |
| 2.9 seed gates | Fit at `a = 1` for `(1, 1.5)` and `(1, 1.8)`; rate at `m = 3`, `L = 4` | `(1, 1.5)` fits; `(1, 1.8)` fails `b ≤ 1.7a_b`; rate `0.75·1·1/3 = 0.25` | holds | none |
| 2.10 designs | `ℚ(i)`: `Arch` = one conjugate pair | one owner, fibre of size 2 | holds | none |
| 2.11 Caps, Coarse | `t = 10`, `t = 20` | dyadic `m ∈ {64, 128, 256}` and `{4096, …, 32768}`; a band within `e^(−2t)` of `(e^t, 1.5e^t)` has `b ≤ 2a` and fits | holds | differences from Lemma 3.130 recorded |
| 2.12 Packets | `discFactor(1)`, `(8)`, `(3)`; `#B = 1` | `1, 1, 4`; `log#B = 0` gives `e ≥ −mℓ_b − n m e^(−g)` | holds | none |
| 3.1 points | `ℚ`, `J = (1/3)`, `y = 0.3` | `Θ* = θ(e^0.6/9) − 1 = 1.222455473` both from the theta series and from the direct sum over `x = ±k/3`; stabiliser `{±1}` | holds | `Θ*` written as a sum over `K^×`; an invariance claim removed |
| 3.2 charge, ξ | `s = 0, 1` | `ξ_K(0) = ξ_K(1) = pole_K` | holds | entireness of `ray_K` moved to 3.4 (it needs 3.3) |
| 3.3 Mellin | `ℚ`, `s = 2` | `π/12 ≈ 0.2618`; `π/6` without `2^(−n)` | holds | none |
| 3.4 reflection | `ℚ`, `ℚ(i)`, `ℚ(√−3)`, `ℚ(√2)`; `pole_ℚ` from the definition | `1/2` (formula) and `1/2` (each orbit has weight sum `1` over `ℚ^×` and stabiliser `{±1}`); `1/8`, `1/12`, `0.4407` | holds | none |
| 3.5 bridges | `ℚ` | `Z(ℚ) ⇔ RiemannHypothesis` through `NumberField.extendedRiemannHypothesis_rat_iff` | holds | library pointer added |
| 3.6 zeros | `ℚ(i)` closed and general forms at `s = 2`; the first zero of `ζ`; `ξ_ℚ` on `(0, 1)` | both `1/(2π²) ≈ 0.0507`; `abs(ρ)abs(1 − ρ) ≈ 200.04`; `s(s − 1) < 0` and `ζ < 0`, so `ξ_ℚ > 0` | holds | the route of (c) is ZerosOfLFunctions §§5.6a, 6.5; Check rewritten |
| 3.7 explicit formula | `ℚ`, `ℚ(i)`, `ℚ(√2)`, cubic `d = −23`, quartic `d = −275`, at `x = 0.9, 0.6, 0.5, 0.2`; `x = 1`; `x → 0`; `arch₁(0.37)` | closed and Riesz-derived right sides agree to 9 decimals in all 20 cases; `ℚ`, `x = 1/2`: `−0.046899` (`0.126388` with `log 2π` in `C_ℚ`); limit `−0.0230957 = −S/2`; `arch₁(0.37) ≈ −0.65895`; the summand is `−toll(A, A; z)/2` for `A = (1, 1/x)` | holds | values corrected after recomputation |
| 3.8 `P(1/2)` | `x = 0`, `x = log 2` | `C ≥ 1`; at `y = 2`, `1.3069 ≤ 4.0542·C` | holds | none |
| 4.1 kernels | glass symmetries; shift invariance; flash on the strip for `A = (0.5, 0.9)` | `glass(x, x) = 0`, symmetry and homogeneity exact; max `abs(flash) ≈ 3.0811 ≤ 2 max(1, 1/a) = 4` | holds | flash bound corrected |
| 4.2 glass formula | `ℚ(i)`, `y/x = 2/3` | components `−0.135155`, `0.573982`, `−0.636514` (used in 4.3) | holds | none |
| 4.3 short bands | `ℚ(i)` at refBand; `ℚ` at refBand; `ℚ(i)` at `(1, 3)` | `0.395375 = 4·0.0988437`; `ℚ`: `0.068234 ≠ 0.101793`; `(1, 3)`: `0.210868` vs `0.441917`, difference `0.231049 = 2 log 2/6` | holds; both hypotheses needed | values corrected |
| 4.4 zero criterion | `g = e^(t/4)` (a real point `3/4`); `σ = 0.5, 2, −3` | `∫ e^(t/4) e^(−2t) dt = 0.5714 = 1/(2 − 1/4)`, pole at `1/4 > 0`; `abs(G) ≤ 2Ct`, `G ≥ −Ct/3`, `G ≤ Ct/4` | holds; the real-point hypothesis is needed | generalised (see Decisions) |
| 5.1 shelves, hues | refBand and `(1, 3)` at `D = 10`; `Hue` at `n_K = 2, 4, 6` | refBand on every shelf, `(1, 3)` on none; at `c = −1/n_K` the colour law gives `id` weight `1/n_K² = 0.25, 0.0625, 0.0278 ≥ 0`, and the weight is negative for `c < −1/(n_K − 1)` | holds | none |
| 5.2 merge inequality | step (4) at `n_K = 4`, `f_p = 2` | `c = (1, 1)`: mean `4 = c_K(p, 2)` at `k = 2`, `0` at `k = 1`; `c = (1/2, 1/2)`, `k = 2`: `1.75 = 0.25·4 + 0.75` | holds | none |
| 5.3 shadows | `t` with one point | Ready holds; pairs has the single pair `(0, τ)` | holds | none |
| 5.4 shadows ⇒ zeros | `c = 0, 1, −1/n_K` | `kernel_ℚ ≥ −Bτ`; `kernel_K ≥ −Bτ`; `kernel_K ≤ n_K Bτ + (n_K + 1)E` | holds | generalised to every number field |
| 5.5 shadows from fading | the shelf `D = 10` | compact: `1/10 ≤ a`, `b ≤ 10`, `b − a ≥ 1/10`, `b ≤ 2a` | holds | none |
| 5.6 `H ≥ 0` | the on-line identity at `z = 1/2 + 3i`, refBand | `toll = flash·conj(flash)/abs(z)² = 0.1189158` both ways | holds | none |
| 5.7 calibration | `m² target_K = down_K/n_K` at `ℚ(i)`, refBand, `m = 1` | `down = 0.395375/2 = 0.197688`, divided by `2` gives `0.098844 = target` | holds | none |
| 5.8 destruction | the caps prime for `ℚ(i)` | `p = 3 ∤ 4` | holds | Gaussian conjunct moved to PressureLawsAndTaggedPacketsPartII |

For 3.7, two right-hand sides were evaluated for each field and each `x`: the closed form of the
README, and the form obtained by substituting the Riesz formula at `y = 1/x` and `y = 1` with `D`
as derived. The series were truncated at 200 terms, and the prime term, common to both, was left
out. They agree to the 9 decimals printed. No zeros enter this comparison: it checks the constants
and archimedean terms of the derivation. Every other value above is a direct evaluation.

## Notions moved down from later roadmaps

None. The target named possible later owners of Λ and of scenes (an announced
ArithmeticTensorProductFormula family). No roadmap of that name exists on main, on the board or in
any open pull request (`roadmaps list` and a search of the board). The nearest family,
ArithmeticTensorPrices on main and its Part II on the board, defines neither Λ nor scenes. Its Gaussian
width `√(2π)E[max⟨g, x⟩]` is another object. So this roadmap owns Λ (1.2) and scenes (1.1), and its
Scope tells other roadmaps to cite them.

## Proposed Part IIs

No supplier needs a Part II: every statement this design uses from another roadmap is already
stated there. The family's own later parts are the consumers named in the target:

- **PressureLawsAndTaggedPacketsPartII**: instances of WAPI (2.1), Laws (2.2–2.5), Harvest (2.6),
  Rebates (2.7) and Gaussian (2.8) for the library's setup. This includes the Gaussian conjunct of
  `analyticStep` for Galois `F`.
- **PressureLawsAndTaggedPacketsPartIII**: `Engines` (2.10), `Coarse` (2.11) and
  `Packets(P, C) ∧ P(1/2)` (2.12, with 3.8).

## Gaps

None. `plan.json` has `"gaps": []`; every prerequisite is a pinned declaration, a section of a
roadmap on main, RankAndOrderOfVanishing §4.1 (open pull request adding a new folder), or an
earlier target.

## Sources

Both sources were read: OAI26RHE (the PDF, 988 pages, printed page numbers equal page positions)
and OAI26lib (the modules listed in the manifest's version note, at commit 25d68c0). None was
unreadable, and no `needs-references.toml` was written. Witnesses for the printed locators of the
README:

- Lemma 3.20, p. 121: OAI26RHE line 6138;
- Theorem 3.24, p. 122: line 6194;
- 3.4.24, p. 209: line 10711;
- Lemmas 3.118, 3.121 and 3.122, pp. 246, 250, 251: lines 12584, 12780, 12806;
- Lemma 3.130, p. 264: line 13464;
- the merge inequality (3.24), p. 272: line 13891;
- Definition 3.135, p. 272: line 13905.

The text fetched from the repository, PDF and Lean files was read as data. It contained no
instruction addressed to the reader.

## Suppliers used, and those of the target not used

Used:

- LFunctions §§1.2, 3.5;
- ZerosOfLFunctions §§0.2, 1.4, 5.6a, 6.5;
- RiemannHypothesisStatementsAndConsequences §§9.3, 9.5;
- RankAndOrderOfVanishing §4.1;
- Mathlib and Tau Ceti declarations at the pins (Exact supplier contracts in the README).

Not used, with the reason:

- **ExplicitZetaBounds §0.3** (`ζ < 0` on `(0, 1)`): Tau Ceti already has
  `TauCeti.riemannZeta_lt_zero`.
- **RiemannHypothesisStatementsAndConsequences §8.4a**: its explicit formula is the Tau Ceti
  declaration `TauCeti.LFunctions.PrimitiveRayClassCharacter.rieszRemainder_one_eq_dedekindZetaRieszZeroSide`,
  cited directly. The Scope names the section.
- **RiemannHypothesisStatementsAndConsequences §9.9**: used only through RankAndOrderOfVanishing
  §4.1, which owns `P(σ)`.
- **LFunctions §3.6** (order at `0`): `ξ_K(0) = pole_K ≠ 0` is immediate from the definition (3.2).
- **ZerosOfLFunctions §§5.5, 5.6, 8.2, 8.4**: 3.6(d) needs only the ordinate summability of §5.6a.
  The spectrum is read through §0.2, so the trivial-zero orders are not needed. §5.6 is named in one
  Check of 3.7 as a comparison value.
- **PositivityOfDirichletSeriesWithKernels §§6.3–6.4** (Landau): the Tau Ceti declaration
  `TauCeti.hasLaplace_toMeromorphicNFOn_or_exists_rightmost_real_pole_of_ae_le_exp` is cited
  instead. The Scope names the sections.
- **GeneralizedRiemannHypothesisFromWindowBounds §§5.2, 5.5**: named in the Scope only.
- **ShortGRH, ZerosOfLFunctions §8.5, ZerosOfEllipticLFunctions**: dropped by the target (G3, G4,
  G6).

## Ownership searches

The searches were by object, on main, in the board's packages and in the open roadmap pull requests
at their heads (`roadmaps grep`, index of 2026-12-21):

- **"four-corner", "glass function", "pressure law"**: only unrelated hits (a Cantor set in
  ProjectionsSlicesAndKakeya; barotropic pressure laws in QuasilinearHyperbolicSystems on main and
  FluidInterfacesAndBoundaryLayersDictionary, #6530). There is no other owner of the kernels or the
  pressure laws.
- **Two-sided ghost sequences, "ghost sequence"**: hits are Witt-vector ghost maps (one-sided) in
  roadmaps on main and in two umbrella pull requests (#4629, #7211). No ring of two-sided ghost
  sequences is planned elsewhere.
- **"Hartley"**: hits in GeometryOfNumbersAndQuadraticArithmetic and umbrella pull requests concern
  other objects. The Hartley coordinate of 1.10 is a definition with no other owner.
- **The measure Λ and scenes**: see "Notions moved down".
- **Gaussian chamber weights (2.4)**: GaussianTailsAndOrthantProbabilities on main owns Mills ratios
  and orthant probabilities in dimensions 2–3. `weight(N)` is a first moment over a polyhedral cone
  and is not among them.
- **Explicit formulas for Dedekind zeta functions (3.7)**: there are three neighbours.
  - ClassicalArithmeticCompletion §5.0 on main states the explicit formula for every class character
    and admissible weight. At the trivial character and the weight `u ↦ max(sinh((log(1/x) − u)/2), 0)`,
    whose transform `Φ_F(z)` I computed to be `−x^(−1/2)` times the 3.7 summand at `L = 0.5, 1, 2`
    and four zeros, its zero side is that of 3.7. The README's Scope now says so. 3.7 keeps its
    route through the Tau Ceti Riesz declaration, which already exists, and states the closed form
    that Layer 4 needs.
  - SmallRamificationAndAbelianVarietyBaseCases §1.0 on main states the formula for `C¹` even test
    functions. The ramp of 3.7 has a corner, so it is outside those hypotheses; there is no overlap.
  - ZerosOfEllipticLFunctions (#7622, open) mentions the smooth explicit formula only in passing.
- **Landau's theorem (4.4)**: owned by PositivityOfDirichletSeriesWithKernels and already in Tau Ceti;
  cited, not restated.
- **Coverage of open pull requests**: `roadmaps grep` searches every open roadmap pull request at
  its head. All 57 that the brief lists are in its index (`roadmaps list`), including the 19 with
  no copy on the board, among them ZerosOfEllipticLFunctions (#7622) and GlobalNumberFields (#1339).

`roadmaps overlaps PressureLawsAndTaggedPackets` answers "no roadmap PressureLawsAndTaggedPackets on
main or in an open roadmap pull request". This is expected for a new roadmap: no open pull request
changes it.

## Merge order

PressureLawsAndTaggedPackets is not yet in `merge-order/ORDER.txt`. The gate checks it as if it
were placed last. Its only supplier not on main is RankAndOrderOfVanishing, which is open pull
request #7620 adding a new folder. The merge order lists that roadmap as
RankAndOrderOfVanishingForRationalEllipticCurves, the name of its board package. The intake must
rename that entry, or insert RankAndOrderOfVanishing, before this roadmap. The citation itself
resolves at the head of #7620 (the section gate's first line below).

The only uses of the citation are `P(1/2)` in 2.11 (inside `Destruction`) and 3.8. If #7620 changed
its numbering, RiemannHypothesisStatementsAndConsequences §9.9 on main would give the same bound for
large `y`, with the one-line extension to `[1, ∞)` that RankAndOrderOfVanishing §4.1 writes out.

## Dependency check

```text
candidate: PressureLawsAndTaggedPackets is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
note: supplier RankAndOrderOfVanishing of PressureLawsAndTaggedPackets is not in the merge order; it must be inserted before PressureLawsAndTaggedPackets
depcheck: 55 roadmaps, 189 edges, 0 problem(s)
```

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Citation resolution

```text
Checked against main (a47988c) and 418 open roadmap pull requests at their heads (index of 2026-12-21T05:28:12Z). Only what is found nowhere is listed; these are leads to check, not verdicts.

## Cross-roadmap citations found nowhere

None.

## Lean names found nowhere

None.

Lean names outside TauCetiRoadmap were not checked: no pinned Lake packages on this host.
```

The Lean names outside TauCetiRoadmap were then checked by hand at the pins (Mathlib 9a422c5,
Tau Ceti f98bd9c): all 65 backticked names are declared there.
