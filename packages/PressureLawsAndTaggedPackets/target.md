Verdict: design
Name: PressureLawsAndTaggedPackets
Base: none
Owner: none

## Scope

This is Part I of a new roadmap in several parts. Parts II and III are not filed yet; they will be
`PressureLawsAndTaggedPacketsPartII` and `PressureLawsAndTaggedPacketsPartIII`. The roadmap restates
the formal library's form of the pressure-and-packet chapter (§§3.4–3.9) of the OpenAI manuscript on
the Riemann hypothesis for elliptic curves (OAI26RHE). Part I owns three things:

1. **The setting** (Layer 1, §§1–3). Scenes, frames and cells; the measure Λ with masses and moments;
   signal models over `ℂ_p`; the ring `W(A)` of two-sided ghost sequences; worlds with the predicates
   `Hit`, `Tag` and `Carries`; flows, tests and contexts; setups, desks, batches, excess and
   `target_K`.
2. **The interfaces** (Layer 2, §§4–10). Each is a predicate on setups (§4 is a predicate on worlds),
   kept under the library's names so that Parts II and III can cite them: `WAPI`, `Laws` (made of
   `Probing`, `Grading`, `Angular` and `Sensors`), `Harvest`, `Rebates`, `Gaussian`, `Engines` with
   `Gates`, `SeedGate` and designs, `Caps`, `Coarse`, `Calibrated`, `Destruction`, and `Packets`.
   Part I proves no instance of them. Their instances are Part II (`WAPI`, `Laws`, `Harvest`,
   `Rebates`, `Gaussian`) and Part III (`Engines`, `Coarse`, `Packets`).
3. **The analytic half** (Layer 3, §§11–16), with routes:
   - the completed zeta function of a number field in measure form, its three bridges to the
     tree's completed Dedekind zeta function and Riemann hypotheses, and its explicit formula;
   - the four-corner kernels;
   - the merge inequality (`Coarse ⇒ Fade`);
   - shadows, with a zero criterion by kernel growth (see G5);
   - the effective count of primes;
   - calibration.

The full filed text is board issue #40642 in TauCetiProject/TauCetiRoadmapJobs. The brief truncates
it, and the design must read it whole. The ids here keep the filed section numbers, because Parts II
and III will cite "Part I §n":

- T1–T16 are filed §§1–16, kept as §§1–16.
- Filed §17 is dropped (G6).
- T14 gains a zero criterion (G5).

**Boundaries.**

- **Packet calculus.** No roadmap on main, at an open pull request or on the board plans desks,
  worlds, flows, tags, pressure laws, packets, the merge inequality, shadows or calibration. The
  report lists the searches.
- **The measure Λ.** ArithmeticTensorProductFormulaPartII (target #40700, filed after this one, not
  designed) states, in its §1, the measure Λ on every Euclidean space with the same normalisation:
  the image of `γ_E ⊗ Leb(0, ∞)` under `(g, r) ↦ (√(2π)/r)·g`, restricted to `E ∖ 0`. It also
  states Λ's properties: scaling, σ-finiteness, half-space masses and the hinge formula.
  - This roadmap needs only the definition (for `mass` and `moment` in §1(a)).
  - So this is one shared definition, not a merge.
  - §1(a) defines Λ on every finite-dimensional real inner product space, not only on `M_F`.
  - Whichever of the two is designed later cites the other's section for the definition.
- **Scenes.** ArithmeticTensorProductFormula's Part IX (announced in #40657, not filed) is to hold
  "scenes". Scenes, frames and apartments are owned here (§1(a)); that part should cite this one.
- **Riemann hypotheses.** No section states a Riemann hypothesis outright. The tree already does:
  - `RiemannHypothesis` is a theorem target of GeneralizedRiemannHypothesisFromWindowBounds §5.2;
  - `NumberField.ExtendedRiemannHypothesis K` for abelian `K` is its §5.5.

  With the bridges B2–B3 (T11), these give `Z(ℚ)`, and `Z(K)` for abelian `K`, as remarks or Checks
  only. RankAndOrderOfVanishing §4.1(c) already states P outright, as `P(1/2)`.
- **Out of scope.**
  - The manuscript's packet theorem for one constructed system (Theorem 3.24) and its Lemma 3.20.
    Lemma 3.20 asserts the Riemann hypothesis for every Dedekind zeta function, citing other work.
  - The library's `ExtendedRiemannHypothesis/Main.lean` family, which is not read.
  - Everything about elliptic curves. ZerosOfEllipticLFunctions (#7622) and RankAndOrderOfVanishing
    (#7620) own that.

## Generality and corrections to the filing (binding on the design)

**G1. The analytic statements hold for every number field.** The library proves §11(b)–(c) and
§12(a)–(b) only for `K` Galois over `ℚ`. They hold for every number field `K`:

- B1 holds for every `K` (the filing states it so).
- The tree's explicit formula at the trivial character holds for every `K`: RHSC §8.4a(b), proved in
  Tau Ceti as `TauCeti.LFunctions.PrimitiveRayClassCharacter.rieszRemainder_one_eq_dedekindZetaRieszZeroSide`.
- Galois is used only to collapse the archimedean factor and the prime sum into closed forms.

So:

- T11(b) and T11(c) are stated for every number field, with the Galois closed forms as corollaries.
- T12(a) and T12(b) are stated for every number field.
- T12(c) is stated for every totally complex `K`. At `a/b ≥ 1/2` every ramp term vanishes, and
  `C_K` takes its totally complex value.
- §13 and §16 keep `K` Galois: their colours are elements of `Gal(K/ℚ)`.

**G2. B1–B3 are this roadmap's own section, not an addition to RHSC §9.5.** The definitions of
§11(a) (`charge_K`, `haar_K`, `pole_K`, `ray_K`, `ξ_K`, spectrum, `Z(K)`) are this roadmap's
objects. The bridges relate them to the tree's `completedDedekindZeta`, `entireCompletion`,
`NumberField.ExtendedRiemannHypothesis` and `RiemannHypothesis`. They belong beside their
definitions, and their route needs only cited sections (LF §§1.2, 3.5; ZoL §0.2; RHSC §§9.3, 9.5).

**G3. No addition to ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups §1.1.** That section is
about places of an algebraic closure. The fact §13 needs is already in the libraries:

- existence of an arithmetic Frobenius: Mathlib `IsArithFrobAt.exists_of_isInvariant`;
- uniqueness at an unramified prime: Mathlib `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`;
- order equal to the residue degree: Tau Ceti `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`.

**G4. Effective count of primes.**

- §15(b), `θ(e^x)/e^x → 1`, is Mathlib's prime number theorem `Chebyshev.tendsto_theta_div_atTop`.
  ZoL §8.5 is not needed.
- §15(a), `Z(ℚ) ⇒ P`, is B3 followed by RankAndOrderOfVanishing §4.1(b). The filing's citations
  "RankAndOrderOfVanishing §5" refer to the filed issue (#40270). At pull request #7620 the statement
  `P(σ)` is §4.1 (`UniformPrimeCount`), and P here is `P(1/2)`.

**G5. The step on zeros becomes a stated, conditional section.** The filing records the library's
derivation of `Z(ℚ) ∧ Z(K)` from a shadow (`DES/Line.lean`, `Shadow.line`) and "does not follow it".
But two of its own statements route through it:

- §16(b), `Shadow ⇒ H ≥ 0`: the library's `Shadow.response` takes `shadow.line` before anything else.
- The P component of §16(d): `destruction` takes `effective shadow.line.1`.

A route may not pass through a step no section states. So T14 adds two sections:

- **(b) A zero criterion.** For every number field `K` and bands `A`, `B`, suppose that for some
  reals `σ` and `C`, for all large `t`, `abs(kernel_K(A, B; 0, t)) ≤ σ·kernel_K(A, B; 0, t) + C·t`,
  and that either `σ = 0` or no point of the spectrum of `K` is real. Then `Z(K)` holds. This is the
  library's `line_test`. The idea: a zero off the line makes the expansion of T12(a) grow
  exponentially in `t`.
- **(c) Shadows give zeros on the line.** For `K` Galois over `ℚ`, `Shadow_K(D, A, m, H)` implies
  `Z(ℚ) ∧ Z(K)` (`Shadow.line`).

Both are implications. No section has a Riemann hypothesis as an unconditional statement. The
README's Scope must say that, with the instances of Parts II–III, the family's routes produce shadows
for Galois totally complex fields. That makes the family a route to `Z(K)` resting on the
collection's unrefereed formal library.

The alternative was rejected. It would keep (c) unstated and add the hypotheses `Z(ℚ)` and `Z(K)` to
§16(b)–(d). That would change the class `Destruction` that Parts II–III consume, and so the family's
final statements.

**G6. Drop filed §17.** It "discharges" sentences of the filed issues #40269 §7 and #40270 §5. Those
sentences are not in the roadmaps as opened:

- ZerosOfEllipticLFunctions (#7622) has no §7 and no sentence on the library's zeta function;
- RankAndOrderOfVanishing (#7620) §4.1 has no such paragraph.

One sentence of the Scope may record that the library's `Analytic/HW/Scalar.lean`, `XL/Seed` and
`BSD/RADCOM/C09/Energy/Zeta.lean` consume the function of §11. No section of ZerosOfEllipticLFunctions
is cited.

**G7. Locators.** Cite the manuscript only by its PDF's printed numbers (listed under Sources), never
by `build/main.tex` lines, and cite the library by path and declaration name. The filing's "M3 3.4.9–3.4.17" is a range of
subsections of §3.4 (3.4.9, *Frequency projections and Witt divisibility*, p. 185, to 3.4.17,
*Copying digits*, p. 198).

## Final targets

Notation is as in the filing: bands `b = (a, b)`, `ℓ_b = log(b/a)`, `μ_b = 1/a − 1/b`;
`n_K = [K : ℚ]`, `wt_K = 1/n_K`, `R_K = log abs(d_K)/n_K`; `Arch K` = the ring maps `K → ℂ`; a finite
place `v = (p, ι_v)` with `ι_v : K → ℂ_p` (Mathlib `PadicComplex`); `rangeLog f = log #range f`.
Library locators are under `lean/OAI/NumberTheory/RankCircuits` (OAI26lib). In each Layer 1–2 item
the design restates every clause of the filed section in its own words; the summaries below fix the
objects and the corrections, not the clause lists.

### Layer 1: the setting (definitions)

- **T1 (§1) Scenes, frames, cells, signal models, ghost rings, worlds.**
  - A scene: a type `Y` with `0` and an `ℝ`-scaling, with a class of apartments `a : E → Y` from
    finite-dimensional real inner product spaces, satisfying the filed axioms.
  - A frame `F` with momentum space `M_F = ℝ ⊕ E` (orthogonal sum), `site_F`, `slab_F(b)`.
  - Cells: finite intersections of open half-spaces, with the filed condition at `0`;
    horizontally bounded and positive sets.
  - Λ on every finite-dimensional real inner product space (Scope, Boundaries): the image of
    `stdGaussian ⊗ Leb(0, ∞)` under `(g, r) ↦ (√(2π)/r)·g`, off `0`. On `M_F`:
    `mass(U) = Λ(U)` and `moment(U) = ∫_U q₁ dΛ`.
  - Signal models over `ℂ_p`: complete ultrametric normed commutative `ℂ_p`-algebras with power
    multiplicative norm and cell projections `e_(F,U)` satisfying the filed laws (cuts, products,
    unit, supports, tandem cuts). Symbols and words.
  - `W(A)`: two-sided ghost sequences, all iterates of `δx(j) = (x(j) − x(j−1)^p)/p` of norm at most
    `1`. Also `D`, `ghost_j`, `A_inf = W(ℂ_p)`, `ξ = p − [p^♭]`, `Deep_k`, the lifted projections,
    `wval` and `branch(v)`. The library's choice of `[p^♭]` is a datum: the design states an
    existence lemma, or takes `[p^♭]` as a parameter, rather than a sorry'd choice.
  - Worlds: `proj_(F,U)`, `N_w`, labels, `Hit`, forward worlds, `QuietThrough`, `Quiet`, `Tag`,
    `Carries`.
  - Locators: `Scene.lean`, `Spectrum/{Cell, Action, Model, Test}.lean`, `Momentum/Defs.lean`,
    `WBase.lean`, `WAction.lean`, `World.lean`, `WTag.lean`, `Place.lean`, `Over.lean`. The
    manuscript counterpart is OAI26RHE 3.4.9–3.4.17, pp. 185–198.
- **T2 (§2) Flows.** Ports, reads, tests, `Can`, the order `≤` on tests; flows with places,
  weights, desks, heights and costs `Q`; contexts, `ent`, `reveals`, `Dom`, requests and rebates;
  the flow laws as one predicate. Locators: `Flow/Test.lean`, `Flow/Raw.lean`.
- **T3 (§3) Setups and batches.**
  - Setups over `(F, S)`: desks on every type, ticket prices `liquid`, heights, costs, certified
    rays, a world at every finite place.
  - Per desk: `H_x`, `e_x`, `Carries`, `Dom`; simple tags, `PowerTag`, `Vanish`.
  - Batches over `K`: lanes, signal, `h`, `e`, `Tagged`, `Cube`, `excess`.
  - `edge(b)` and `target_K(b) = μ_b((R_K − log 2π − γ)/2 + wt_K ℓ_b) + edge(b)`.
  - Locators: `DeskTheory/API.lean` (`Setup`, `Desk`), `Sharp/Batch.lean`, `DeskTheory/Band.lean`,
    `Analytic/Marker.lean` (`edge`, `target`), `Analytic/Hartley.lean`.

### Layer 2: the interfaces (Prop-valued definitions; instances in Parts II–III)

- **T4 (§4) `WAPI`**: the world rules (i)–(ix) and the tag rule, at every scene and prime, with
  `Shift`. Locators: `WAPI.lean` (`Rules`, `TagRules`, `WAPI`), `WCompiler.lean`. Instance: Part II.
- **T5 (§5) `Laws = Probing ∧ Grading ∧ Angular ∧ Sensors`**, with `Sound`, kernels and blocks,
  `flankFee`, `chamber`, `weight(N) = √(2π)∫_chamber(N) q₁ dγ`, spread families, `cap`, `marker`,
  `sensor` and certificates. Locators: `DeskTheory/API.lean` (`Probing`, `Grading`, `Angular`,
  `Sensors`, `Laws`), `Config/Cost.lean`. Counterpart: OAI26RHE §3.4, p. 173. Instance: Part II.
- **T6 (§6) `Harvest` and `Rebates`**, with entries, separated families, `μ(e)`, `ℓ(e)`,
  `breadth(e)`, `overlap`, `AddBound`, and the `tag` and `multi` clauses. Locators:
  `DeskTheory/Harvest.lean`, `Analytic/Local.lean` (`RebatesAt`, `Rebates`). Counterpart: OAI26RHE
  3.4.24, p. 209. Instance: Part II.
- **T7 (§7) `Gaussian`**, with `vol_K`, `span`, `feeG`, alphabets and `Forecast`. Locators:
  `Analytic/Marker.lean` (`Gaussian`), `Analytic/Alphabet.lean`, `Analytic/RMSVol.lean`.
  Counterpart: OAI26RHE §3.5, p. 231. Instance: Part II.
- **T8 (§8) Engines**: `Upgrade`, `Free`, `Scale`, `Fit`, `rate`, `SeedGate`, designs, `Good`,
  `Works`, `Gates(κ, C, D)` and `Engines(P, C)`. Locator: `Sharp/Encoder.lean`. Counterpart:
  OAI26RHE 3.6.1–3.6.8 (pp. 242–257), Lemmas 3.118, 3.121, 3.122 (pp. 246, 250, 251). Instance:
  Part III.
- **T9 (§9) `Caps`, `Coarse`, `Calibrated`, `Destruction`.**
  - `Destruction(P)` holds when:
    - every Galois `K` and `κ : K → F` have `T ≥ 0` with `Caps(κ, m, T)` for every `m`; and
    - for every Galois totally complex `K`, `Coarse(κ) ⇒ Calibrated(κ) ∧ P(1/2)`, where `P(1/2)` is
      RankAndOrderOfVanishing §4.1 (G4).
  - Locator: `Analytic/Calibration.lean`. `Coarse` is the library's form of OAI26RHE Lemma 3.130,
    p. 264; the README records the differences (dyadic `m ≥ e^(0.4t)`, a cube, a band within
    `e^(−2t)`).
- **T10 (§10) `Packets(P, C)`**, with `discFactor` and the tiling radius `r_F`. Locators:
  `Sharp/Target.lean` (`Packets`), `Analytic/Box.lean`, `Analytic/Tiling.lean`. Counterpart:
  OAI26RHE Theorem 3.24, p. 122 (its proof ends in §3.9, *Angular localization and simultaneous
  digit conditions*, p. 288), with the filed list of differences. The library's theorem
  `Packets(P, D) ∧ P` (`Sharp/Protocols/Propagate.lean`, `propagate`) is Part III.

### Layer 3: the analytic half (theorems)

- **T11 (§11) The completed zeta function in measure form; every number field `K`.**
  - (a) Definitions as filed:
    - points `(J, y)`, `deg`, `Θ`, the moves by `K^×`, `Θ*`;
    - `charge_K`, `haar_K`, `pole_K`;
    - `ray_K(s) = complexMGF` of `charge_K` restricted to `[0, ∞)`;
    - `ξ_K(s) = pole_K + s(s − 1)(ray_K(s) + ray_K(1 − s))`;
    - the spectrum (points of positive finite order of `ξ_K/pole_K`, with multiplicity, via
      Mathlib `analyticOrderNatAt`);
    - `Z(K)`: every point of the spectrum has real part `1/2`.
  - (B1) For real `s > 1`,
    `∫ e^(st) dcharge_K = 2^(−n) abs(d_K)^(s/2) Γ_ℝ(s)^(r₁) Γ_ℂ(s)^(r₂) ζ_K(s)`. Moreover `ξ_K` is
    entire and equals `2^(−n)·entireCompletion(dedekindZetaData K)` on `ℂ`. Hence
    `pole_K = 2^(r₁+r₂−n) h R/w > 0`, which is `1/2` at `ℚ`.
  - (B2) The spectrum is the multiset of zeros of `completedDedekindZeta K`. Hence `Z(K)` holds
    exactly when `(dedekindZetaData K).GeneralizedRiemannHypothesis` holds, exactly when
    `NumberField.ExtendedRiemannHypothesis K` holds.
  - (B3) `Z(ℚ)` holds exactly when `RiemannHypothesis` holds.
  - (b) For every `K`:
    - `ξ_K(s) = s(s − 1) 2^(−n) abs(d_K)^(s/2) Γ_ℝ(s)^(r₁) Γ_ℂ(s)^(r₂) ζ_K(s)` on `Re s > 1`;
    - `ξ_K(1 − s) = ξ_K(s)`;
    - every zero has `0 < Re < 1`;
    - each disc holds finitely many points of the spectrum;
    - `Σ 1/(abs(z)·abs(1 − z))` over the spectrum converges;
    - `ξ_ℚ` has no real zero.

    Corollary for Galois `K`: the filed closed form `s(s − 1)e^(Cs)(Γ(s/k)/2)^c exp(Σ c_K(p, n)p^(−ns)/n)`.
  - (c) Explicit formula, every `K`, `0 < x ≤ 1`. The sum over the spectrum of
    `(x^z + x^(1−z) − 1 − x)/(2z(1 − z))` equals
    `(1 − x) log x + (n_Kγ/2 − C_K)(1 − x) + (r₁/2)·arch₂(x) + r₂·arch₁(x) + ramps_K(x)`, where:
    - `C_K = (1/2) log abs(d_K) − (r₁/2) log π − r₂ log 2π`;
    - `arch_k` is as filed;
    - `ramps_K(x) = Σ_(𝔭, j ≥ 1) log N𝔭 · max(N𝔭^(−j) − x, 0)`.

    The filed form, with `(n_K/2)arch_k`, `C = (n_K/2)(R_K − log(2π/k))` and `c_K(p, n)`, is the
    Galois corollary. I checked by hand that the general constant follows from the filed route (1)–(5)
    and agrees with both Galois cases: at `x = 1` both sides vanish, since `arch₁(1) = arch₂(1) = 0`.
    The design re-derives it.
  - Route: as filed (B1 by Tonelli and LF §1.2's theta inversion; B2 from ZoL §0.2 and RHSC §§9.3,
    9.5; B3 from RHSC §9.5, rationals; (b) from B1–B2 with LF §3.5, ZoL §§5.6a, 6.5 and EZB §0.3;
    (c) by specialising RHSC §8.4a(b) at the trivial character), without the Galois collapse.
  - Status: (a) definitions; the rest T1.
  - Locators: `Analytic/Zeta/{Ideals, Lattice, Point, Charge, Xi, Peel, Modulus, Formula, Explicit,
    Arch}.lean` (`xi`, `xi_symm`, `RH`, `formula`, `ramps`). Counterpart: OAI26RHE §3.7, p. 286.
- **T12 (§12) Kernels.** `glass_K`, `kernel_K(A, B; i, j)`, `flash`, `toll` as filed.
  - (a) Every `K`: `Σ toll(A, B; z)e^((j−i)(z−1/2))` over the spectrum converges absolutely to
    `kernel_K(A, B; i, j)`, and `toll ≠ 0` on the spectrum.
  - (b) Every `K`: the glass formula with the archimedean term of T11(c).
  - (c) Every totally complex `K` and `b ≤ 2a`: `kernel_K(A, A; 0, 0) = 2 n_K target_K(A)`.
  - Status T1 from T11. Locators: `Analytic/DES/Wave.lean` (`glass`, `toll`, `kernel`),
    `Analytic/DES/Trace.lean`.
- **T13 (§13) The merge inequality.** Definitions as filed: shelf `D`, `refBand`, gaps, `Ready_K`,
  `Amount`, `Hue_K`, `ping`, `ideal`, `energy`, `pairs`, `dev`, `Fade(κ)`.
  - Theorem: for `K` Galois over `ℚ`, `κ : K → F`, `WAPI`, and `P` over `F` with `Laws`, `Harvest`
    and `Rebates`, `Coarse(κ) ⇒ Fade(κ)`.
  - Status T2, the outline (1)–(7) as filed. The Frobenius fact in step (4) comes from Mathlib and
    Tau Ceti (G3).
  - Locator: `Analytic/DES/Fade.lean` (`Fade`, `fade`). Counterpart: OAI26RHE 3.6.11, p. 266, merge
    inequality (3.24), p. 272.
- **T14 (§14) Shadows and the zero criterion.**
  - (a) `down_K(A, m)` and `Shadow_K(D, A, m, H)` as filed (`Analytic/DES/Shadow.lean`).
  - (b) The zero criterion of G5, every number field (`Analytic/DES/Line.lean`, `line_test`).
  - (c) For `K` Galois: `Shadow_K(D, A, m, H) ⇒ Z(ℚ) ∧ Z(K)` (`Shadow.listen`, `Shadow.line`).
  - Remarks, not sections: `Z(ℚ)` by B3 and GeneralizedRiemannHypothesisFromWindowBounds §5.2;
    `Z(K)` for abelian `K` by B2 and its §5.5.
  - Status: (a) definitions; (b) T2 (the design may write it in full); (c) T2.
- **T15 (§15) The effective count of primes.**
  - (a) `Z(ℚ) ⇒ P(1/2)`: B3, then RankAndOrderOfVanishing §4.1(b); T1.
  - (b) `θ(e^x) − e^x = o(e^x)`: Mathlib `Chebyshev.tendsto_theta_div_atTop`; T1.
  - Locators: `Analytic/PNT.lean`, `Analytic/Zeta/PNT.lean` (`basic`, `effective`). Counterpart:
    OAI26RHE §3.8, p. 287, which counts prime ideals of any field with a weaker error; the library
    counts at `ℚ`.
- **T16 (§16) Calibration.** `K` Galois, `κ : K → F`, `P` over `F`.
  - (a) Under `Fade(κ)` and a frequently occurring family of batches, a shadow exists. With `Laws`
    and `Rebates`, `Fade(κ)` and `Coarse(κ)` give a shadow (`Fade.shadow`).
  - (b) `Shadow_K(D, A, m, H) ⇒ H ≥ 0` (`Shadow.resolve`). Route through T14(c), then the energy and
    washing argument of `Analytic/DES/{Power, Wash, Response}.lean`.
  - (c) For `K` totally complex: `Fade(κ)` and `H ≥ 0` for every shadow give `Calibrated(κ)`
    (`Fade.close`).
  - (d) Under `WAPI`, for `P` over `F` with `Laws`, `Harvest` and `Rebates`:
    - `Destruction(P)` holds (`Response.lean`, `destruction`): Caps from Rebates (tag); then
      Coarse ⇒ Fade (T13) ⇒ shadow (a) ⇒ `Z(ℚ)` (T14(c)) ⇒ `P(1/2)` (T15(a)), and (c) with (b);
    - for `F` Galois, also `Gaussian(P)` (`Analytic/Step.lean`, `analyticStep`, which assumes `F`
      Galois for both conjuncts; the design checks whether `destruction` alone needs it).
  - Status T2. Counterpart: OAI26RHE 3.6.11–3.6.12 (pp. 266–273) and Definition 3.135 (p. 272).
    The README records that the manuscript takes the zeros from its Lemma 3.20 (p. 121), while the
    library derives them from the shadow (T14(c)).

## Suppliers

All on main except RankAndOrderOfVanishing.

- **LFunctions**: §1.2 (theta series with one parameter per infinite place, inversion); §3.5
  (`dedekindZetaC`, `completedDedekindZeta`, `dedekindZetaData`, functional equation, residue);
  §3.6 (order at `0`).
- **ZerosOfLFunctions**:
  - §0.2 (`entireCompletion`);
  - §1.4 (digamma and gamma log-derivatives);
  - §§5.5, 5.6, 5.6a (Hadamard at order ≤ 1, corollaries, ordinate summability);
  - §6.5 (no zeros on `Re s = 1`);
  - §8.2 (trivial-zero orders);
  - §8.4 (Weil formula; Known/Check only).
- **RiemannHypothesisForDirichletLFunctions/RiemannHypothesisStatementsAndConsequences** (nested):
  - §8.4a (Riesz sums, `EK(K)`, the remainder of the trivial character and its explicit formula);
  - §9.3 (GRH of a record);
  - §9.5 (`ExtendedRiemannHypothesis K`, Records and rationals bullets);
  - §9.9 (prime counts; only through RankAndOrderOfVanishing §4.1).
- **ExplicitZetaBounds**: §0.3 (`ζ < 0` on `(0, 1)`), for the absence of real zeros of `ξ_ℚ`.
- **RiemannHypothesisForDirichletLFunctions/GeneralizedRiemannHypothesisFromWindowBounds**: §§5.2,
  5.5, in remarks and Checks only.
- **RankAndOrderOfVanishing** (pull request #7620, not merged): §4.1 (`P(σ)`, (b), (c)). The merge
  order lists it under its earlier name `RankAndOrderOfVanishingForRationalEllipticCurves`, which
  must be renamed before this roadmap's section check (Risks).
- **Not needed** (filing's suppliers, dropped):
  - ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 (G3);
  - ZoL §8.5 (G4);
  - ZerosOfEllipticLFunctions (G6).
- **Mathlib**:
  - number fields, `InfinitePlace`, `FractionalIdeal` and its trace dual, `absNorm`, the discriminant;
  - `PadicComplex`, `IsArithFrobAt`;
  - `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.complexMGF`;
  - `analyticOrderAt`, `analyticOrderNatAt`;
  - `Complex.Gamma`, `Real.eulerMascheroniConstant`, `Complex.digamma_one`, `Complex.digamma_one_half`;
  - `Chebyshev.theta`, `Chebyshev.tendsto_theta_div_atTop`.
- **Tau Ceti**:
  - `TauCeti.LFunctions.dedekindZetaData`;
  - `TauCeti.LFunctions.AnalyticLFunctionData.entireCompletion`;
  - `NumberField.ExtendedRiemannHypothesis`;
  - `TauCeti.LFunctions.PrimitiveRayClassCharacter.rieszRemainder_one_eq_dedekindZetaRieszZeroSide`;
  - `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`.

## Consumers

- `PressureLawsAndTaggedPacketsPartII` (to be filed): instances of `WAPI`, `Laws`, `Harvest`,
  `Rebates` and `Gaussian` (T4–T7). The library derives these from its prism statement
  (`W/Rules.lean`, `Spindle/Prism.lean`, `DeskTheory/{Laws, Bloom}.lean`, `Analytic/Gaussian.lean`,
  `Rectangle/Probe/Rebate.lean`).
- `PressureLawsAndTaggedPacketsPartIII` (to be filed): `Engines` (`Sharp/Gates.lean`), `Coarse`
  (`Sharp/Protocols/Coarse.lean`) and `Packets(P, D) ∧ P(1/2)` (`Sharp/Protocols/Propagate.lean`).
- ArithmeticTensorProductFormula's Part IX (announced, not filed): scenes (T1).
  ArithmeticTensorProductFormulaPartII §1: the definition of Λ (Scope).
- Statements reading the zeros of Dedekind zeta functions through four-corner kernels or explicit
  formulas with indicator weights may use T11–T12 (general `K`).

## Sources

- **OAI26RHE**: OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric
  powers*, OpenAI Math Release preprint, December 19, 2026 edition. Repository openai/math at commit
  25d68c0, file `paper.pdf`; Apache-2.0; licence class author-page; certified in `sources.toml`.
  Machine-written, not refereed. Printed pages equal PDF positions. Locators (checked in the PDF
  text): Lemma 3.20 p. 121; Theorem 3.24 p. 122; §3.4 p. 173; 3.4.9 p. 185; 3.4.17 p. 198; 3.4.24
  p. 209; §3.5 p. 231; 3.6.1 p. 242; Lemma 3.118 p. 246; Lemma 3.121 p. 250; Lemma 3.122 p. 251;
  3.6.8 p. 257; Lemma 3.130 p. 264; 3.6.11 p. 266; (3.24) and Definition 3.135 p. 272; 3.6.12
  p. 273; §3.7 p. 286; §3.8 p. 287; §3.9 p. 288.
- **OAI26lib**: the formal library in the same repository at 25d68c0, `lean/OAI/NumberTheory/RankCircuits`
  (and `EllipticRank/Ambient/Fees.lean`); Apache-2.0; author-page; certified, keyed by
  `DeskTheory/API.lean`. 26 further modules were read through the sources service at the same
  commit (listed in the manifest's version note). The design reads the remaining modules the filing
  cites the same way, one scratch manifest each. Some raw files are refused as "not a document";
  their repository (blob) page works, as for `Analytic/Zeta/Peel.lean`.
- No other work is needed. The standard facts (Hecke's integral representation, the explicit
  formula) are the cited roadmaps' own sections. No references request was filed.

## Risks

- **Scope at review.**
  - Everything rests on one unrefereed, machine-written manuscript and its formal library.
  - Layers 1–2 have no counterpart in the literature and keep the library's vocabulary (desk,
    ticket, liquid, harvest, rebates).
  - A sibling of the same family (ZerosOfEllipticLFunctions, #7622) drew a "possibly out of scope"
    pass at PR review. RankAndOrderOfVanishing (#7620) was found in scope under maintainers'
    decision 1.
  - The Scope paragraph must say plainly that, with T14(c), Parts I–III form the library's route to
    `Z(K)` for Galois fields.
- **Size of the acceptance test.**
  - The Layer 1–2 definitions are long: setups quantify over all types; `Laws` has four large
    classes; `Engines` has designs.
  - `Suggested.lean` must state them as genuine definitions: no sorry'd data, no `set_option`, no
    `.choose` in a definition (`[p^♭]` must be a parameter or an existence statement).
  - A Type-valued field `α ↦ desks on α` raises universe questions.
  - If a definition cannot be stated cleanly at the pins, the design keeps the Layer 3 headlines
    (T11 B1–B3 and (c), T12(c), T14(b), T15(a)) in `Suggested.lean`. T13 and T16(d) then go there
    only once the setup structure elaborates.
- **Unmerged supplier.** RankAndOrderOfVanishing is pull request #7620. The merge order still names
  it `RankAndOrderOfVanishingForRationalEllipticCurves` (that pull request's review reports "NOT IN
  ORDER: RankAndOrderOfVanishing"). Until it merges, or the order is renamed, the package's section
  check will report its §4.1 as unresolved. That is not clearable by the package. The only uses are
  `P(1/2)` in T9 and T15(a).
- **Shared definition.** Λ with ArithmeticTensorProductFormulaPartII §1, and scenes with
  ArithmeticTensorProductFormula's Part IX. If the other design lands first, this roadmap cites it
  rather than redefining Λ.
- **Generalisations.** The general-`K` constant `C_K` and the archimedean term of T11(c) are not in
  the library. They follow from the filed route without the Galois collapse, and I checked them by
  hand against both Galois cases and at `x = 1`. The design must still write the derivation out.
