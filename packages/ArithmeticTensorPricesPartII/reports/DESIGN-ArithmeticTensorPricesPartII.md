# Design report: ArithmeticTensorPricesPartII

## Deliverables

- `packages/ArithmeticTensorPricesPartII/design/README.md`: 9 layers and 26 sections.
- `packages/ArithmeticTensorPricesPartII/design/plan.json`, with parent `ArithmeticTensorPrices` and baseline mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008 (from the content checkout's lake manifest).
- `packages/ArithmeticTensorPricesPartII/sources.toml`. The same five keys are kept. cited_for now uses design section numbers, and the OAI26lib locator and version note list every library module read.

Validator (`lanes.design.validate_plan`): no problems. Summary: "design of ArithmeticTensorPricesPartII: 9 layers, 26 targets, 56 tests, 0 gaps".

## Coverage

Every filed target is planned. The map from the brief's ids to design sections:

| brief | design | note |
|---|---|---|
| T1(a) | 1.1 | any (X, W, v) with v nonarchimedean |
| T1(b) | 1.2(a) | on every real normed space whose width function has pair value ‖a − b‖, so V₁ on every real inner product space |
| T1(c) | 1.2(b) | |
| T2(a) | 1.3 | |
| T2(b) | 2.3(b) | |
| T3 | 2.1 | any width function, any set of sites, any fixed rates (α, γ) |
| T4 | 2.2 | every number field; hypothesis only on integer tensors against UP over ℂ |
| T5(a) | 2.3(a) | any (X, W) |
| T5(b) | 2.4(a) | any fixed (X, W); geometric if the given prices are |
| T6 | 3.1 | geometric prices, as filed; general width not claimed |
| T7 | 3.2 (definitions), 3.3 (theorem) | |
| T8(a), (b), (c) | 4.1, 4.2, 4.3 | |
| T9(a) | 5.1 | with compatibility with ⊗ and ⊕ |
| T9(b) | 5.2 | against modular functionals (see below) |
| T10(b), (c) | 5.3(a), (b) | filed (a) is a remark in 5.3 |
| V1 | 6.1 | over every field |
| V2 | 6.2 | (b) in every finite-dimensional inner product space |
| T11 | 7.1 | |
| T12 | 7.2 | integers ℤ fixed; the ℤ[i] form follows |
| T13 | 8.1 | |
| T14(a), (b), (c) | 8.2 | modular functionals |
| T15(a), (b) | 8.3 | |
| T16 | 9.1 | |
| T17(a), (b), (c) | 9.2 | (a) strengthened to the obstruction at all rates |
| T18(a), (b), (c) | 9.3 | (b), (c) over every field of characteristic 0 |

Added here: the transfer of a geometric price over ℂ to every field of characteristic 0 (2.4(b)). It is needed for 9.3 over fields that do not embed in ℂ. Also added: compatibility of ⪯₂ with ⊗ and ⊕ (5.1), and the modular functionals (5.2).

## Decisions and corrections against the filed text

1. **Modular functionals instead of modular prices in T9(b), T10(b), T14(a), (b).** ArithmeticTensorPrices 4.2 defines a modular price as a price over ℚ on all rational tensors, monotone for ⪯₂ on 0/1 tensors. The library's separation and existence steps produce functionals on trajectories of 0/1 objects only: Tropical/Separation.lean `IsPrice`, and modular mode in Tropical/Simulation.lean. Nothing extends them to all rational tensors. The filed text called that identification elementary. I could not prove an extension. A Hahn–Banach-type extension keeps only subadditivity under ⊗, and an asymptotic regularisation does not obviously give superadditivity. So 5.2 defines modular functionals: ⊗-additive, ⪯₂-monotone real functions on nonzero 0/1 tensors. Every modular price restricts to one. The statements become:
   - duality against modular functionals;
   - the crossing rule from tree-like modular functionals;
   - existence of non-tree and Euclidean modular functionals.

   Duality against modular prices is recorded as open, and its "only if" half holds. The two contrapositions used later (8.2(a) from 5.3(a) with 8.1, and 9.3(a) from 5.3(b) with 8.1) stay valid with the larger class.
2. **T4 needs no embedding.** The upper-price hypothesis is used only on relay kernels with integer entries (Envelope/Relay.lean). For an integer tensor, UP over ℂ does not depend on an embedding, so 2.2 is stated for every number field. Replacing UP_ℂ by UP_K or UP_ℚ would weaken the hypothesis, since both are larger on integer tensors. That replacement is open and recorded.
3. **T3 at any fixed rates and any width.** The library's purely archimedean obstruction has fixed rates of one nat each. In its route (Height/Obstruction.lean), the two amplifications multiply the price gap and the mean rate by the amplification exponents, while the costs of gluing, summation and rescaling stay constant. So any fixed α, γ > 0 work. The obstruction at rates (α, γ) implies it at all larger rates, so the weakest hypothesis is the obstruction at some rates. The route uses only scaling, ⊗-additivity, restriction and the sum bound at W, so 2.1 is stated for local prices at any width function on any set of sites.
4. **T17(a) strengthened.** 9.1 with a_σ = −α, b = 0, δ = γ and the trivial 2-adic witness E = T^⊗n gives the archimedean obstruction at every rate. So 9.2(a) claims the obstruction at all rates, which implies the natural rates. "H ≤ UP" is read as H ≤ UP_ℂ∘σ, which implies H ≤ UP_K. Every geometric price over ℂ is at most UP_ℂ, by the wire law and the sum bound applied to short supplies.
5. **T18(b), (c) over every field of characteristic 0.** 2.4(b) transfers a geometric price over ℂ to any field A of characteristic 0. It takes an ultralimit over the finitely generated subfields of A, each embedded in ℂ, with the laws closed and bounded by ArithmeticTensorPrices 9.3(a). lean/OAI/LinearAlgebra/SpectralBooks was checked for OAI26 Theorem 1.2, spectral flats over every field. Its statements (exists_book_prices_of_flat, exists_planarBook_prices_of_plane) take a flat as input, and no existence over every field was found. Positive characteristic is recorded as open.
6. **V1 over every field.** The shifted crossing factorisation in WireGeometry/Crossing.lean comes with integer entries (exists_integral_factors, cast to ℂ through ℤ). The rest of the derivation uses only the laws of a price. So 6.1 holds over every field.
7. **T12 integrality.** ℤ is fixed, as the library's RobustPrice has it: Z = c/2^(un) and D = 2^(vn)·c with c ∈ ℤ. The ℤ[i] form follows by real parts: conjugation preserves UP_ℂ, the sum bound adds a constant, and u·h < v·g leaves room for ε.
8. **T10(a)** is a remark in 5.3. Its hypothesis, the rule, is refuted by 8.1, and nothing uses it.
9. **T6 and T8(b) generality not extended.** For placewise choice, whether the library's Menu route uses homogeneity was not followed, so 3.1 stays at geometric prices. For the Gauss extension, characteristic 0 is kept. Its hypothesis already forces A infinite, but the route was not followed far enough to drop characteristic 0. Both are recorded in the README as not claimed.
10. **T11 maps φ_u.** The library asks for maps with ‖φ_u(x) − φ_u(y)‖ = ‖x − y‖/R. In ℝ² these are similarities: R·φ_u is an isometry, hence affine. 7.1 states the distance condition.

## Translations between the library and the base (checked)

| library | base / SP | check |
|---|---|---|
| prices in nats (logBot = Real.log) | bits | H_bits = H_nats/ln 2 |
| soft w c = w·log Σ exp(c_i/w), max at w = 0 | soft_w of ArithmeticTensorPrices 8.1 | the same with e for 2; the law is homogeneous, so units scale out |
| FlexPrice, Price W (direct law on s ⊇ support) | flexible and local prices 8.3–8.4 | same axioms on arbitrary site types |
| Flat.width S = √(2π)·E max⟨g, x⟩ | V₁ | pair: ‖a − b‖; general: π times the mean support function (SP 8.1, c₂ = π) |
| ColdPrice (Flat.width, trivial absolute value, homogeneous) | geometric price 8.5 | same |
| TP L T p | UP over ℂ (SP 6.1) | short supplies with εn bits, cost Σ dist·bits |
| ArchOnly | obstruction at rates (log₂ e, log₂ e) | e^(−n) = 2^(−1.443n), one nat = 1.443 bits |
| ColdPrice.height | height inequality 11.1 | rates rescale by ln 2; "frequently" = infinitely many n |
| Sample, ProductFormulaAt | samples and product formula 12.1 | weights n_v; FinPlace absolute values extend the p-adic one |
| modular-mode Sim/Run with Close .mod | ⪯₂ (4.1) | kernels rounded to dyadic of height (3 + 3#S)·k (Realizes.round_factors); real parts give real matrices, 2^(#J−1) times more terms |
| RobustPrice integer errors | T12 | ℤ; ℤ[i] by real parts |
| ThermalPrice.Height (nats, DyadicNormBound with odd d) | T16 | uniform rescaling keeps Σ(a_σ + b) < 0; odd d means integral above 2 |
| LogPrice (penalty, restriction, prod, pow, wire, add) | price of SP 4.1 | penalty = sum constant; values on zero tensors ignored |
| Distance families (WireGeometry/Defs.lean Family) | the class 𝒞 of V2 | closed, pull, smul, insert, laws: the filed hypotheses |
| Dual Multiplicity (Width L.supp 100, hexpensive) | T15(b) | width 100 of SP 6.1; UP_ℂ ≤ w + h for every tensor of the format |

Not checked: whether the library's mod-mode `IsPrice` functionals on trajectories are exactly the modular functionals restricted to rays, as opposed to a subclass. Only the inclusion is used, and the inclusion holds by restriction to rays.

## Adversarial pass

One row per statement. "Computed" gives values worked out in the README Checks; the scripts for the grid rank and the crossing sweep are in the job's scratch directory.

| § | statement (short) | hypotheses tested | generality | computed | degenerate / non-example | verdict |
|---|---|---|---|---|---|---|
| 1.1 | joint convexity along pair-scaling motions | v nonarchimedean needed for flexible prices (8.3 Check) | any (X, W) | wire at t = 1/2: 0.707 ≤ 1 | t ∈ {0, 1}: moving-leg bound at zero cost | keep; route at head level |
| 1.2 | translation invariance; subadditivity | norm pair value needed | any real normed space | √2 ≈ 1.414 ≤ 2 | cut price on ℝ²: g against 0 after translating by (2, 0) | keep, generalised |
| 1.3 | tangent limit gives a residue geometric price | ker j = {v∘ι < 1} needed | as filed | diag(1, 3): 0.415, 0.152, 0.0177 → 0; diag(1, 4): 1 | j : ℤ → 𝔽₂ with v = abs₃: −1.585/a → −∞ | keep; written in full |
| 2.1 | obstruction ⇒ height inequality | integral T used for finite-place control | any W, any X, any fixed rates | T = 3 at 3: threshold a₃ = −1.585, sum 0 | natural rates 1.443 bits | keep, generalised |
| 2.2 | height + UP bound ⇒ product formula | UP only on integer tensors | every number field | T = 30: −4.907 + 4.907 = 0 | UP over K open | keep, embedding dropped |
| 2.3 | subfields; residue prices from product formula | ker ρ maximal | any (X, W) in (a) | ℚ(i): 1/2 + 1/2, 1, 1 | sample independent of T | keep; in full |
| 2.4 | ultralimits of prices | algebraic A in (a) | fixed (X, W); (b) all char 0 | Δ_S(q): bound V₁·log₂ q attained | transcendental samples not finite-valued | keep; (b) added |
| 3.1 | placewise choice, constant 300 | ζh ≥ 16, ln #X ≤ ζh/8 | geometric only | ζ = 1, h = 16: #X ≤ 7, rates ≤ −8 | one point: all Y_v = 0 impossible by product formula | keep as filed |
| 3.2 | one-sided prices, midpoint rule | budgets of axioms nonnegative | over any field | 3·ln 4 ≈ 4.159 nats = 6 bits | T = 0 or b ≥ 1 is not one | keep |
| 3.3 | residue recovery | product formula at id | as filed | c + 2·ln 2 + 1 ≈ c + 2.386 | a = b: a lower bound for reduction budgets | keep; head level |
| 4.1 | minimax lemma for means | 0 ∈ 𝒮 forces Ω ≠ ∅ | as filed | point mass at 1 for n(1, −1) | (−1, −1) excluded by sup ≥ 0 | keep; in full |
| 4.2 | Gauss extension with coefficient bound | dense log values | char 0 kept (open) | monomial: equality P(U) = P(T) + dw | two monomials: + V₁·ln 2 | keep as filed |
| 4.3 | mean formula | A algebraically closed, algebraic | as filed | one point: product formula | units scale by log₂ e | keep |
| 5.1 | ⪯₂ transitive, ⊗- and ⊕-compatible | order of choosing c′ after C | as filed plus compatibility | c′ = c + 1 + #J·C + log₂ d_Y + 1 | c′ fixed first fails | keep; in full |
| 5.2 | duality against modular functionals | 0/1 entries | changed class (Decision 1) | log₂ flatRank: 1 > 0 for I₂ against ⟨1⟩ | cut pseudometric d(1, 3) = 1, d(1, 2) = 0 | keep, restated |
| 5.3 | tree-like ⇒ crossing rule | fixed k, m before tensor powers | as filed | square: 2.828 > 2 | cut A = {1, 2}: 2, 0, 2 | keep; (b) in full |
| 6.1 | Busemann convexity, crossing inequality | abs(δ) < t² + u² | every field | ℓ¹ square: 6 > 5.236; Euclidean least slack 0.293 | ℓ¹ fails | keep, generalised |
| 6.2 | tensor-free metric theorem, Kirszbraun | insertion needed | (b) any finite-dimensional inner product space | ℝ¹: c gets 1/2, 1/2 | cut class not insertion-stable | keep; in full |
| 7.1 | grid amplifiers for hypergraph tensors | similarity maps | as filed | R = 1..6: ranks 3, 11, 23, 39, 59, 83 = unknowns; 3R² equations | each (cell, side) on one of 4R lines | keep |
| 7.2 | block obstruction ⇒ robust bound | u·h < v·g forces v ≥ 1 at w = 0 | ℤ (ℤ[i] follows) | E_ab(2), u = v = g = 1: n = 2 gives rank ≥ 1.91 against ≤ 1 | n = 1: 0.64 against 1, no contradiction | keep |
| 8.1 | crossing rule fails | C before w | as filed | D = 1 holds with C = 1 | one term of unbounded height for fixed w | keep; 30 % depth |
| 8.2 | non-tree, Euclidean functionals; block obstruction | four parties needed | functionals | square: 2.828 > 2 | three points are tripods | keep |
| 8.3 | robust bound; multiplicity obstruction | 2dθ + 400√θ ≤ g/2 | as filed | θ = 1.5×10⁻⁶: 0.4899 ≤ 0.5; entries 2^(10⁸n) | — | keep |
| 9.1 | height obstruction | K(i) for general K | as filed | one point: Σ(a_σ + b) ≥ 0 by norms | units uniform | keep |
| 9.2 | arithmetic geometric prices | — | (a) at all rates | W-tensor: error ≤ kn·ε·4^(kn), H(V) ≤ V₁; I₂: UP = H = 1 | — | keep, strengthened |
| 9.3 | non-tree spectral points; no cheap resolutions | characteristic 0 | every field of characteristic 0 | √2 ≈ 1.414 > 1; V₁ = 1.707 | positive characteristic open | keep, generalised |

Quantifier and vacuity review:

- 7.2 is conditional on the block obstruction, which 8.2(c) proves, so it is not vacuous.
- 5.3(a) and (b) have hypotheses refuted by 8.1. They are used only in contrapositive form, to prove 8.2(a) and 9.3(a), and are not vacuous as tools.
- The filed T10(a) is a remark.
- In 8.1 the integer C is chosen before w, as the filed text requires.

## Notions moved down, proposed Part IIs, gaps

- **Moved down: none.** ArithmeticTensorPrices and SpectralPointsOfPlacedTensors are not on main, and nothing they lack is needed beyond what is planned here: modular functionals, the compatibility of ⪯₂, and the transfer lemma 2.4(b).
- **Owned here, unowned elsewhere:** the wire laws (6.1) and the tensor-free metric theorem (6.2). `roadmaps grep` finds no "Kirszbraun", "wire pseudometric", "geometric price", "residue price" or "modular functional" on main or in any open roadmap pull request. The hits for "crossing inequality" are upcrossing inequalities in probability roadmaps.
- **Proposed continuation (not filed):** duality against modular prices with the extension problem of 5.2; the upper-price hypothesis of 2.2 over K; Gauss extensions and geometric prices in positive characteristic; the general-width form of 3.1.
- **Gaps: none.** Every needed statement is either on main (AsymptoticSpectra 1.2, 3.1; CATZeroSpaces 1.1, 2.1, 6.2; GlobalNumberFields Layer 0; SubspaceTheorem 0.1), in the two designs this roadmap follows, or planned here.

## Suppliers and the merge order

- **ArithmeticTensorPrices.** The parent; its latest design text is on the board branch of its third FIX round. It is not in `merge-order/ORDER.txt`. It is cited the way the base cited SpectralPointsOfPlacedTensors before that was in the order. This roadmap must be placed after it. The dependency check below did not see it, because it reads only roadmaps in the order. Its section numbers were taken from its current `design/plan.json` and README (1.1–12.3), and every citation here was checked against them.
- **SpectralPointsOfPlacedTensors.** Package accepted on the board, ORDER.txt line 491. Its sections were checked against its package README.
- **AsymptoticSpectra 1.2, 3.1; CATZeroSpaces 1.1, 2.1, 6.2; GlobalNumberFields Layer 0; SubspaceTheorem 0.1.** All on main; read with `roadmaps show`.
  - Open pull request #5417 touches AsymptoticSpectra, CATZeroSpaces and GlobalNumberFields, and #1339 touches GlobalNumberFields. `roadmaps overlaps` on the README reports no cited id that an open pull request drops or that only an open revision defines.
- **Mathlib and Tau Ceti.** Every backticked name was found in the pinned checkout: `riesz_extension`, `exists_extension_of_le_sublinear`, `InnerProductSpace.ofNorm`, `Ultrafilter`, `Polynomial.gaussNorm`, `MvPowerSeries.gaussNorm`, `LinearPMap`, `GaussianInt`, `TauCeti.CoordTensor`, `TauCeti.CoordTensor.restrictLE`, `TauCeti.asymptoticSpectrum`, `TauCeti.softMaximum`, `AddMonoidAlgebra.gaussNorm`, `AddMonoidAlgebra.gaussNorm_mul`, `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`. `roadmaps resolve` reports no cross-roadmap citation or Lean name found nowhere.
- None of the roadmaps the brief forbids is cited.

Ownership against open work: none of the 39 roadmap names in the open-pull-request list of this job is this roadmap or one of its suppliers' subjects, and `roadmaps overlaps` lists no roadmap close in results or headings. The closest in vocabulary are BilinearComplexityAndBorderRank and CATZeroSpaces, both at 0.11.

## Sources

- Read through the sources service: the five keyed works, and 64 modules of OAI26lib at commit d8a83e9, each fetched into a scratch manifest; the package manifest keeps one key for the library.
- **Unreadable:** WireGeometry/Realize.lean was refused by the service ("unrecognised file, not a document"). It is not used. Every other module named in the README was read to the recorded depth.
- No needs-references request was written: every text needed could be read legally.

## Dependency check

Command as in the brief (gate with `--candidate` on the design README, `--only ArithmeticTensorPricesPartII`). Output:

```
candidate: ArithmeticTensorPricesPartII is not in the merge order yet; checked as if placed after SpectralPointsOfPlacedTensors (the intake inserts it when its design is accepted)
depcheck: 37 roadmaps, 142 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The placement after SpectralPointsOfPlacedTensors ignores ArithmeticTensorPrices, which is not in the order. The intake must place this roadmap after ArithmeticTensorPrices as well.

The full gate on a scratch copy (README, a placeholder Suggested.lean, a metadata.toml) passes every check except two artefacts of the copy: `depcheck` (not in order) and `git` (not a repository). It reports latex=0, tex=0, readme-ids-missing=0, statement-hygiene=0, long-fences=0 and layer-ids=0.
