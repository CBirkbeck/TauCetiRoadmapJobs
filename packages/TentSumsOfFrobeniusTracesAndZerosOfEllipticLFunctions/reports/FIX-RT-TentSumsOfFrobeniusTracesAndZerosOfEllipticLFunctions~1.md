# FIX-RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1

Repair of red-team round 1 (passes `~1a` and `~1b`) of the package `TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions` at 302deb1. One finding (`~1b/F01`, P2), six small corrections and nine format notes. Overlapping items of the two passes are settled once, under both ids.

Files changed: `packages/TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions/README.md` and `sources.toml`. `Suggested.lean`, `metadata.toml`, `additions.json` and `design/plan.json` are unchanged.

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1b/F01 (P2) — applied differently

Old → new (6.1, first bullet): "`W_p` has dimension at most `m + 1` and the eigenvalues have absolute value at most `1`" → the same claim plus a route by reduction type. At potentially good reduction: Néron–Ogg–Shafarevich, then `N = 0` and Hasse over the residue field of a good-reduction extension `L`. At nonintegral `j`: a quadratic twist of a Tate curve, with Weil–Deligne representation `Sp(2)`.

**Verified.** The claim is right. The needs of 6.1 were 1.3 and ModularityAndLanglandsExtensions §4.17. §4.17 (`TauCetiRoadmap/ModularityAndLanglandsExtensions/README.md`, the section at its heading `### 4.17`) defines the factors through Dummigan–Martin–Watkins but bounds no root. 1.3 covers `m = 1` only. The reviewer's instance holds:
- `y² = x³ − x` has `j = 1728` and conductor `32`, so it is additive and potentially good at `2`.
- Over `K = ℚ(i)`, `Sym⁴` restricts to `ψ⁴ ⊕ ψ³ψ^c ⊕ (ψψ^c)² ⊕ …`. The middle summand extends to `G_ℚ` as the trivial character after normalisation (`4 | m`, the third Check of 6.2).
- That summand is unramified at `2`, so `W_2 ≠ 0` and has the root `1`.
- `ψ` has order `4` on the local units at `1 + i`, so `ψ⁴` is unramified there, and its induced representation adds one more line with a root of absolute value `1`. So `dim W_2 = 2`.
- The rule "`b = 0` at an additive prime" of 1.3 therefore fails for `m = 4`.

**Repair, and why the suggested citations were changed.** The bullet now gives the route (OAI26RHE p. 977, the paragraph on bounds for the local roots, OAI26RHE line 49675) in our words. Each input is cited from a section that states it:

- **Potentially good reduction.**
  - `E` has good reduction over a finite extension `L/ℚ_p`: the definition of `HasPotentialGoodReduction` in EllipticCurves §4.1.
  - Inertia acts through a finite quotient: EllipticCurves §4.3 (ii).
  - Hence `N = 0`: ArithmeticGaloisRepresentations §2.4, which makes `N` unique with `ρ(σ) = exp(N t_ℓ(σ))` on an open subgroup of inertia.
  - Arithmetic Frobenius of `L` is the `p^f`-power Frobenius of the reduction on the Tate module: ArithmeticGaloisRepresentations §6.1.
  - That Frobenius is a root of `X² − aX + p^f` (EllipticCurves §1.12), with `a² ≤ 4p^f` (EllipticCurves Layer 3).
  - Write `φ_L = φ^f σ` with `σ ∈ I_p`. Then `φ^f = φ_L` on `W_p`, and every eigenvalue `μ` of `φ` on `W_p` has `|μ|^f = p^(fm/2)`. So `|μ| = p^(m/2)`, which is `1` after normalisation.
- **Otherwise.**
  - `v(j) < 0`: the `j`-integrality criterion (AEC VII.5.5) is a theorem of EllipticCurves §4.1.
  - `E ≅ E_q ⊗ η` with `η` ramified exactly at additive reduction: PadicHodgeTheory §9.3 (`potentiallyMultiplicativeTwistReduction`, a target of that section).
  - `WD(V_ℓ E_q) ≅ Sp(2)`: ArithmeticGaloisRepresentations §6.3.
  - Hence `W_p` is the line `ker N` on `Sym^m`, with root `η(Fr)^m p^(−m/2)`, when `η^m` is unramified, and `0` otherwise.

The reviewer proposed EllipticCurves §4.6 and EllipticCurvePeriodsAndModularParametrizations §3.2. They were not used, for these reasons:
- EllipticCurves §4.6 states only `E_q`, its uniformisation and its split multiplicative reduction. It states neither the twist presentation of an arbitrary `E` with `v(j) < 0` nor the Galois module of `E_q`.
- EllipticCurvePeriodsAndModularParametrizations §3.2 makes the case distinction for `m = 1` only, and cites "EllipticCurves Layer 4" for the twist, which §4.6 does not state.

The second bullet now records the consequence at additive reduction with `v(j) < 0`: `b_m(p^j) = p^(−mj/2)` for even `m` and `0` for odd `m`. It also carries N05's correction (below).

New Check (negative control) in 6.1: the instance above. For `y² = x³ − x` at `2`, `m = 1` gives the factor `1`, but `m = 4` gives the reciprocal root `1`. So a rule "factor `1` at every additive prime" fails.

**Pattern.** No other section of this roadmap bounds local roots at bad primes:
- 1.1 and 1.3 handle `m = 1`, where the bad factors are Mathlib's `1 ∓ X` and `1`.
- 6.2 and 6.3 consume 6.1.

The *Needs:* line of 6.1, the Dependencies paragraph of Layer 6, the scope list ("The local Galois inputs of the bound in 6.1") and the supplier contracts were updated:
- EllipticCurves gains §§1.12, 4.1 and 4.3.
- New `### From TauCetiRoadmap.ArithmeticGaloisRepresentations` and `### From TauCetiRoadmap.PadicHodgeTheory` subsections.

**Ownership.** The bound is this roadmap's own target (6.1 already stated it). No section on main, at the open heads or in the board packages bounds the roots of the local factors of `Sym^m E` at bad primes. The `roadmaps grep` searches for symmetric-power root bounds at additive or potentially good primes found none. ModularityAndLanglandsExtensions §5.11 is the automorphic Ramanujan bound, a different statement.

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1a/C01, RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1b/C02 (small correction) — not actionable in this package: RankAndOrderOfVanishingForRationalEllipticCurves is not on content main, and the package's section check reports every needs-line citation of it as UNRESOLVED ("no roadmap has that name"), so 2.1 and 2.2 cannot cite its §§2.2 and 5.2 until it merges

No change. The overlap is real:
- RankAndOrderOfVanishingForRationalEllipticCurves §2.2 states the existence and uniqueness of the entire extension of `E.LSeries`.
- Its §5.2 states the zero-free equivalence for a given completed function.
- The Scope paragraph "Stated by RankAndOrderOfVanishingForRationalEllipticCurves, and not used above" records both overlaps.

Why it cannot be cited now:
- That roadmap exists only as a board package. `roadmaps resolve` reports "no roadmap RankAndOrderOfVanishingForRationalEllipticCurves on main or in an open pull request".
- The worker's section check writes this README over content main alone. A *Needs:* citation of it is therefore an `UNRESOLVED` line, which blocks the submission.

`~1b/C02` itself asks for the citation "once that roadmap has a README the tools resolve" and calls the present text self-contained and correct. The `~1a/C01` alternative, a sentence saying the roadmap does not depend on a design, would be process wording; the existing heading already says "not used above". The citation should be made in the round after RankAndOrderOfVanishingForRationalEllipticCurves reaches main.

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1a/C02, RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1b/C01 (small correction) — not actionable in this package: the package's section check applies no supplier addition, so the citation `ZerosOfLFunctions §3.6` that the move needs is refused as UNRESOLVED; 2.3 stays a section of this roadmap with its sentence naming ZerosOfLFunctions Layer 3

No change to 2.3's statement. The mathematical claim is right: the statement is general and belongs beside ZerosOfLFunctions §3.1. Moving it is blocked by the worker's own check:
- `sections.check_overlay` writes only the package README over a clone of content main. It does not apply `additions.json`, as read at the worker's installed code.
- Probe on a scratch copy of this README, with 5.4's need `2.3` replaced by `ZerosOfLFunctions §3.6` and run through the brief's `gate --sections` command:

```
UNRESOLVED: TauCetiRoadmap/TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions/README.md:746: ZerosOfLFunctions §3.6: not in the README
sections: 1 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

So the addition route cannot pass this package's checks. The section stays an own unit (an own record in `additions.json`), with the sentence saying it belongs with ZerosOfLFunctions Layer 3. Once the overlay applies additions, the move is the reviewers' repair unchanged:
- a unit `### 3.6` at the end of ZerosOfLFunctions Layer 3;
- 2.3 keeps the consequence for `E`;
- 5.4 cites `ZerosOfLFunctions §3.6`.

Both reviewers confirm that the statement and its route are correct as they stand.

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1a/C03 (small correction) — applied

Summary, neighbours paragraph. Old: "RiemannHypothesisStatementsAndConsequences and Tau Ceti the L-function records, … Laplace transforms and the growth of completed L-functions of cusp forms". New: "ZerosOfLFunctions, RiemannHypothesisStatementsAndConsequences and Tau Ceti the L-function records, … Laplace transforms and the growth of strong functional-equation pairs".

Checked against the Scope list:
- Hadamard factorization is ZerosOfLFunctions §5.5, in Tau Ceti.
- The cusp-form growth bound is this roadmap's 2.3.
- Tau Ceti has `IsStrongFEPair.orderLE_Λ`.

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1a/C04 (small correction) — applied

5.6, third Check: "`R(0) = 0` because `c(1) = 0`" → "`R(0) = 0` (3.1)". For every `a`, `R[a](0) = Σ_n a(n) max(−log n, 0) = 0`, the term `n = 1` included. Pattern: 5.7's Check "`B(0) = 0`, as the left side vanishes for `x < log 2`" is right as written (no prime power below `2`), so it is unchanged.

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1a/N01, RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1b/N01 (format note) — applied

The shorthand citations now carry the roadmap's name:
- "§3.3 there" → EllipticCurvePeriodsAndModularParametrizations §3.3.
- "Layer R29.4/R29.6 there" → EllipticCurveModularity Layer R29.4/R29.6.
- "§13.13 there" → ModularityAndLanglandsExtensionsPartII §13.13.
- "§4.17's comparison" → "the comparison of ModularityAndLanglandsExtensions §4.17".
- The three bare `§4.17` in 6.2 → ModularityAndLanglandsExtensions §4.17.

Pattern: the bare "an instance of §1.8" in the Scope paragraph → AnalyticNumberTheoryPartI §1.8. A search for `§` not preceded by a roadmap name finds only lines under `### From …` headings.

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1a/N02, RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1b/N04 (format note) — applied

Scope: "No roadmap on main or in an open pull request states these" → "No other roadmap states these".

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1a/N03, RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1b/N03 (format note) — applied

Layer 5 Dependencies: "5.5 needs … EllipticCurveModularity Layer R29.6." → "…, and the first Check of 5.5 uses EllipticCurvePeriodsAndModularParametrizations §3.4." This is the same form as the existing sentence for 5.4 and ZerosOfLFunctions §2.4.

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1a/N04 (format note) — applied

2.3 gains the locator "(OAI26RHE, proof of Lemma 11.13, p. 973, for the consequence for `E`: the Mellin integral of its newform split at height one, and the growth bound `exp(O((1 + |z|) log(2 + |z|)))`.)". Verified at OAI26RHE lines 49473–49478, on printed page 973. In `sources.toml`, `cited_for` of OAI26RHE gains `2.3`. The Lemma 11.13 locator was already in the manifest and in References.

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1b/N02 (format note) — applied

1.1 *Needs:* "EllipticCurves Layers 3 and 4" → "EllipticCurves Layer 3 and EllipticCurves §4.1". The reduction predicates 1.1 uses are EllipticCurves §4.1, "The reduction predicates". The Layer 1 Dependencies paragraph and the supplier contract ("Layer 4: …" → "§4.1: …") changed with it.

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~1b/N05 (format note) — applied

6.1, second bullet: "`P_(m,p)` is Tau Ceti's `TauCeti.symPowerEulerFactor m (e^(iθ_p)) (e^(−iθ_p))`" → "`P_(m,p)(X) = TauCeti.symPowerEulerFactor m (e^(iθ_p)) (e^(−iθ_p)) X`". At the pin the definition is `symPowerEulerFactor (n : ℕ) (α β x : R) := ∏ j ∈ range (n + 1), (1 - α ^ j * β ^ (n - j) * x)`, in `TauCeti/NumberTheory/EulerProduct/SymPower.lean`. With `α = e^(iθ)` and `β = e^(−iθ)`, the roots are `e^(i(2j − m)θ)`: the same set as 6.1's `e^(i(m − 2k)θ)`.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.1 bound, good reduction | 11a1, `p = 2`, `m = 2`, `θ = 3π/4` | roots `e^(3πi/2), 1, e^(−3πi/2)`, all of modulus `1`; `b_2(2) = −i + 1 + i = 1` | holds; agrees with the second Check | none |
| 6.1 bound, split multiplicative | 11a1, `p = 11`, `m = 2`, `η = 1` | root `11^(−1)`; `b_2(11^j) = 11^(−j) = (1/√11)^(2j)` | holds; agrees with the second bullet | none |
| 6.1 bound, nonsplit multiplicative | 37a1, `p = 37`, `m = 3`, `η(Fr) = −1` | root `−37^(−3/2)`; `b_3 = (−1/√37)^(3j)` | holds | none |
| 6.1 bound, additive and potentially multiplicative | twist of 11a1 by the character of `ℚ(√−11)` at `11` (`v(j) = −5`, `η` ramified) | `m = 1`: `W = 0`, `b = 0` (1.3); `m = 2`: `η² = 1`, root `11^(−1)`, `b_2(11^j) = 11^(−j)`, which is `Sym²` of 11a1 at `11` | holds | second bullet extended |
| 6.1 bound, additive and potentially good | `y² = x³ − x` at `2`, `m = 1, 2, 4` | `m = 1`: `W_2 = 0`; `m = 2`: the middle summand is `ε_ℚ(i)`, ramified at `2`, and `ψ²` is nontrivial on local units, so `W_2 = 0`; `m = 4`: `dim W_2 = 2`, roots of modulus `1`, `abs(b_4(2^j)) ≤ 2 ≤ 5` | holds; the `m = 4` case refutes "factor `1` at additive primes" | Check added |
| 6.1 route, `N = 0` | finite inertia image | `ρ` trivial on an open subgroup of inertia, so `N = 0` satisfies the defining identity and is the unique `N` (ArithmeticGaloisRepresentations §2.4) | holds | none |
| 6.1 route, eigenvalue scaling | `φ_L = φ^f σ`, `σ ∈ I_p` | `abs(μ)^f = (p^(f/2))^m`, so `abs(μ) = p^(m/2)`, normalised `1`; geometric and arithmetic Frobenius differ by inversion and duality (`H¹ = V_ℓ^∨`), so the spectra agree and moduli `p^(f/2)` hold for both | holds; "arithmetic" written where §6.1 is used | wording fixed |
| 6.1 route, dichotomy | potentially good or `v(j) < 0` | AEC VII.5.5 in EllipticCurves §4.1: potentially good exactly when `j` is integral | complete | citation added |
| 5.6 Check `R(0) = 0` | any `a`, including `a(1) ≠ 0` | `R[a](0) = Σ a(n)·max(−log n, 0) = 0` | holds without `c(1) = 0` | reason changed |
| 2.3 locator | OAI26RHE p. 973 | the source states order ≤ 1 for `E` with growth `exp(O((1 + abs(z)) log(2 + abs(z))))` | matches the elliptic consequence of 2.3 | locator added |
| 6.1 `P_(m,p)` | `m = 2`, `α = e^(iθ)`, `β = e^(−iθ)` | `∏_{j=0}^2 (1 − e^(i(2j−2)θ)X) = (1 − e^(−2iθ)X)(1 − X)(1 − e^(2iθ)X)` | matches `det(1 − X r_2(Fr))` | variable added |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EllipticCurves Layer 3 | yes | yes | Hasse bound and zeta function over finite fields |
| 1.1 | EllipticCurves §4.1 | yes | yes | reduction predicates of minimal models |
| 6.1 | ModularityAndLanglandsExtensions §4.17 | yes | yes | definition of the Weil–Deligne factors (bound not used from there) |
| 6.1 | EllipticCurves §1.12 | yes | yes | every endomorphism is a root of `X² − tX + deg f` |
| 6.1 | EllipticCurves §4.1 | yes | yes | `HasPotentialGoodReduction` (good reduction over a finite extension) and the `j`-integrality theorem AEC VII.5.5 |
| 6.1 | EllipticCurves §4.3 | yes | yes | Néron–Ogg–Shafarevich (i) and (ii) |
| 6.1 | EllipticCurves Layer 3 | yes | yes | Hasse `a_q² ≤ 4q` |
| 6.1 | ArithmeticGaloisRepresentations §2.4 | yes | yes | unique nilpotent `N` with `ρ(σ) = exp(N t_ℓ σ)` on an open subgroup of inertia |
| 6.1 | ArithmeticGaloisRepresentations §6.1 | yes | yes | good reduction: unramified torsion, arithmetic Frobenius as the `q`-power Frobenius endomorphism |
| 6.1 | ArithmeticGaloisRepresentations §6.3 | yes | yes | `WD(V_ℓ E_q) ≅ Sp(2)`, `(V_ℓ E_q)^(I) = ℚ_ℓ(1)` for `ℓ ≠ p` |
| 6.1 | PadicHodgeTheory §9.3 | yes | yes | `E ≅ E_q ⊗ η` for `v(j) < 0`, `η` ramified exactly at additive reduction, any `p` (`potentiallyMultiplicativeTwistReduction`) |
| 5.5 (Check, Dependencies) | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes | analytic ranks of 11a1 and 37a1 |

All sections were read on content main at 18206f1. The open revisions that change EllipticCurves, ArithmeticGaloisRepresentations and PadicHodgeTheory drop none of these ids: `roadmaps overlaps` run on the edited README reports "Ids this README cites that an open pull request drops: None".

## Checks

- **Elaboration** (`lake env lean …/Suggested.lean` from content): exit 0. The only messages are 9 warnings "declaration uses `sorry`", at lines 117, 134, 146, 174, 188, 207, 229, 243 and 254. No errors. The `TauCeti.*` imports had their object files already built. `Suggested.lean` is unchanged in this round.
- **Binder check:** `#check @name` for all 18 declarations, in one scratch copy of the file (exit 0). The elaborated types are identical to the worker's `signatures.md` and agree with the README statements: 1.1, 1.2, 2.1, 2.2, 3.1, 3.4, 4.2, 4.3, 5.1, 5.2, 5.3 (both), 5.5 (both) and 5.7. No section binder is lost, and nothing changed.
- **Dependency check:** `depcheck: 52 roadmaps, 181 edges, 0 problem(s)`. There is no UPWARD and no CYCLE line. The two new edges go to ArithmeticGaloisRepresentations and PadicHodgeTheory, both on main and earlier in the merge order.
- **Section check:** `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Full gate on a scratch copy** of README, Suggested.lean and metadata.toml: every check 0 except `git=1`, which comes from the scratch directory not being a repository.
- **Worker checks run locally:**
  - citation-sign check `depgraph.sign_problems` over the README: 0 problems;
  - `additions.package_problems`: `[]`.
- **`roadmaps resolve`:** one lead, RankAndOrderOfVanishingForRationalEllipticCurves §2.1 in Scope prose. That roadmap is a board package, as before; see the C01/C02 section above.

## For the maintainer

- **New suppliers of 6.1:** ArithmeticGaloisRepresentations (§§2.4, 6.1, 6.3), PadicHodgeTheory (§9.3) and further sections of EllipticCurves (§§1.12, 4.1, 4.3). All three are on main.
- **No Lean name changed,** and no section of this roadmap was renumbered.
- **Two small corrections are blocked by tooling, not by the mathematics:**
  - **Citing RankAndOrderOfVanishingForRationalEllipticCurves §§2.2 and 5.2.** Possible once it reaches main.
  - **Moving 2.3 to ZerosOfLFunctions §3.6.** Needs the package section check (`sections.check_overlay`) to apply the package's supplier additions before it checks the README.
